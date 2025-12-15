// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subject_weight_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$subjectWeightRepositoryHash() =>
    r'1c17e9d27ba6f2a426188a5ebddd05d6c99cd814';

/// See also [subjectWeightRepository].
@ProviderFor(subjectWeightRepository)
final subjectWeightRepositoryProvider =
    AutoDisposeProvider<SubjectWeightRepository>.internal(
  subjectWeightRepository,
  name: r'subjectWeightRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$subjectWeightRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef SubjectWeightRepositoryRef
    = AutoDisposeProviderRef<SubjectWeightRepository>;
String _$subjectWeightsControllerHash() =>
    r'2ecd0c27c690ddf0af79c19e02ba32200d14531d';

/// See also [SubjectWeightsController].
@ProviderFor(SubjectWeightsController)
final subjectWeightsControllerProvider = AutoDisposeAsyncNotifierProvider<
    SubjectWeightsController, List<SubjectWeight>>.internal(
  SubjectWeightsController.new,
  name: r'subjectWeightsControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$subjectWeightsControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$SubjectWeightsController
    = AutoDisposeAsyncNotifier<List<SubjectWeight>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
