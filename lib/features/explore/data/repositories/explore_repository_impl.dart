import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../../lessons/domain/entities/lesson_entity.dart';
import '../../domain/entities/subject_entity.dart';
import '../../domain/entities/explore_model_entity.dart';
import '../../domain/repositories/explore_repository.dart';

/// Firestore implementation of ExploreRepository
///
/// Firestore Structure:
/// ```
/// subjects/
///   {subjectId}/
///     name: "Networking"
///     description: "..."
///     modelCount: 8
///     lessonCount: 12
///     ...
///
/// explore_models/
///   {modelId}/
///     name: "Network Router"
///     subjectId: "networking"
///     sketchfabUid: "abc123..."
///     lessonIds: ["lesson1", "lesson2"]
///     ...
///
/// lessons/
///   {lessonId}/
///     title: "Introduction to Routing"
///     ...
/// ```
class ExploreRepositoryImpl implements ExploreRepository {
  final FirebaseFirestore _firestore;
  final NetworkInfo _networkInfo;

  static const String _subjectsCollection = 'subjects';
  static const String _modelsCollection = 'explore_models';
  static const String _lessonsCollection = 'lessons';

  ExploreRepositoryImpl({
    required FirebaseFirestore firestore,
    required NetworkInfo networkInfo,
  }) : _firestore = firestore,
       _networkInfo = networkInfo;

  @override
  Future<Either<Failure, List<SubjectEntity>>> getSubjects() async {
    if (!await _networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }

    try {
      final snapshot = await _firestore
          .collection(_subjectsCollection)
          .where('isActive', isEqualTo: true)
          .orderBy('sortOrder')
          .get();

      final subjects = snapshot.docs
          .map((doc) => SubjectEntity.fromFirestore(doc.data(), doc.id))
          .toList();

      return Right(subjects);
    } catch (e) {
      return Left(ServerFailure(message: 'Failed to load subjects: $e'));
    }
  }

  @override
  Future<Either<Failure, SubjectEntity>> getSubjectById(
    String subjectId,
  ) async {
    if (!await _networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }

    try {
      final doc = await _firestore
          .collection(_subjectsCollection)
          .doc(subjectId)
          .get();

      if (!doc.exists) {
        return const Left(ServerFailure(message: 'Subject not found'));
      }

      return Right(SubjectEntity.fromFirestore(doc.data()!, doc.id));
    } catch (e) {
      return Left(ServerFailure(message: 'Failed to load subject: $e'));
    }
  }

  @override
  Future<Either<Failure, List<ExploreModelEntity>>> getModelsBySubject(
    String subjectId, {
    int? limit,
    String? lastDocId,
  }) async {
    if (!await _networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }

    try {
      Query<Map<String, dynamic>> query = _firestore
          .collection(_modelsCollection)
          .where('subjectId', isEqualTo: subjectId)
          .orderBy('viewCount', descending: true);

      if (lastDocId != null) {
        final lastDoc = await _firestore
            .collection(_modelsCollection)
            .doc(lastDocId)
            .get();
        if (lastDoc.exists) {
          query = query.startAfterDocument(lastDoc);
        }
      }

      if (limit != null) {
        query = query.limit(limit);
      }

      final snapshot = await query.get();
      final models = snapshot.docs
          .map((doc) => ExploreModelEntity.fromFirestore(doc.data(), doc.id))
          .toList();

      return Right(models);
    } catch (e) {
      return Left(ServerFailure(message: 'Failed to load models: $e'));
    }
  }

  @override
  Future<Either<Failure, List<ExploreModelEntity>>> getAllModels({
    int? limit,
    String? lastDocId,
    bool featuredOnly = false,
  }) async {
    if (!await _networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }

    try {
      Query<Map<String, dynamic>> query = _firestore
          .collection(_modelsCollection)
          .orderBy('viewCount', descending: true);

      if (featuredOnly) {
        query = _firestore
            .collection(_modelsCollection)
            .where('isFeatured', isEqualTo: true)
            .orderBy('viewCount', descending: true);
      }

      if (lastDocId != null) {
        final lastDoc = await _firestore
            .collection(_modelsCollection)
            .doc(lastDocId)
            .get();
        if (lastDoc.exists) {
          query = query.startAfterDocument(lastDoc);
        }
      }

      if (limit != null) {
        query = query.limit(limit);
      }

      final snapshot = await query.get();
      final models = snapshot.docs
          .map((doc) => ExploreModelEntity.fromFirestore(doc.data(), doc.id))
          .toList();

      return Right(models);
    } catch (e) {
      return Left(ServerFailure(message: 'Failed to load models: $e'));
    }
  }

  @override
  Future<Either<Failure, ExploreModelEntity>> getModelById(
    String modelId,
  ) async {
    if (!await _networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }

    try {
      final doc = await _firestore
          .collection(_modelsCollection)
          .doc(modelId)
          .get();

      if (!doc.exists) {
        return const Left(ServerFailure(message: 'Model not found'));
      }

      return Right(ExploreModelEntity.fromFirestore(doc.data()!, doc.id));
    } catch (e) {
      return Left(ServerFailure(message: 'Failed to load model: $e'));
    }
  }

