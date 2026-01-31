import 'package:dartz/dartz.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive/hive.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/lesson_entity.dart';
import '../../domain/repositories/lessons_repository.dart';
import '../models/lesson_model.dart';

/// Implementation of LessonsRepository using Firebase
class LessonsRepositoryImpl implements LessonsRepository {
  final FirebaseFirestore _firestore;
  final NetworkInfo _networkInfo;
  final Box<Map<dynamic, dynamic>> _lessonsCache;

  LessonsRepositoryImpl({
    required FirebaseFirestore firestore,
    required NetworkInfo networkInfo,
    required Box<Map<dynamic, dynamic>> lessonsCache,
  }) : _firestore = firestore,
       _networkInfo = networkInfo,
       _lessonsCache = lessonsCache;

  CollectionReference get _lessonsCollection =>
      _firestore.collection(AppConstants.lessonsCollection);

  @override
  Future<Either<Failure, List<LessonEntity>>> getLessons({
    String? category,
    String? difficulty,
    String? searchQuery,
    bool? isPremium,
    int limit = 20,
    String? lastDocumentId,
  }) async {
    try {
      // Check offline first
      if (!await _networkInfo.isConnected) {
        return _getOfflineLessons();
      }

      Query query = _lessonsCollection.orderBy('createdAt', descending: true);

      if (category != null && category.isNotEmpty) {
        query = query.where('category', isEqualTo: category);
      }
      if (difficulty != null && difficulty.isNotEmpty) {
        query = query.where('difficulty', isEqualTo: difficulty);
      }
      if (isPremium != null) {
        query = query.where('isPremium', isEqualTo: isPremium);
      }

      if (lastDocumentId != null) {
        final lastDoc = await _lessonsCollection.doc(lastDocumentId).get();
        query = query.startAfterDocument(lastDoc);
      }

      query = query.limit(limit);

      final snapshot = await query.get();
      final lessons = snapshot.docs
          .map((doc) => LessonModel.fromFirestore(doc))
          .toList();

      // Cache lessons
      for (final lesson in lessons) {
        _lessonsCache.put(lesson.id, lesson.toMap());
      }

      return Right(lessons);
    } on FirebaseException catch (e) {
      return Left(FirestoreFailure(message: e.message ?? 'Database error'));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, LessonEntity>> getLessonById(String id) async {
    try {
      // Check cache first
      if (_lessonsCache.containsKey(id)) {
        final cached = _lessonsCache.get(id)!;
        return Right(
          LessonModel.fromMap(Map<String, dynamic>.from(cached), id: id),
        );
      }

      if (!await _networkInfo.isConnected) {
        return Left(FirestoreFailure.documentNotFound());
      }

      final doc = await _lessonsCollection.doc(id).get();
      if (!doc.exists) {
        return Left(FirestoreFailure.documentNotFound());
      }

      final lesson = LessonModel.fromFirestore(doc);
      _lessonsCache.put(id, lesson.toMap());

      return Right(lesson);
    } on FirebaseException catch (e) {
      return Left(FirestoreFailure(message: e.message ?? 'Database error'));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<LessonEntity>>> getLessonsByCategory(
    String category, {
    int limit = 20,
  }) async {
    return getLessons(category: category, limit: limit);
  }

  @override
  Future<Either<Failure, List<LessonEntity>>> getFeaturedLessons({
    int limit = 10,
  }) async {
    try {
      if (!await _networkInfo.isConnected) {
        return _getOfflineLessons();
      }

      final snapshot = await _lessonsCollection
          .orderBy('viewCount', descending: true)
          .limit(limit)
          .get();

      final lessons = snapshot.docs
          .map((doc) => LessonModel.fromFirestore(doc))
          .toList();

      return Right(lessons);
    } on FirebaseException catch (e) {
      return Left(FirestoreFailure(message: e.message ?? 'Database error'));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<LessonEntity>>> getBookmarkedLessons(
    String userId,
  ) async {
    try {
      final userDoc = await _firestore
          .collection(AppConstants.usersCollection)
          .doc(userId)
          .get();

      if (!userDoc.exists) {
        return const Right([]);
      }

      final data = userDoc.data() as Map<String, dynamic>;
      final progress = data['progress'] as Map<String, dynamic>?;
      final bookmarkedIds = List<String>.from(
        progress?['bookmarkedLessonIds'] ?? [],
      );

      if (bookmarkedIds.isEmpty) {
        return const Right([]);
      }

      final lessons = <LessonEntity>[];
      for (final id in bookmarkedIds) {
        final result = await getLessonById(id);
        result.fold((failure) {}, (lesson) => lessons.add(lesson));
      }

      return Right(lessons);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<LessonEntity>>> getDownloadedLessons() async {
    try {
      final lessons = _lessonsCache.values
          .map((map) => LessonModel.fromMap(Map<String, dynamic>.from(map)))
          .where((lesson) => lesson.isDownloaded)
          .toList();

      return Right(lessons);
    } catch (e) {
      return Left(CacheFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<LessonEntity>>> searchLessons(
    String query, {
    int limit = 20,
  }) async {
    try {
      if (!await _networkInfo.isConnected) {
        // Search in cache
        final searchLower = query.toLowerCase();
        final lessons = _lessonsCache.values
            .map((map) => LessonModel.fromMap(Map<String, dynamic>.from(map)))
            .where(
              (lesson) =>
                  lesson.title.toLowerCase().contains(searchLower) ||
                  lesson.description.toLowerCase().contains(searchLower) ||
                  lesson.tags.any(
                    (tag) => tag.toLowerCase().contains(searchLower),
                  ),
            )
            .take(limit)
            .toList();

        return Right(lessons);
      }

      // Firestore doesn't support full-text search, so we search by title prefix
      final snapshot = await _lessonsCollection
          .where('title', isGreaterThanOrEqualTo: query)
          .where('title', isLessThanOrEqualTo: '$query\uf8ff')
          .limit(limit)
          .get();

      final lessons = snapshot.docs
          .map((doc) => LessonModel.fromFirestore(doc))
          .toList();

      return Right(lessons);
    } on FirebaseException catch (e) {
      return Left(FirestoreFailure(message: e.message ?? 'Database error'));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, LessonEntity>> createLesson(
    LessonEntity lesson,
  ) async {
    try {
      if (!await _networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      final model = LessonModel.fromEntity(lesson);
      final docRef = await _lessonsCollection.add(model.toMap());

      final newLesson = model.copyWith(id: docRef.id);
      _lessonsCache.put(docRef.id, newLesson.toMap());

      return Right(newLesson);
    } on FirebaseException catch (e) {
      return Left(FirestoreFailure(message: e.message ?? 'Database error'));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, LessonEntity>> updateLesson(
    LessonEntity lesson,
  ) async {
    try {
      if (!await _networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      final model = LessonModel.fromEntity(
        lesson,
      ).copyWith(updatedAt: DateTime.now());

      await _lessonsCollection.doc(lesson.id).update(model.toMap());
      _lessonsCache.put(lesson.id, model.toMap());

      return Right(model);
    } on FirebaseException catch (e) {
      return Left(FirestoreFailure(message: e.message ?? 'Database error'));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteLesson(String id) async {
    try {
      if (!await _networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      await _lessonsCollection.doc(id).delete();
      _lessonsCache.delete(id);

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(FirestoreFailure(message: e.message ?? 'Database error'));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> toggleBookmark({
    required String userId,
    required String lessonId,
    required bool isBookmarked,
  }) async {
    try {
      if (!await _networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      final userRef = _firestore
          .collection(AppConstants.usersCollection)
          .doc(userId);

      if (isBookmarked) {
        await userRef.update({
          'progress.bookmarkedLessonIds': FieldValue.arrayUnion([lessonId]),
        });
      } else {
        await userRef.update({
          'progress.bookmarkedLessonIds': FieldValue.arrayRemove([lessonId]),
        });
      }

      return const Right(null);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> downloadLesson(String lessonId) async {
    try {
      final lessonResult = await getLessonById(lessonId);

      return lessonResult.fold((failure) => Left(failure), (lesson) {
        final model = LessonModel.fromEntity(
          lesson,
        ).copyWith(isDownloaded: true);
        _lessonsCache.put(lessonId, model.toMap());
        return const Right(null);
      });
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> removeDownloadedLesson(String lessonId) async {
    try {
      if (_lessonsCache.containsKey(lessonId)) {
        final cached = _lessonsCache.get(lessonId)!;
        final lesson = LessonModel.fromMap(
          Map<String, dynamic>.from(cached),
          id: lessonId,
        );
        final updated = lesson.copyWith(isDownloaded: false);
        _lessonsCache.put(lessonId, updated.toMap());
      }
      return const Right(null);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> markLessonViewed({
    required String userId,
    required String lessonId,
  }) async {
    try {
      if (!await _networkInfo.isConnected) {
        return const Right(null); // Will sync later
      }

      // Increment view count
      await _lessonsCollection.doc(lessonId).update({
        'viewCount': FieldValue.increment(1),
      });

      return const Right(null);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> markLessonCompleted({
    required String userId,
    required String lessonId,
  }) async {
    try {
      if (!await _networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      final userRef = _firestore
          .collection(AppConstants.usersCollection)
          .doc(userId);

      await userRef.update({
        'progress.completedLessonIds': FieldValue.arrayUnion([lessonId]),
        'progress.lessonsCompleted': FieldValue.increment(1),
      });

      return const Right(null);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> rateLesson({
    required String lessonId,
    required double rating,
  }) async {
    try {
      if (!await _networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      // Get current rating data
      final doc = await _lessonsCollection.doc(lessonId).get();
      if (!doc.exists) {
        return Left(FirestoreFailure.documentNotFound());
      }

      final data = doc.data() as Map<String, dynamic>;
      final currentRating = (data['rating'] ?? 0).toDouble();
      final ratingCount = (data['ratingCount'] ?? 0) as int;

      // Calculate new average
      final newRatingCount = ratingCount + 1;
      final newRating =
          ((currentRating * ratingCount) + rating) / newRatingCount;

      await _lessonsCollection.doc(lessonId).update({
        'rating': newRating,
        'ratingCount': newRatingCount,
      });

      return const Right(null);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, Map<String, int>>> getCategoriesWithCount() async {
    try {
      if (!await _networkInfo.isConnected) {
        // Return from cache
        final categories = <String, int>{};
        for (final map in _lessonsCache.values) {
          final category = map['category'] as String? ?? 'other';
          categories[category] = (categories[category] ?? 0) + 1;
        }
        return Right(categories);
      }

      final snapshot = await _lessonsCollection.get();
      final categories = <String, int>{};

      for (final doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final category = data['category'] as String? ?? 'other';
        categories[category] = (categories[category] ?? 0) + 1;
      }

      return Right(categories);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  Either<Failure, List<LessonEntity>> _getOfflineLessons() {
    try {
      final lessons = _lessonsCache.values
          .map((map) => LessonModel.fromMap(Map<String, dynamic>.from(map)))
          .toList();

      return Right(lessons);
    } catch (e) {
      return Left(CacheFailure(message: e.toString()));
    }
  }
}
