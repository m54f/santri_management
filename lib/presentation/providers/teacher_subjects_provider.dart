import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/teacher_subject_model.dart';
import '../../data/repositories/teacher_subjects_repository.dart';

part 'teacher_subjects_provider.g.dart';

@riverpod
TeacherSubjectsRepository teacherSubjectsRepository(TeacherSubjectsRepositoryRef ref) {
  return TeacherSubjectsRepository();
}

@riverpod
class TeacherSubjectsController extends _$TeacherSubjectsController {
  @override
  FutureOr<List<TeacherSubject>> build(int teacherId) async {
    return ref.read(teacherSubjectsRepositoryProvider).getSubjectsByTeacher(teacherId);
  }

  Future<void> assignSubject(int teacherId, int subjectId) async {
    state = const AsyncValue.loading();
    try {
      await ref.read(teacherSubjectsRepositoryProvider).assignSubject(teacherId, subjectId);
      ref.invalidateSelf();
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> removeSubject(int id) async {
    state = const AsyncValue.loading();
    try {
      await ref.read(teacherSubjectsRepositoryProvider).removeSubject(id);
      ref.invalidateSelf();
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
