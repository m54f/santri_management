import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/people_model.dart';
import '../../data/models/user_model.dart';
import '../../data/repositories/people_repository.dart';

part 'people_provider.g.dart';

@riverpod
PeopleRepository peopleRepository(PeopleRepositoryRef ref) {
  return PeopleRepository();
}

@riverpod
class TeachersController extends _$TeachersController {
  @override
  FutureOr<List<Teacher>> build() async {
    return ref.read(peopleRepositoryProvider).getTeachers();
  }

  Future<void> addTeacher(String username, String password, String name, String nip) async {
    state = const AsyncValue.loading();
    try {
      final user = User(username: username, passwordHash: password, name: name, role: 1);
      await ref.read(peopleRepositoryProvider).createTeacher(user, nip);
      ref.invalidateSelf();
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> updateTeacher(int id, String name, String nip) async {
    state = const AsyncValue.loading();
    try {
      await ref.read(peopleRepositoryProvider).updateTeacher(id, name, nip);
      ref.invalidateSelf();
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

@riverpod
class StudentsController extends _$StudentsController {
  @override
  FutureOr<List<Student>> build() async {
    return ref.read(peopleRepositoryProvider).getStudents();
  }

  Future<void> addStudent(String username, String password, String name, String nis, int classId) async {
    state = const AsyncValue.loading();
    try {
      final user = User(username: username, passwordHash: password, name: name, role: 2);
      await ref.read(peopleRepositoryProvider).createStudent(user, nis, classId);
      ref.invalidateSelf();
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> updateStudent(int id, String name, String nis, int? classId) async {
    state = const AsyncValue.loading();
    try {
      await ref.read(peopleRepositoryProvider).updateStudent(id, name, nis, classId);
      ref.invalidateSelf();
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

@riverpod
Future<List<Student>> studentsByClass(StudentsByClassRef ref, int classId) async {
  return ref.read(peopleRepositoryProvider).getStudentsByClass(classId);
}
