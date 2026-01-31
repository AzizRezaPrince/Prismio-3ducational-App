import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/datasources/teacher_api_client.dart';

// Events
abstract class TeacherEvent extends Equatable {
  const TeacherEvent();

  @override
  List<Object?> get props => [];
}

class GetTeacherProfileRequested extends TeacherEvent {
  final String teacherId;
  const GetTeacherProfileRequested({required this.teacherId});

  @override
  List<Object?> get props => [teacherId];
}

class RegisterTeacherRequested extends TeacherEvent {
  final String uid;
  final Map<String, dynamic> teacherData;
  const RegisterTeacherRequested({
    required this.uid,
    required this.teacherData,
  });

  @override
  List<Object?> get props => [uid, teacherData];
}

class UpdateTeacherRequested extends TeacherEvent {
  final String teacherId;
  final Map<String, dynamic> updateData;
  const UpdateTeacherRequested({
    required this.teacherId,
    required this.updateData,
  });

  @override
  List<Object?> get props => [teacherId, updateData];
}

class GetTeacherDashboardRequested extends TeacherEvent {
  final String teacherId;
  const GetTeacherDashboardRequested({required this.teacherId});

  @override
  List<Object?> get props => [teacherId];
}

class GetTeacherStatisticsRequested extends TeacherEvent {
  final String teacherId;
  const GetTeacherStatisticsRequested({required this.teacherId});

  @override
  List<Object?> get props => [teacherId];
}

class CreateClassroomRequested extends TeacherEvent {
  final String teacherId;
  final Map<String, dynamic> classroomData;
  const CreateClassroomRequested({
    required this.teacherId,
    required this.classroomData,
  });

  @override
  List<Object?> get props => [teacherId, classroomData];
}

class GetTeacherClassroomsRequested extends TeacherEvent {
  final String teacherId;
  const GetTeacherClassroomsRequested({required this.teacherId});

  @override
  List<Object?> get props => [teacherId];
}

class GetClassroomDetailsRequested extends TeacherEvent {
  final String classroomId;
  const GetClassroomDetailsRequested({required this.classroomId});

  @override
  List<Object?> get props => [classroomId];
}

class UpdateClassroomRequested extends TeacherEvent {
  final String classroomId;
  final Map<String, dynamic> updateData;
  const UpdateClassroomRequested({
    required this.classroomId,
    required this.updateData,
  });

  @override
  List<Object?> get props => [classroomId, updateData];
}

class DeleteClassroomRequested extends TeacherEvent {
  final String classroomId;
  const DeleteClassroomRequested({required this.classroomId});

  @override
  List<Object?> get props => [classroomId];
}

class CreateLessonRequested extends TeacherEvent {
  final String teacherId;
  final Map<String, dynamic> lessonData;
  const CreateLessonRequested({
    required this.teacherId,
    required this.lessonData,
  });

  @override
  List<Object?> get props => [teacherId, lessonData];
}

class GetClassroomLessonsRequested extends TeacherEvent {
  final String classroomId;
  const GetClassroomLessonsRequested({required this.classroomId});

  @override
  List<Object?> get props => [classroomId];
}

class PublishLessonRequested extends TeacherEvent {
  final String lessonId;
  const PublishLessonRequested({required this.lessonId});

  @override
  List<Object?> get props => [lessonId];
}

class CreateQuizRequested extends TeacherEvent {
  final String teacherId;
  final Map<String, dynamic> quizData;
  const CreateQuizRequested({required this.teacherId, required this.quizData});

  @override
  List<Object?> get props => [teacherId, quizData];
}

class GetClassroomQuizzesRequested extends TeacherEvent {
  final String classroomId;
  const GetClassroomQuizzesRequested({required this.classroomId});

  @override
  List<Object?> get props => [classroomId];
}

class GetQuizResultsRequested extends TeacherEvent {
  final String quizId;
  const GetQuizResultsRequested({required this.quizId});

  @override
  List<Object?> get props => [quizId];
}

class GetClassroomStudentsRequested extends TeacherEvent {
  final String classroomId;
  const GetClassroomStudentsRequested({required this.classroomId});

  @override
  List<Object?> get props => [classroomId];
}

class GetClassroomAnalyticsRequested extends TeacherEvent {
  final String classroomId;
  const GetClassroomAnalyticsRequested({required this.classroomId});

  @override
  List<Object?> get props => [classroomId];
}

// States
abstract class TeacherState extends Equatable {
  const TeacherState();

  @override
  List<Object?> get props => [];
}

class TeacherInitial extends TeacherState {
  const TeacherInitial();
}

class TeacherLoading extends TeacherState {
  const TeacherLoading();
}

