import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/subject_weight_model.dart';
import '../../data/repositories/subject_weight_repository.dart';

part 'subject_weight_provider.g.dart';

@riverpod
SubjectWeightRepository subjectWeightRepository(SubjectWeightRepositoryRef ref) {
  return SubjectWeightRepository();
}

@riverpod
class SubjectWeightsController extends _$SubjectWeightsController {
  @override
  FutureOr<List<SubjectWeight>> build() async {
    return ref.read(subjectWeightRepositoryProvider).getWeights();
  }

  Future<void> updateWeight(SubjectWeight weight) async {
    state = const AsyncValue.loading();
    try {
      // Validate weights sum to 100
      if (!weight.isValid) {
        throw Exception('Weights must sum to 100%');
      }
      
      await ref.read(subjectWeightRepositoryProvider).updateWeight(weight);
      ref.invalidateSelf();
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> resetToDefaults(int subjectId) async {
    state = const AsyncValue.loading();
    try {
      await ref.read(subjectWeightRepositoryProvider).resetToDefaults(subjectId);
      ref.invalidateSelf();
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
