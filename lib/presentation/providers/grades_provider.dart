import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/grade_model.dart';
import '../../data/repositories/grades_repository.dart';

part 'grades_provider.g.dart';

@riverpod
GradesRepository gradesRepository(GradesRepositoryRef ref) {
  return GradesRepository();
}

@riverpod
class GradesController extends _$GradesController {
  @override
  FutureOr<void> build() {}

  Future<void> submitGrade(Grade grade) async {
    state = const AsyncValue.loading();
    try {
      // Check if grade already exists (you might want to handle this differently)
      // For now, we assume submit is for new grades.
      // If you want to support updates, you should check if grade.id is null or not
      if (grade.id != null) {
        await ref.read(gradesRepositoryProvider).updateGrade(grade);
      } else {
        await ref.read(gradesRepositoryProvider).insertGrade(grade);
      }
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> deleteGrade(int id) async {
    state = const AsyncValue.loading();
    try {
      await ref.read(gradesRepositoryProvider).deleteGrade(id);
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

@riverpod
Future<List<Grade>> studentGrades(StudentGradesRef ref, int studentId) async {
  return ref.read(gradesRepositoryProvider).getGradesByStudent(studentId);
}

@riverpod
Future<List<Grade>> studentSubjectGrades(StudentSubjectGradesRef ref, int studentId, int subjectId) async {
  return ref.read(gradesRepositoryProvider).getGradesByStudentAndSubject(studentId, subjectId);
}