class TeacherProfileLoaded extends TeacherState {
  final Map<String, dynamic> profile;
  const TeacherProfileLoaded({required this.profile});

  @override
  List<Object?> get props => [profile];
}

class TeacherRegistered extends TeacherState {
  final String teacherId;
  const TeacherRegistered({required this.teacherId});

  @override
  List<Object?> get props => [teacherId];
}

class TeacherUpdated extends TeacherState {
  final Map<String, dynamic> updatedData;
  const TeacherUpdated({required this.updatedData});

  @override
  List<Object?> get props => [updatedData];
}

class DashboardLoaded extends TeacherState {
  final Map<String, dynamic> dashboardData;
  const DashboardLoaded({required this.dashboardData});

  @override
  List<Object?> get props => [dashboardData];
}

class StatisticsLoaded extends TeacherState {
  final Map<String, dynamic> statistics;
  const StatisticsLoaded({required this.statistics});

  @override
  List<Object?> get props => [statistics];
}

class ClassroomCreated extends TeacherState {
  final String classroomId;
  final Map<String, dynamic> classroomData;
  const ClassroomCreated({
    required this.classroomId,
    required this.classroomData,
  });

  @override
  List<Object?> get props => [classroomId, classroomData];
}

class ClassroomsLoaded extends TeacherState {
  final List<dynamic> classrooms;
  const ClassroomsLoaded({required this.classrooms});

  @override
  List<Object?> get props => [classrooms];
}

class ClassroomDetailsLoaded extends TeacherState {
  final Map<String, dynamic> classroom;
  const ClassroomDetailsLoaded({required this.classroom});

  @override
  List<Object?> get props => [classroom];
}

class ClassroomUpdated extends TeacherState {
  final Map<String, dynamic> updatedClassroom;
  const ClassroomUpdated({required this.updatedClassroom});

  @override
  List<Object?> get props => [updatedClassroom];
}

class ClassroomDeleted extends TeacherState {
  final String classroomId;
  const ClassroomDeleted({required this.classroomId});

  @override
  List<Object?> get props => [classroomId];
}

class LessonCreated extends TeacherState {
  final String lessonId;
  final Map<String, dynamic> lessonData;
  const LessonCreated({required this.lessonId, required this.lessonData});

  @override
  List<Object?> get props => [lessonId, lessonData];
}

class LessonsLoaded extends TeacherState {
  final List<dynamic> lessons;
  const LessonsLoaded({required this.lessons});

  @override
  List<Object?> get props => [lessons];
}

class LessonPublished extends TeacherState {
  final String lessonId;
  const LessonPublished({required this.lessonId});

  @override
  List<Object?> get props => [lessonId];
}

class QuizCreated extends TeacherState {
  final String quizId;
  final Map<String, dynamic> quizData;
  const QuizCreated({required this.quizId, required this.quizData});

  @override
  List<Object?> get props => [quizId, quizData];
}

class QuizzesLoaded extends TeacherState {
  final List<dynamic> quizzes;
  const QuizzesLoaded({required this.quizzes});

  @override
  List<Object?> get props => [quizzes];
}

class QuizResultsLoaded extends TeacherState {
  final List<dynamic> results;
  const QuizResultsLoaded({required this.results});

  @override
  List<Object?> get props => [results];
}

class StudentsLoaded extends TeacherState {
  final List<dynamic> students;
  const StudentsLoaded({required this.students});

  @override
  List<Object?> get props => [students];
}

class ClassroomAnalyticsLoaded extends TeacherState {
  final Map<String, dynamic> analytics;
  const ClassroomAnalyticsLoaded({required this.analytics});

  @override
  List<Object?> get props => [analytics];
}

class TeacherError extends TeacherState {
  final String message;
  const TeacherError({required this.message});

  @override
  List<Object?> get props => [message];
}

// BLoC
class TeacherBloc extends Bloc<TeacherEvent, TeacherState> {
  final TeacherAPIClient apiClient;

  TeacherBloc({required this.apiClient}) : super(const TeacherInitial()) {
    on<GetTeacherProfileRequested>(_onGetProfile);
    on<RegisterTeacherRequested>(_onRegisterTeacher);
    on<UpdateTeacherRequested>(_onUpdateTeacher);
    on<GetTeacherDashboardRequested>(_onGetDashboard);
    on<GetTeacherStatisticsRequested>(_onGetStatistics);
    on<CreateClassroomRequested>(_onCreateClassroom);
    on<GetTeacherClassroomsRequested>(_onGetClassrooms);
    on<GetClassroomDetailsRequested>(_onGetClassroomDetails);
    on<UpdateClassroomRequested>(_onUpdateClassroom);
    on<DeleteClassroomRequested>(_onDeleteClassroom);
    on<CreateLessonRequested>(_onCreateLesson);
    on<GetClassroomLessonsRequested>(_onGetLessons);
    on<PublishLessonRequested>(_onPublishLesson);
    on<CreateQuizRequested>(_onCreateQuiz);
    on<GetClassroomQuizzesRequested>(_onGetQuizzes);
    on<GetQuizResultsRequested>(_onGetQuizResults);
    on<GetClassroomStudentsRequested>(_onGetStudents);
    on<GetClassroomAnalyticsRequested>(_onGetAnalytics);
  }

