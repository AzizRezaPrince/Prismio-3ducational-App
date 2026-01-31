import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/classroom_entity.dart';
import '../../domain/repositories/classroom_repository.dart';
import 'classroom_event.dart';
import 'classroom_state.dart';

/// ClassroomBloc - Manages classroom state and operations
class ClassroomBloc extends Bloc<ClassroomEvent, ClassroomState> {
  final ClassroomRepository _classroomRepository;

  // Stream subscriptions for real-time updates
  StreamSubscription? _classroomSubscription;
  StreamSubscription? _membersSubscription;
  StreamSubscription? _announcementsSubscription;

  ClassroomBloc({required ClassroomRepository classroomRepository})
    : _classroomRepository = classroomRepository,
      super(ClassroomState.initial()) {
    // Loading events
    on<ClassroomLoadRequested>(_onClassroomLoadRequested);
    on<ClassroomTeachingLoadRequested>(_onTeachingLoadRequested);
    on<ClassroomEnrolledLoadRequested>(_onEnrolledLoadRequested);
    on<ClassroomAllLoadRequested>(_onAllLoadRequested);

    // CRUD events
    on<ClassroomCreateRequested>(_onCreateRequested);
    on<ClassroomUpdateRequested>(_onUpdateRequested);
    on<ClassroomDeleteRequested>(_onDeleteRequested);
    on<ClassroomArchiveRequested>(_onArchiveRequested);

    // Membership events
    on<ClassroomJoinRequested>(_onJoinRequested);
    on<ClassroomPreviewRequested>(_onPreviewRequested);
    on<ClassroomLeaveRequested>(_onLeaveRequested);
    on<ClassroomRemoveMemberRequested>(_onRemoveMemberRequested);
    on<ClassroomInviteGenerateRequested>(_onInviteGenerateRequested);
    on<ClassroomInviteRevokeRequested>(_onInviteRevokeRequested);
    on<ClassroomMembersLoadRequested>(_onMembersLoadRequested);

    // Content events
    on<ClassroomAttachContentRequested>(_onAttachContentRequested);
    on<ClassroomDetachContentRequested>(_onDetachContentRequested);

    // Announcement events
    on<ClassroomAnnouncementsLoadRequested>(_onAnnouncementsLoadRequested);
    on<ClassroomAnnouncementCreateRequested>(_onAnnouncementCreateRequested);
    on<ClassroomAnnouncementUpdateRequested>(_onAnnouncementUpdateRequested);
    on<ClassroomAnnouncementDeleteRequested>(_onAnnouncementDeleteRequested);
    on<ClassroomAnnouncementPinToggled>(_onAnnouncementPinToggled);

    // Meeting events
    on<ClassroomLiveClassStartRequested>(_onLiveClassStartRequested);
    on<ClassroomLiveClassEndRequested>(_onLiveClassEndRequested);

    // Settings events
    on<ClassroomSettingsUpdateRequested>(_onSettingsUpdateRequested);

    // Utility events
    on<ClassroomClearRequested>(_onClearRequested);
    on<ClassroomErrorCleared>(_onErrorCleared);
  }

  // ============ LOADING HANDLERS ============

  Future<void> _onClassroomLoadRequested(
    ClassroomLoadRequested event,
    Emitter<ClassroomState> emit,
  ) async {
    emit(
      state.copyWith(
        loadingState: ClassroomLoadingState.loading,
        clearError: true,
      ),
    );

    final result = await _classroomRepository.getClassroom(event.classroomId);

    result.fold(
      (failure) => emit(
        state.copyWith(
          loadingState: ClassroomLoadingState.error,
          errorMessage: failure.message,
        ),
      ),
      (classroom) {
        emit(
          state.copyWith(
            currentClassroom: classroom,
            loadingState: ClassroomLoadingState.loaded,
          ),
        );

        // Auto-load members and announcements for the classroom
        add(ClassroomMembersLoadRequested(classroomId: event.classroomId));
        add(
          ClassroomAnnouncementsLoadRequested(classroomId: event.classroomId),
        );
      },
    );
  }

