import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/master_data_models.dart';
import '../../data/repositories/master_data_repository.dart';

part 'master_data_provider.g.dart';

@riverpod
MasterDataRepository masterDataRepository(MasterDataRepositoryRef ref) {
  return MasterDataRepository();
}

// Majors
@riverpod
class MajorsController extends _$MajorsController {
  @override
  FutureOr<List<Major>> build() async {
    return ref.read(masterDataRepositoryProvider).getMajors();
  }

  Future<void> addMajor(String name) async {
    state = const AsyncValue.loading();
    try {
      await ref.read(masterDataRepositoryProvider).createMajor(Major(name: name));
      ref.invalidateSelf();
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> deleteMajor(int id) async {
    state = const AsyncValue.loading();
    try {
      await ref.read(masterDataRepositoryProvider).deleteMajor(id);
      ref.invalidateSelf();
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> updateMajor(int id, String name) async {
    state = const AsyncValue.loading();
    try {
      await ref.read(masterDataRepositoryProvider).updateMajor(Major(id: id, name: name));
      ref.invalidateSelf();
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

// Classes
@riverpod
class ClassesController extends _$ClassesController {
  @override
  FutureOr<List<ClassModel>> build() async {
    return ref.read(masterDataRepositoryProvider).getClasses();
  }

  Future<void> addClass(String name, int majorId) async {
    state = const AsyncValue.loading();
    try {
      await ref.read(masterDataRepositoryProvider).createClass(ClassModel(name: name, majorId: majorId));
      ref.invalidateSelf();
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
  
  Future<void> deleteClass(int id) async {
    state = const AsyncValue.loading();
    try {
      await ref.read(masterDataRepositoryProvider).deleteClass(id);
      ref.invalidateSelf();
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> updateClass(int id, String name, int majorId) async {
    state = const AsyncValue.loading();
    try {
      await ref.read(masterDataRepositoryProvider).updateClass(ClassModel(id: id, name: name, majorId: majorId));
      ref.invalidateSelf();
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

// Subjects
@riverpod
class SubjectsController extends _$SubjectsController {
  @override
  FutureOr<List<Subject>> build() async {
    return ref.read(masterDataRepositoryProvider).getSubjects();
  }

  Future<void> addSubject(String name) async {
    state = const AsyncValue.loading();
    try {
      await ref.read(masterDataRepositoryProvider).createSubject(Subject(name: name));
      ref.invalidateSelf();
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
  
  Future<void> deleteSubject(int id) async {
    state = const AsyncValue.loading();
    try {
      await ref.read(masterDataRepositoryProvider).deleteSubject(id);
      ref.invalidateSelf();
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> updateSubject(int id, String name) async {
    state = const AsyncValue.loading();
    try {
      await ref.read(masterDataRepositoryProvider).updateSubject(Subject(id: id, name: name));
      ref.invalidateSelf();
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