  @override
  Future<Either<Failure, List<ExploreModelEntity>>> getFeaturedModels({
    int limit = 10,
  }) async {
    return getAllModels(limit: limit, featuredOnly: true);
  }

  @override
  Future<Either<Failure, List<LessonEntity>>> getLessonsByIds(
    List<String> lessonIds,
  ) async {
    if (!await _networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }

    if (lessonIds.isEmpty) {
      return const Right([]);
    }

    try {
      // Firestore 'whereIn' supports max 10 items, batch if needed
      final List<LessonEntity> allLessons = [];

      for (var i = 0; i < lessonIds.length; i += 10) {
        final batch = lessonIds.skip(i).take(10).toList();
        final snapshot = await _firestore
            .collection(_lessonsCollection)
            .where(FieldPath.documentId, whereIn: batch)
            .get();

        final lessons = snapshot.docs.map((doc) {
          final data = doc.data();
          return LessonEntity(
            id: doc.id,
            title: data['title'] ?? '',
            description: data['description'] ?? '',
            content: data['content'] ?? '',
            authorId: data['authorId'] ?? '',
            authorName: data['authorName'] ?? '',
            category: data['category'] ?? '',
            tags: List<String>.from(data['tags'] ?? []),
            difficulty: data['difficulty'] ?? 'intermediate',
            durationMinutes: data['durationMinutes'] ?? 10,
            thumbnailUrl: data['thumbnailUrl'],
            modelIds: List<String>.from(data['modelIds'] ?? []),
            viewCount: data['viewCount'] ?? 0,
            rating: (data['rating'] ?? 0.0).toDouble(),
            ratingCount: data['ratingCount'] ?? 0,
            createdAt: data['createdAt']?.toDate() ?? DateTime.now(),
            updatedAt: data['updatedAt']?.toDate() ?? DateTime.now(),
          );
        }).toList();

        allLessons.addAll(lessons);
      }

      return Right(allLessons);
    } catch (e) {
      return Left(ServerFailure(message: 'Failed to load lessons: $e'));
    }
  }

  @override
  Future<Either<Failure, ExploreSearchResult>> search(
    String query, {
    int limit = 20,
  }) async {
    if (!await _networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }

    if (query.trim().isEmpty) {
      return const Right(ExploreSearchResult());
    }

    try {
      // Note: Firestore doesn't support full-text search natively.
      // For production, consider using Algolia, Typesense, or Cloud Functions.
      // This implementation uses a simple prefix search on 'searchKeywords' field.

      final queryLower = query.toLowerCase();

      // Search subjects by name (prefix match)
      final subjectsSnapshot = await _firestore
          .collection(_subjectsCollection)
          .where('isActive', isEqualTo: true)
          .get();

      final subjects = subjectsSnapshot.docs
          .map((doc) => SubjectEntity.fromFirestore(doc.data(), doc.id))
          .where((s) => s.name.toLowerCase().contains(queryLower))
          .take(limit ~/ 3)
          .toList();

      // Search models by name/tags
      final modelsSnapshot = await _firestore
          .collection(_modelsCollection)
          .get();

      final models = modelsSnapshot.docs
          .map((doc) => ExploreModelEntity.fromFirestore(doc.data(), doc.id))
          .where(
            (m) =>
                m.name.toLowerCase().contains(queryLower) ||
                m.tags.any((t) => t.toLowerCase().contains(queryLower)),
          )
          .take(limit ~/ 2)
          .toList();

      // Search lessons by title
      final lessonsSnapshot = await _firestore
          .collection(_lessonsCollection)
          .get();

      final lessons = lessonsSnapshot.docs
          .map((doc) {
            final data = doc.data();
            return LessonEntity(
              id: doc.id,
              title: data['title'] ?? '',
              description: data['description'] ?? '',
              content: data['content'] ?? '',
              authorId: data['authorId'] ?? '',
              authorName: data['authorName'] ?? '',
              category: data['category'] ?? '',
              tags: List<String>.from(data['tags'] ?? []),
              difficulty: data['difficulty'] ?? 'intermediate',
              durationMinutes: data['durationMinutes'] ?? 10,
              thumbnailUrl: data['thumbnailUrl'],
              modelIds: List<String>.from(data['modelIds'] ?? []),
              createdAt: data['createdAt']?.toDate() ?? DateTime.now(),
              updatedAt: data['updatedAt']?.toDate() ?? DateTime.now(),
            );
          })
          .where(
            (l) =>
                l.title.toLowerCase().contains(queryLower) ||
                l.tags.any((t) => t.toLowerCase().contains(queryLower)),
          )
          .take(limit ~/ 3)
          .toList();

      return Right(
        ExploreSearchResult(
          subjects: subjects,
          models: models,
          lessons: lessons,
        ),
      );
    } catch (e) {
      return Left(ServerFailure(message: 'Search failed: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> incrementModelViewCount(String modelId) async {
    if (!await _networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }

    try {
      await _firestore.collection(_modelsCollection).doc(modelId).update({
        'viewCount': FieldValue.increment(1),
      });
      return const Right(null);
    } catch (e) {
      // Fail silently for view count - not critical
      return const Right(null);
    }
  }
}