  Future<void> _onTeachingLoadRequested(
    ClassroomTeachingLoadRequested event,
    Emitter<ClassroomState> emit,
  ) async {
    emit(
      state.copyWith(
        loadingState: ClassroomLoadingState.loadingClassrooms,
        clearError: true,
      ),
    );

    final result = await _classroomRepository.getTeachingClassrooms(
      event.teacherId,
      includeArchived: event.includeArchived,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          loadingState: ClassroomLoadingState.error,
          errorMessage: failure.message,
        ),
      ),
      (classrooms) => emit(
        state.copyWith(
          teachingClassrooms: classrooms,
          loadingState: ClassroomLoadingState.loaded,
        ),
      ),
    );
  }

  Future<void> _onEnrolledLoadRequested(
    ClassroomEnrolledLoadRequested event,
    Emitter<ClassroomState> emit,
  ) async {
    emit(
      state.copyWith(
        loadingState: ClassroomLoadingState.loadingClassrooms,
        clearError: true,
      ),
    );

    final result = await _classroomRepository.getEnrolledClassrooms(
      event.studentId,
      includeArchived: event.includeArchived,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          loadingState: ClassroomLoadingState.error,
          errorMessage: failure.message,
        ),
      ),
      (classrooms) => emit(
        state.copyWith(
          enrolledClassrooms: classrooms,
          loadingState: ClassroomLoadingState.loaded,
        ),
      ),
    );
  }

  Future<void> _onAllLoadRequested(
    ClassroomAllLoadRequested event,
    Emitter<ClassroomState> emit,
  ) async {
    emit(
      state.copyWith(
        loadingState: ClassroomLoadingState.loadingClassrooms,
        clearError: true,
      ),
    );

    // Load both teaching and enrolled classrooms
    final teachingResult = await _classroomRepository.getTeachingClassrooms(
      event.odId,
      includeArchived: event.includeArchived,
    );

    final enrolledResult = await _classroomRepository.getEnrolledClassrooms(
      event.odId,
      includeArchived: event.includeArchived,
    );

    List<ClassroomEntity> teachingClassrooms = [];
    List<ClassroomEntity> enrolledClassrooms = [];
    String? errorMessage;

    teachingResult.fold(
      (failure) => errorMessage = failure.message,
      (classrooms) => teachingClassrooms = classrooms,
    );

    enrolledResult.fold(
      (failure) => errorMessage ??= failure.message,
      (classrooms) => enrolledClassrooms = classrooms,
    );

    if (errorMessage != null) {
      emit(
        state.copyWith(
          loadingState: ClassroomLoadingState.error,
          errorMessage: errorMessage,
        ),
      );
    } else {
      emit(
        state.copyWith(
          teachingClassrooms: teachingClassrooms,
          enrolledClassrooms: enrolledClassrooms,
          loadingState: ClassroomLoadingState.loaded,
        ),
      );
    }
  }

  // ============ CRUD HANDLERS ============

  Future<void> _onCreateRequested(
    ClassroomCreateRequested event,
    Emitter<ClassroomState> emit,
  ) async {
    emit(
      state.copyWith(
        loadingState: ClassroomLoadingState.creatingClassroom,
        clearError: true,
      ),
    );

    final result = await _classroomRepository.createClassroom(
      title: event.title,
      description: event.description,
      subject: event.subject,
      section: event.section,
      room: event.room,
      teacherId: event.teacherId,
      teacherName: event.teacherName,
      teacherPhotoUrl: event.teacherPhotoUrl,
      coverImageUrl: event.coverImageUrl,
      themeColor: event.themeColor,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          loadingState: ClassroomLoadingState.error,
          errorMessage: 'Failed to create classroom: ${failure.message}',
        ),
      ),
      (classroom) => emit(
        state.copyWith(
          teachingClassrooms: [classroom, ...state.teachingClassrooms],
          currentClassroom: classroom,
          loadingState: ClassroomLoadingState.loaded,
          successMessage: 'Classroom created successfully!',
        ),
      ),
    );
  }

  Future<void> _onUpdateRequested(
    ClassroomUpdateRequested event,
    Emitter<ClassroomState> emit,
  ) async {
    emit(
      state.copyWith(
        loadingState: ClassroomLoadingState.updatingClassroom,
        clearError: true,
      ),
    );

    final result = await _classroomRepository.updateClassroom(event.classroom);

    result.fold(
      (failure) => emit(
        state.copyWith(
          loadingState: ClassroomLoadingState.error,
          errorMessage: 'Failed to update classroom: ${failure.message}',
        ),
      ),
      (updatedClassroom) {
        // Update in local state
        final updatedTeaching = state.teachingClassrooms.map((c) {
          return c.id == updatedClassroom.id ? updatedClassroom : c;
        }).toList();

        emit(
          state.copyWith(
            teachingClassrooms: updatedTeaching,
            currentClassroom: state.currentClassroom?.id == updatedClassroom.id
                ? updatedClassroom
                : state.currentClassroom,
            loadingState: ClassroomLoadingState.loaded,
            successMessage: 'Classroom updated successfully!',
          ),
        );
      },
    );
  }

  Future<void> _onDeleteRequested(
    ClassroomDeleteRequested event,
    Emitter<ClassroomState> emit,
  ) async {
    emit(
      state.copyWith(
        loadingState: ClassroomLoadingState.deletingClassroom,
        clearError: true,
      ),
    );

    final result = await _classroomRepository.deleteClassroom(
      event.classroomId,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          loadingState: ClassroomLoadingState.error,
          errorMessage: 'Failed to delete classroom: ${failure.message}',
        ),
      ),
      (_) {
        // Remove from local state
        final updatedTeaching = state.teachingClassrooms
            .where((c) => c.id != event.classroomId)
            .toList();

        emit(
          state.copyWith(
            teachingClassrooms: updatedTeaching,
            clearCurrentClassroom:
                state.currentClassroom?.id == event.classroomId,
            loadingState: ClassroomLoadingState.loaded,
            successMessage: 'Classroom deleted successfully!',
          ),
        );
      },
    );
  }

  Future<void> _onArchiveRequested(
    ClassroomArchiveRequested event,
    Emitter<ClassroomState> emit,
  ) async {
    emit(
      state.copyWith(
        loadingState: ClassroomLoadingState.updatingClassroom,
        clearError: true,
      ),
    );

    final result = await _classroomRepository.archiveClassroom(
      event.classroomId,
      archive: event.archive,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          loadingState: ClassroomLoadingState.error,
          errorMessage: 'Failed to archive classroom: ${failure.message}',
        ),
      ),
      (_) {
        final action = event.archive ? 'archived' : 'unarchived';
        emit(
          state.copyWith(
            loadingState: ClassroomLoadingState.loaded,
            successMessage: 'Classroom $action successfully!',
          ),
        );
      },
    );
  }

  // ============ MEMBERSHIP HANDLERS ============

  Future<void> _onJoinRequested(
    ClassroomJoinRequested event,
    Emitter<ClassroomState> emit,
  ) async {
    emit(
      state.copyWith(
        loadingState: ClassroomLoadingState.joiningClassroom,
        clearError: true,
      ),
    );

    final result = await _classroomRepository.joinClassroom(
      code: event.code,
      odId: event.odId,
      userName: event.userName,
      userEmail: event.userEmail,
      userPhotoUrl: event.userPhotoUrl,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          loadingState: ClassroomLoadingState.error,
          errorMessage: failure.message,
        ),
      ),
      (member) async {
        // Fetch the classroom to add to enrolled list
        final classroomResult = await _classroomRepository.getClassroom(
          member.classroomId,
        );

        classroomResult.fold(
          (failure) => emit(
            state.copyWith(
              loadingState: ClassroomLoadingState.loaded,
              successMessage: 'Joined classroom successfully!',
              clearPreviewClassroom: true,
            ),
          ),
          (classroom) => emit(
            state.copyWith(
              enrolledClassrooms: [classroom, ...state.enrolledClassrooms],
              currentClassroom: classroom,
              clearPreviewClassroom: true,
              loadingState: ClassroomLoadingState.loaded,
              successMessage: 'Joined "${classroom.title}" successfully!',
            ),
          ),
        );
      },
    );
  }

  Future<void> _onPreviewRequested(
    ClassroomPreviewRequested event,
    Emitter<ClassroomState> emit,
  ) async {
    emit(
      state.copyWith(
        loadingState: ClassroomLoadingState.loading,
        clearError: true,
        clearPreviewClassroom: true,
      ),
    );

    final result = await _classroomRepository.getClassroomByCode(event.code);

    result.fold(
      (failure) => emit(
        state.copyWith(
          loadingState: ClassroomLoadingState.error,
          errorMessage: 'Invalid class code. Please check and try again.',
        ),
      ),
      (classroom) => emit(
        state.copyWith(
          previewClassroom: classroom,
          loadingState: ClassroomLoadingState.loaded,
        ),
      ),
    );
  }

  Future<void> _onLeaveRequested(
    ClassroomLeaveRequested event,
    Emitter<ClassroomState> emit,
  ) async {
    emit(
      state.copyWith(
        loadingState: ClassroomLoadingState.leavingClassroom,
        clearError: true,
      ),
    );

    final result = await _classroomRepository.leaveClassroom(
      classroomId: event.classroomId,
      odId: event.odId,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          loadingState: ClassroomLoadingState.error,
          errorMessage: 'Failed to leave classroom: ${failure.message}',
        ),
      ),
      (_) {
        // Remove from enrolled classrooms
        final updatedEnrolled = state.enrolledClassrooms
            .where((c) => c.id != event.classroomId)
            .toList();

        emit(
          state.copyWith(
            enrolledClassrooms: updatedEnrolled,
            clearCurrentClassroom:
                state.currentClassroom?.id == event.classroomId,
            loadingState: ClassroomLoadingState.loaded,
            successMessage: 'You have left the classroom.',
          ),
        );
      },
    );
  }

  Future<void> _onRemoveMemberRequested(
    ClassroomRemoveMemberRequested event,
    Emitter<ClassroomState> emit,
  ) async {
    final result = await _classroomRepository.removeMember(
      classroomId: event.classroomId,
      memberId: event.memberId,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          errorMessage: 'Failed to remove member: ${failure.message}',
        ),
      ),
      (_) {
        // Update local members list
        final updatedMembers = state.members
            .where((m) => m.odId != event.memberId)
            .toList();
        final updatedStudents = state.students
            .where((m) => m.odId != event.memberId)
            .toList();

        emit(
          state.copyWith(
            members: updatedMembers,
            students: updatedStudents,
            successMessage: 'Member removed successfully.',
          ),
        );
      },
    );
  }

  Future<void> _onInviteGenerateRequested(
    ClassroomInviteGenerateRequested event,
    Emitter<ClassroomState> emit,
  ) async {
    emit(
      state.copyWith(
        inviteCodeState: InviteCodeState.generating,
        clearError: true,
      ),
    );

    final result = await _classroomRepository.generateInviteCode(
      event.classroomId,
      expiresAt: event.expiresAt,
      usageLimit: event.usageLimit,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          inviteCodeState: InviteCodeState.error,
          errorMessage: 'Failed to generate invite code: ${failure.message}',
        ),
      ),
      (newCode) => emit(
        state.copyWith(
          generatedInviteCode: newCode,
          inviteCodeState: InviteCodeState.generated,
          successMessage: 'New invite code generated!',
        ),
      ),
    );
  }

  Future<void> _onInviteRevokeRequested(
    ClassroomInviteRevokeRequested event,
    Emitter<ClassroomState> emit,
  ) async {
    emit(
      state.copyWith(
        inviteCodeState: InviteCodeState.revoking,
        clearError: true,
      ),
    );

    final result = await _classroomRepository.revokeInviteCode(
      event.classroomId,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          inviteCodeState: InviteCodeState.error,
          errorMessage: 'Failed to revoke invite code: ${failure.message}',
        ),
      ),
      (_) => emit(
        state.copyWith(
          clearGeneratedInviteCode: true,
          inviteCodeState: InviteCodeState.revoked,
          successMessage: 'Invite code revoked.',
        ),
      ),
    );
  }

  Future<void> _onMembersLoadRequested(
    ClassroomMembersLoadRequested event,
    Emitter<ClassroomState> emit,
  ) async {
    emit(state.copyWith(loadingState: ClassroomLoadingState.loadingMembers));

    final result = await _classroomRepository.getMembers(
      event.classroomId,
      role: event.role,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          loadingState: ClassroomLoadingState.error,
          errorMessage: 'Failed to load members: ${failure.message}',
        ),
      ),
      (members) {
        // Separate teachers and students
        final teachers = members
            .where(
              (m) =>
                  m.role == ClassroomMemberRole.teacher ||
                  m.role == ClassroomMemberRole.coTeacher,
            )
            .toList();
        final students = members
            .where((m) => m.role == ClassroomMemberRole.student)
            .toList();

        emit(
          state.copyWith(
            members: members,
            teachers: teachers,
            students: students,
            loadingState: ClassroomLoadingState.loaded,
          ),
        );
      },
    );
  }

  // ============ CONTENT HANDLERS ============

  Future<void> _onAttachContentRequested(
    ClassroomAttachContentRequested event,
    Emitter<ClassroomState> emit,
  ) async {
    final result = await _classroomRepository.attachContent(
      classroomId: event.classroomId,
      lessonIds: event.lessonIds,
      modelIds: event.modelIds,
      quizIds: event.quizIds,
      audioTextbookIds: event.audioTextbookIds,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          errorMessage: 'Failed to attach content: ${failure.message}',
        ),
      ),
      (updatedClassroom) {
        emit(
          state.copyWith(
            currentClassroom: updatedClassroom,
            successMessage: 'Content attached successfully!',
          ),
        );
      },
    );
  }

  Future<void> _onDetachContentRequested(
    ClassroomDetachContentRequested event,
    Emitter<ClassroomState> emit,
  ) async {
    final result = await _classroomRepository.detachContent(
      classroomId: event.classroomId,
      lessonIds: event.lessonIds,
      modelIds: event.modelIds,
      quizIds: event.quizIds,
      audioTextbookIds: event.audioTextbookIds,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          errorMessage: 'Failed to remove content: ${failure.message}',
        ),
      ),
      (updatedClassroom) {
        emit(
          state.copyWith(
            currentClassroom: updatedClassroom,
            successMessage: 'Content removed successfully.',
          ),
        );
      },
    );
  }

  // ============ ANNOUNCEMENT HANDLERS ============

  Future<void> _onAnnouncementsLoadRequested(
    ClassroomAnnouncementsLoadRequested event,
    Emitter<ClassroomState> emit,
  ) async {
    emit(
      state.copyWith(loadingState: ClassroomLoadingState.loadingAnnouncements),
    );

    final result = await _classroomRepository.getAnnouncements(
      event.classroomId,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          loadingState: ClassroomLoadingState.error,
          errorMessage: 'Failed to load announcements: ${failure.message}',
        ),
      ),
      (announcements) {
        final pinned = announcements.where((a) => a.isPinned).toList();

        emit(
          state.copyWith(
            announcements: announcements,
            pinnedAnnouncements: pinned,
            loadingState: ClassroomLoadingState.loaded,
          ),
        );
      },
    );
  }

  Future<void> _onAnnouncementCreateRequested(
    ClassroomAnnouncementCreateRequested event,
    Emitter<ClassroomState> emit,
  ) async {
    emit(
      state.copyWith(
        loadingState: ClassroomLoadingState.postingAnnouncement,
        clearError: true,
      ),
    );

    final result = await _classroomRepository.createAnnouncement(
      classroomId: event.classroomId,
      authorId: event.authorId,
      authorName: event.authorName,
      authorPhotoUrl: event.authorPhotoUrl,
      authorRole: event.authorRole,
      content: event.content,
      attachments: event.attachments,
      scheduledFor: event.scheduledFor,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          loadingState: ClassroomLoadingState.error,
          errorMessage: 'Failed to post announcement: ${failure.message}',
        ),
      ),
      (announcement) {
        // Add to local state
        final updatedAnnouncements = [announcement, ...state.announcements];

        emit(
          state.copyWith(
            announcements: updatedAnnouncements,
            loadingState: ClassroomLoadingState.loaded,
            successMessage: 'Announcement posted!',
          ),
        );
      },
    );
  }

  Future<void> _onAnnouncementUpdateRequested(
    ClassroomAnnouncementUpdateRequested event,
    Emitter<ClassroomState> emit,
  ) async {
    final result = await _classroomRepository.updateAnnouncement(
      event.announcement,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          errorMessage: 'Failed to update announcement: ${failure.message}',
        ),
      ),
      (updatedAnnouncement) {
        // Update local state
        final updated = state.announcements.map((a) {
          return a.id == updatedAnnouncement.id ? updatedAnnouncement : a;
        }).toList();

        emit(
          state.copyWith(
            announcements: updated,
            successMessage: 'Announcement updated.',
          ),
        );
      },
    );
  }

  Future<void> _onAnnouncementDeleteRequested(
    ClassroomAnnouncementDeleteRequested event,
    Emitter<ClassroomState> emit,
  ) async {
    final result = await _classroomRepository.deleteAnnouncement(
      classroomId: event.classroomId,
      announcementId: event.announcementId,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          errorMessage: 'Failed to delete announcement: ${failure.message}',
        ),
      ),
      (_) {
        // Remove from local state
        final updated = state.announcements
            .where((a) => a.id != event.announcementId)
            .toList();

        emit(
          state.copyWith(
            announcements: updated,
            successMessage: 'Announcement deleted.',
          ),
        );
      },
    );
  }

  Future<void> _onAnnouncementPinToggled(
    ClassroomAnnouncementPinToggled event,
    Emitter<ClassroomState> emit,
  ) async {
    final result = await _classroomRepository.toggleAnnouncementPin(
      classroomId: event.classroomId,
      announcementId: event.announcementId,
      isPinned: event.isPinned,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          errorMessage: 'Failed to update pin status: ${failure.message}',
        ),
      ),
      (updatedAnnouncement) {
        // Update local state
        final updated = state.announcements.map((a) {
          if (a.id == updatedAnnouncement.id) {
            return updatedAnnouncement;
          }
          return a;
        }).toList();

        final pinned = updated.where((a) => a.isPinned).toList();

        emit(
          state.copyWith(announcements: updated, pinnedAnnouncements: pinned),
        );
      },
    );
  }

  // ============ MEETING HANDLERS ============

  Future<void> _onLiveClassStartRequested(
    ClassroomLiveClassStartRequested event,
    Emitter<ClassroomState> emit,
  ) async {
    emit(
      state.copyWith(
        loadingState: ClassroomLoadingState.startingLiveClass,
        clearError: true,
      ),
    );

    final result = await _classroomRepository.startLiveClass(
      classroomId: event.classroomId,
      hostId: event.hostId,
      hostName: event.hostName,
      hostPhotoUrl: event.hostPhotoUrl,
      topic: event.topic,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          loadingState: ClassroomLoadingState.error,
          errorMessage: 'Failed to start live class: ${failure.message}',
        ),
      ),
      (meetingId) {
        // Update current classroom to show it's live
        final updatedClassroom = state.currentClassroom?.copyWith(isLive: true);

        emit(
          state.copyWith(
            currentClassroom: updatedClassroom,
            activeMeetingId: meetingId,
            loadingState: ClassroomLoadingState.loaded,
            successMessage: 'Live class started!',
          ),
        );
      },
    );
  }

  Future<void> _onLiveClassEndRequested(
    ClassroomLiveClassEndRequested event,
    Emitter<ClassroomState> emit,
  ) async {
    emit(
      state.copyWith(
        loadingState: ClassroomLoadingState.endingLiveClass,
        clearError: true,
      ),
    );

    final result = await _classroomRepository.endLiveClass(event.classroomId);

    result.fold(
      (failure) => emit(
        state.copyWith(
          loadingState: ClassroomLoadingState.error,
          errorMessage: 'Failed to end live class: ${failure.message}',
        ),
      ),
      (_) {
        // Update current classroom to show it's not live
        final updatedClassroom = state.currentClassroom?.copyWith(
          isLive: false,
        );

        emit(
          state.copyWith(
            currentClassroom: updatedClassroom,
            clearActiveMeetingId: true,
            loadingState: ClassroomLoadingState.loaded,
            successMessage: 'Live class ended.',
          ),
        );
      },
    );
  }

  // ============ SETTINGS HANDLERS ============

  Future<void> _onSettingsUpdateRequested(
    ClassroomSettingsUpdateRequested event,
    Emitter<ClassroomState> emit,
  ) async {
    final result = await _classroomRepository.updateSettings(
      classroomId: event.classroomId,
      settings: event.settings,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          errorMessage: 'Failed to update settings: ${failure.message}',
        ),
      ),
      (updatedClassroom) {
        emit(
          state.copyWith(
            currentClassroom: updatedClassroom,
            successMessage: 'Settings updated.',
          ),
        );
      },
    );
  }

  // ============ UTILITY HANDLERS ============

  void _onClearRequested(
    ClassroomClearRequested event,
    Emitter<ClassroomState> emit,
  ) {
    _cancelSubscriptions();
    emit(ClassroomState.initial());
  }

  void _onErrorCleared(
    ClassroomErrorCleared event,
    Emitter<ClassroomState> emit,
  ) {
    emit(state.copyWith(clearError: true, clearSuccessMessage: true));
  }

  void _cancelSubscriptions() {
    _classroomSubscription?.cancel();
    _membersSubscription?.cancel();
    _announcementsSubscription?.cancel();
  }

  @override
  Future<void> close() {
    _cancelSubscriptions();
    return super.close();
  }
}