  Future<void> _onGetProfile(
    GetTeacherProfileRequested event,
    Emitter<TeacherState> emit,
  ) async {
    emit(const TeacherLoading());
    try {
      final response = await apiClient.getTeacher(event.teacherId);
      emit(
        TeacherProfileLoaded(profile: response.data['data'] ?? response.data),
      );
    } catch (e) {
      emit(TeacherError(message: e.toString()));
    }
  }

  Future<void> _onRegisterTeacher(
    RegisterTeacherRequested event,
    Emitter<TeacherState> emit,
  ) async {
    emit(const TeacherLoading());
    try {
      await apiClient.registerTeacher(
        uid: event.uid,
        teacherData: event.teacherData,
      );
      emit(TeacherRegistered(teacherId: event.uid));
    } catch (e) {
      emit(TeacherError(message: e.toString()));
    }
  }

  Future<void> _onUpdateTeacher(
    UpdateTeacherRequested event,
    Emitter<TeacherState> emit,
  ) async {
    emit(const TeacherLoading());
    try {
      final response = await apiClient.updateTeacher(
        event.teacherId,
        event.updateData,
      );
      emit(TeacherUpdated(updatedData: response.data['data'] ?? response.data));
    } catch (e) {
      emit(TeacherError(message: e.toString()));
    }
  }

  Future<void> _onGetDashboard(
    GetTeacherDashboardRequested event,
    Emitter<TeacherState> emit,
  ) async {
    emit(const TeacherLoading());
    try {
      final response = await apiClient.getTeacherDashboard(event.teacherId);
      emit(
        DashboardLoaded(dashboardData: response.data['data'] ?? response.data),
      );
    } catch (e) {
      emit(TeacherError(message: e.toString()));
    }
  }

  Future<void> _onGetStatistics(
    GetTeacherStatisticsRequested event,
    Emitter<TeacherState> emit,
  ) async {
    emit(const TeacherLoading());
    try {
      final response = await apiClient.getTeacherStatistics(event.teacherId);
      emit(
        StatisticsLoaded(statistics: response.data['data'] ?? response.data),
      );
    } catch (e) {
      emit(TeacherError(message: e.toString()));
    }
  }

  Future<void> _onCreateClassroom(
    CreateClassroomRequested event,
    Emitter<TeacherState> emit,
  ) async {
    emit(const TeacherLoading());
    try {
      final response = await apiClient.createClassroom(
        teacherId: event.teacherId,
        classroomData: event.classroomData,
      );
      final classroomId =
          response.data['data']['classroom_id'] ??
          response.data['classroom_id'] ??
          'unknown';
      emit(
        ClassroomCreated(
          classroomId: classroomId,
          classroomData: response.data['data'] ?? response.data,
        ),
      );
    } catch (e) {
      emit(TeacherError(message: e.toString()));
    }
  }

  Future<void> _onGetClassrooms(
    GetTeacherClassroomsRequested event,
    Emitter<TeacherState> emit,
  ) async {
    emit(const TeacherLoading());
    try {
      final response = await apiClient.getTeacherClassrooms(event.teacherId);
      final classrooms = response.data['data'] is List
          ? response.data['data']
          : [response.data['data']];
      emit(ClassroomsLoaded(classrooms: classrooms));
    } catch (e) {
      emit(TeacherError(message: e.toString()));
    }
  }

  Future<void> _onGetClassroomDetails(
    GetClassroomDetailsRequested event,
    Emitter<TeacherState> emit,
  ) async {
    emit(const TeacherLoading());
    try {
      final response = await apiClient.getClassroom(event.classroomId);
      emit(
        ClassroomDetailsLoaded(
          classroom: response.data['data'] ?? response.data,
        ),
      );
    } catch (e) {
      emit(TeacherError(message: e.toString()));
    }
  }

  Future<void> _onUpdateClassroom(
    UpdateClassroomRequested event,
    Emitter<TeacherState> emit,
  ) async {
    emit(const TeacherLoading());
    try {
      final response = await apiClient.updateClassroom(
        event.classroomId,
        event.updateData,
      );
      emit(
        ClassroomUpdated(
          updatedClassroom: response.data['data'] ?? response.data,
        ),
      );
    } catch (e) {
      emit(TeacherError(message: e.toString()));
    }
  }

