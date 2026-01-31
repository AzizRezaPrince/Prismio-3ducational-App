import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';

class TeacherAPIClient {
  late Dio dio;
  final String baseUrl;
  final FirebaseAuth? firebaseAuth;

  TeacherAPIClient({
    this.baseUrl = 'http://localhost:8000/api',
    this.firebaseAuth,
  }) {
    dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {'Content-Type': 'application/json'},
      ),
    );

    // Add interceptor for Firebase token
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final user =
              firebaseAuth?.currentUser ?? FirebaseAuth.instance.currentUser;
          if (user != null) {
            try {
              final token = await user.getIdToken();
              options.headers['Authorization'] = 'Bearer $token';
            } catch (e) {
              print('Error getting Firebase token: $e');
            }
          }
          return handler.next(options);
        },
        onError: (error, handler) {
          print('API Error: ${error.message}');
          return handler.next(error);
        },
      ),
    );
  }

  // Teachers Endpoints
  Future<Response> registerTeacher({
    required String uid,
    required Map<String, dynamic> teacherData,
  }) {
    return dio.post(
      '/teachers/register',
      queryParameters: {'user_id': uid},
      data: teacherData,
    );
  }

  Future<Response> getTeacher(String teacherId) {
    return dio.get('/teachers/$teacherId');
  }

  Future<Response> updateTeacher(
    String teacherId,
    Map<String, dynamic> updateData,
  ) {
    return dio.put('/teachers/$teacherId', data: updateData);
  }

  Future<Response> getTeacherStatistics(String teacherId) {
    return dio.get('/teachers/$teacherId/statistics');
  }

  // Classrooms Endpoints
  Future<Response> createClassroom({
    required String teacherId,
    required Map<String, dynamic> classroomData,
  }) {
    return dio.post(
      '/classrooms/create',
      queryParameters: {'teacher_id': teacherId},
      data: classroomData,
    );
  }

  Future<Response> getTeacherClassrooms(String teacherId) {
    return dio.get('/classrooms/teacher/$teacherId');
  }

  Future<Response> getClassroom(String classroomId) {
    return dio.get('/classrooms/$classroomId');
  }

  Future<Response> updateClassroom(
    String classroomId,
    Map<String, dynamic> updateData,
  ) {
    return dio.put('/classrooms/$classroomId', data: updateData);
  }

  Future<Response> addStudentToClassroom(String classroomId, String studentId) {
    return dio.post(
      '/classrooms/$classroomId/add-student',
      queryParameters: {'student_id': studentId},
    );
  }

  Future<Response> deleteClassroom(String classroomId) {
    return dio.delete('/classrooms/$classroomId');
  }

  // Lessons Endpoints
  Future<Response> createLesson({
    required String teacherId,
    required Map<String, dynamic> lessonData,
  }) {
    return dio.post(
      '/lessons/create',
      queryParameters: {'teacher_id': teacherId},
      data: lessonData,
    );
  }

  Future<Response> getClassroomLessons(String classroomId) {
    return dio.get('/lessons/classroom/$classroomId');
  }

  Future<Response> getLesson(String lessonId) {
    return dio.get('/lessons/$lessonId');
  }

  Future<Response> updateLesson(
    String lessonId,
    Map<String, dynamic> updateData,
  ) {
    return dio.put('/lessons/$lessonId', data: updateData);
  }

  Future<Response> publishLesson(String lessonId) {
    return dio.post('/lessons/$lessonId/publish');
  }

  Future<Response> deleteLesson(String lessonId) {
    return dio.delete('/lessons/$lessonId');
  }

  // Quizzes Endpoints
  Future<Response> createQuiz({
    required String teacherId,
    required Map<String, dynamic> quizData,
  }) {
    return dio.post(
      '/quizzes/create',
      queryParameters: {'teacher_id': teacherId},
      data: quizData,
    );
  }

  Future<Response> getClassroomQuizzes(String classroomId) {
    return dio.get('/quizzes/classroom/$classroomId');
  }

  Future<Response> getQuiz(String quizId) {
    return dio.get('/quizzes/$quizId');
  }

  Future<Response> updateQuiz(String quizId, Map<String, dynamic> updateData) {
    return dio.put('/quizzes/$quizId', data: updateData);
  }

  Future<Response> publishQuiz(String quizId) {
    return dio.post('/quizzes/$quizId/publish');
  }

  Future<Response> getQuizResults(String quizId) {
    return dio.get('/quizzes/$quizId/results');
  }

  Future<Response> deleteQuiz(String quizId) {
    return dio.delete('/quizzes/$quizId');
  }

  // Students Endpoints
  Future<Response> getClassroomStudents(String classroomId) {
    return dio.get('/students/classroom/$classroomId');
  }

  Future<Response> getStudentProgress(String studentId) {
    return dio.get('/students/$studentId/progress');
  }

  Future<Response> getClassroomStudentPerformance(String classroomId) {
    return dio.get('/students/classroom/$classroomId/performance');
  }

  // Analytics Endpoints
  Future<Response> getTeacherDashboard(String teacherId) {
    return dio.get('/analytics/teacher/$teacherId/dashboard');
  }

  Future<Response> getClassroomOverview(String classroomId) {
    return dio.get('/analytics/classroom/$classroomId/overview');
  }

  Future<Response> getClassroomAttendance(String classroomId) {
    return dio.get('/analytics/classroom/$classroomId/attendance');
  }
}
