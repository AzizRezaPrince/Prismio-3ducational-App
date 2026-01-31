import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/lesson_entity.dart';
import '../../domain/repositories/lessons_repository.dart';

/// Mock implementation of LessonsRepository for demo mode
class MockLessonsRepository implements LessonsRepository {
  // Demo lessons
  final List<LessonEntity> _demoLessons = [
    LessonEntity(
      id: '1',
      title: 'Introduction to Data Structures',
      description:
          'Learn the fundamentals of data structures and why they matter in computer science.',
      category: 'Data Structures',
      difficulty: 'Beginner',
      content:
          'Data structures are specialized formats for organizing, processing, retrieving and storing data...',
      durationMinutes: 15,
      authorId: 'author1',
      authorName: 'Prof. Smith',
      thumbnailUrl:
          'https://images.unsplash.com/photo-1558494949-ef010cbdcc31?w=400&q=80',
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      updatedAt: DateTime.now().subtract(const Duration(days: 5)),
      tags: ['basics', 'fundamentals', 'intro'],
    ),
    LessonEntity(
      id: '2',
      title: 'Arrays and Linked Lists',
      description:
          'Understand the differences between arrays and linked lists with 3D visualizations.',
      category: 'Data Structures',
      difficulty: 'Beginner',
      content:
          'Arrays are contiguous blocks of memory while linked lists use pointers...',
      durationMinutes: 20,
      authorId: 'author1',
      authorName: 'Prof. Smith',
      thumbnailUrl:
          'https://images.unsplash.com/photo-1526374965328-7f61d4dc18c5?w=400&q=80',
      createdAt: DateTime.now().subtract(const Duration(days: 28)),
      updatedAt: DateTime.now().subtract(const Duration(days: 3)),
      tags: ['arrays', 'linked-lists', 'memory'],
    ),
    LessonEntity(
      id: '3',
      title: 'Stacks and Queues',
      description:
          'Explore LIFO and FIFO data structures with interactive 3D models.',
      category: 'Data Structures',
      difficulty: 'Intermediate',
      content:
          'Stacks follow Last-In-First-Out (LIFO) principle while Queues follow First-In-First-Out (FIFO)...',
      durationMinutes: 25,
      authorId: 'author2',
      authorName: 'Dr. Johnson',
      thumbnailUrl:
          'https://images.unsplash.com/photo-1555949963-aa79dcee981c?w=400&q=80',
      createdAt: DateTime.now().subtract(const Duration(days: 25)),
      updatedAt: DateTime.now().subtract(const Duration(days: 2)),
      tags: ['stacks', 'queues', 'LIFO', 'FIFO'],
    ),
    LessonEntity(
      id: '4',
      title: 'Binary Trees',
      description:
          'Master binary trees and tree traversal algorithms with AR visualization.',
      category: 'Trees',
      difficulty: 'Intermediate',
      content:
          'A binary tree is a tree data structure in which each node has at most two children...',
      durationMinutes: 30,
      authorId: 'author2',
      authorName: 'Dr. Johnson',
      thumbnailUrl:
          'https://images.unsplash.com/photo-1509228468518-180dd4864904?w=400&q=80',
      createdAt: DateTime.now().subtract(const Duration(days: 20)),
      updatedAt: DateTime.now().subtract(const Duration(days: 1)),
      tags: ['trees', 'binary-trees', 'traversal'],
    ),
    LessonEntity(
      id: '5',
      title: 'Sorting Algorithms',
      description: 'Visualize bubble sort, quick sort, and merge sort in 3D.',
      category: 'Algorithms',
      difficulty: 'Intermediate',
      content: 'Sorting algorithms arrange elements in a specific order...',
      durationMinutes: 35,
      authorId: 'author1',
      authorName: 'Prof. Smith',
      thumbnailUrl:
          'https://images.unsplash.com/photo-1516321318423-f06f70504c11?w=400&q=80',
      createdAt: DateTime.now().subtract(const Duration(days: 15)),
      updatedAt: DateTime.now(),
      tags: ['sorting', 'algorithms', 'quicksort', 'mergesort'],
    ),
    LessonEntity(
      id: '6',
      title: 'Graph Algorithms',
      description:
          'Learn BFS, DFS, and shortest path algorithms with 3D graph visualizations.',
      category: 'Algorithms',
      difficulty: 'Advanced',
      content:
          'Graphs are non-linear data structures consisting of vertices and edges...',
      durationMinutes: 45,
      authorId: 'author3',
      authorName: 'Dr. Williams',
      thumbnailUrl:
          'https://images.unsplash.com/photo-1517694712202-14dd9538aa97?w=400&q=80',
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
      updatedAt: DateTime.now(),
      isPremium: true,
      tags: ['graphs', 'BFS', 'DFS', 'dijkstra'],
    ),
  ];