  Future<void> _onDeleteClassroom(
    DeleteClassroomRequested event,
    Emitter<TeacherState> emit,
  ) async {
    emit(const TeacherLoading());
    try {
      await apiClient.deleteClassroom(event.classroomId);
      emit(ClassroomDeleted(classroomId: event.classroomId));
    } catch (e) {
      emit(TeacherError(message: e.toString()));
    }
  }

  Future<void> _onCreateLesson(
    CreateLessonRequested event,
    Emitter<TeacherState> emit,
  ) async {
    emit(const TeacherLoading());
    try {
      final response = await apiClient.createLesson(
        teacherId: event.teacherId,
        lessonData: event.lessonData,
      );
      final lessonId =
          response.data['data']['lesson_id'] ??
          response.data['lesson_id'] ??
          'unknown';
      emit(
        LessonCreated(
          lessonId: lessonId,
          lessonData: response.data['data'] ?? response.data,
        ),
      );
    } catch (e) {
      emit(TeacherError(message: e.toString()));
    }
  }

  Future<void> _onGetLessons(
    GetClassroomLessonsRequested event,
    Emitter<TeacherState> emit,
  ) async {
    emit(const TeacherLoading());
    try {
      final response = await apiClient.getClassroomLessons(event.classroomId);
      final lessons = response.data['data'] is List
          ? response.data['data']
          : [response.data['data']];
      emit(LessonsLoaded(lessons: lessons));
    } catch (e) {
      emit(TeacherError(message: e.toString()));
    }
  }

  Future<void> _onPublishLesson(
    PublishLessonRequested event,
    Emitter<TeacherState> emit,
  ) async {
    emit(const TeacherLoading());
    try {
      await apiClient.publishLesson(event.lessonId);
      emit(LessonPublished(lessonId: event.lessonId));
    } catch (e) {
      emit(TeacherError(message: e.toString()));
    }
  }

  Future<void> _onCreateQuiz(
    CreateQuizRequested event,
    Emitter<TeacherState> emit,
  ) async {
    emit(const TeacherLoading());
    try {
      final response = await apiClient.createQuiz(
        teacherId: event.teacherId,
        quizData: event.quizData,
      );
      final quizId =
          response.data['data']['quiz_id'] ??
          response.data['quiz_id'] ??
          'unknown';
      emit(
        QuizCreated(
          quizId: quizId,
          quizData: response.data['data'] ?? response.data,
        ),
      );
    } catch (e) {
      emit(TeacherError(message: e.toString()));
    }
  }

  Future<void> _onGetQuizzes(
    GetClassroomQuizzesRequested event,
    Emitter<TeacherState> emit,
  ) async {
    emit(const TeacherLoading());
    try {
      final response = await apiClient.getClassroomQuizzes(event.classroomId);
      final quizzes = response.data['data'] is List
          ? response.data['data']
          : [response.data['data']];
      emit(QuizzesLoaded(quizzes: quizzes));
    } catch (e) {
      emit(TeacherError(message: e.toString()));
    }
  }

  Future<void> _onGetQuizResults(
    GetQuizResultsRequested event,
    Emitter<TeacherState> emit,
  ) async {
    emit(const TeacherLoading());
    try {
      final response = await apiClient.getQuizResults(event.quizId);
      final results = response.data['data'] is List
          ? response.data['data']
          : [response.data['data']];
      emit(QuizResultsLoaded(results: results));
    } catch (e) {
      emit(TeacherError(message: e.toString()));
    }
  }

  Future<void> _onGetStudents(
    GetClassroomStudentsRequested event,
    Emitter<TeacherState> emit,
  ) async {
    emit(const TeacherLoading());
    try {
      final response = await apiClient.getClassroomStudents(event.classroomId);
      final students = response.data['data'] is List
          ? response.data['data']
          : [response.data['data']];
      emit(StudentsLoaded(students: students));
    } catch (e) {
      emit(TeacherError(message: e.toString()));
    }
  }

  Future<void> _onGetAnalytics(
    GetClassroomAnalyticsRequested event,
    Emitter<TeacherState> emit,
  ) async {
    emit(const TeacherLoading());
    try {
      final response = await apiClient.getClassroomOverview(event.classroomId);
      emit(
        ClassroomAnalyticsLoaded(
          analytics: response.data['data'] ?? response.data,
        ),
      );
    } catch (e) {
      emit(TeacherError(message: e.toString()));
    }
  }
}