  final Set<String> _bookmarkedIds = {};
  final Set<String> _downloadedIds = {};

  @override
  Future<Either<Failure, List<LessonEntity>>> getLessons({
    String? category,
    String? difficulty,
    String? searchQuery,
    bool? isPremium,
    int limit = 20,
    String? lastDocumentId,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));

    var lessons = List<LessonEntity>.from(_demoLessons);

    if (category != null && category.isNotEmpty) {
      lessons = lessons.where((l) => l.category == category).toList();
    }
    if (difficulty != null && difficulty.isNotEmpty) {
      lessons = lessons.where((l) => l.difficulty == difficulty).toList();
    }
    if (searchQuery != null && searchQuery.isNotEmpty) {
      final query = searchQuery.toLowerCase();
      lessons = lessons
          .where(
            (l) =>
                l.title.toLowerCase().contains(query) ||
                l.description.toLowerCase().contains(query),
          )
          .toList();
    }
    if (isPremium != null) {
      lessons = lessons.where((l) => l.isPremium == isPremium).toList();
    }

    return Right(lessons.take(limit).toList());
  }

  @override
  Future<Either<Failure, LessonEntity>> getLessonById(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));

    try {
      final lesson = _demoLessons.firstWhere((l) => l.id == id);
      return Right(lesson);
    } catch (e) {
      return Left(FirestoreFailure.documentNotFound());
    }
  }

  @override
  Future<Either<Failure, List<LessonEntity>>> getLessonsByCategory(
    String category, {
    int limit = 20,
  }) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final lessons = _demoLessons
        .where((l) => l.category == category)
        .take(limit)
        .toList();
    return Right(lessons);
  }

  @override
  Future<Either<Failure, List<LessonEntity>>> getFeaturedLessons({
    int limit = 10,
  }) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return Right(_demoLessons.take(limit).toList());
  }

  @override
  Future<Either<Failure, List<LessonEntity>>> getBookmarkedLessons(
    String userId,
  ) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final bookmarked = _demoLessons
        .where((l) => _bookmarkedIds.contains(l.id))
        .toList();
    return Right(bookmarked);
  }

  @override
  Future<Either<Failure, List<LessonEntity>>> getDownloadedLessons() async {
    await Future.delayed(const Duration(milliseconds: 200));
    final downloaded = _demoLessons
        .where((l) => _downloadedIds.contains(l.id))
        .toList();
    return Right(downloaded);
  }

  @override
  Future<Either<Failure, List<LessonEntity>>> searchLessons(
    String query, {
    int limit = 20,
  }) async {
    return getLessons(searchQuery: query, limit: limit);
  }

  @override
  Future<Either<Failure, LessonEntity>> createLesson(
    LessonEntity lesson,
  ) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return Right(lesson);
  }

  @override
  Future<Either<Failure, LessonEntity>> updateLesson(
    LessonEntity lesson,
  ) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return Right(lesson);
  }

  @override
  Future<Either<Failure, void>> deleteLesson(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return const Right(null);
  }

  @override
  Future<Either<Failure, void>> toggleBookmark({
    required String userId,
    required String lessonId,
    required bool isBookmarked,
  }) async {
    await Future.delayed(const Duration(milliseconds: 100));
    if (isBookmarked) {
      _bookmarkedIds.add(lessonId);
    } else {
      _bookmarkedIds.remove(lessonId);
    }
    return const Right(null);
  }

  @override
  Future<Either<Failure, void>> downloadLesson(String lessonId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _downloadedIds.add(lessonId);
    return const Right(null);
  }

  @override
  Future<Either<Failure, void>> removeDownloadedLesson(String lessonId) async {
    await Future.delayed(const Duration(milliseconds: 100));
    _downloadedIds.remove(lessonId);
    return const Right(null);
  }

  @override
  Future<Either<Failure, void>> markLessonViewed({
    required String userId,
    required String lessonId,
  }) async {
    await Future.delayed(const Duration(milliseconds: 100));
    return const Right(null);
  }

  @override
  Future<Either<Failure, void>> markLessonCompleted({
    required String userId,
    required String lessonId,
  }) async {
    await Future.delayed(const Duration(milliseconds: 100));
    return const Right(null);
  }

  @override
  Future<Either<Failure, void>> rateLesson({
    required String lessonId,
    required double rating,
  }) async {
    await Future.delayed(const Duration(milliseconds: 100));
    return const Right(null);
  }

  @override
  Future<Either<Failure, Map<String, int>>> getCategoriesWithCount() async {
    await Future.delayed(const Duration(milliseconds: 200));
    final categories = <String, int>{};
    for (final lesson in _demoLessons) {
      categories[lesson.category] = (categories[lesson.category] ?? 0) + 1;
    }
    return Right(categories);
  }
}
