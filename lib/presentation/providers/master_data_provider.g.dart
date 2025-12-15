// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'master_data_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$masterDataRepositoryHash() =>
    r'19c2811eb910006fe22bb2ce5c05e466033a4ba6';

/// See also [masterDataRepository].
@ProviderFor(masterDataRepository)
final masterDataRepositoryProvider =
    AutoDisposeProvider<MasterDataRepository>.internal(
  masterDataRepository,
  name: r'masterDataRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$masterDataRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef MasterDataRepositoryRef = AutoDisposeProviderRef<MasterDataRepository>;
String _$majorsControllerHash() => r'61fcf2896faac8d65f5865a2912bd46449b72c8d';

/// See also [MajorsController].
@ProviderFor(MajorsController)
final majorsControllerProvider =
    AutoDisposeAsyncNotifierProvider<MajorsController, List<Major>>.internal(
  MajorsController.new,
  name: r'majorsControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$majorsControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$MajorsController = AutoDisposeAsyncNotifier<List<Major>>;
String _$classesControllerHash() => r'3c807cd1fc05754062b34be1659b286755e60c8b';

/// See also [ClassesController].
@ProviderFor(ClassesController)
final classesControllerProvider = AutoDisposeAsyncNotifierProvider<
    ClassesController, List<ClassModel>>.internal(
  ClassesController.new,
  name: r'classesControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$classesControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$ClassesController = AutoDisposeAsyncNotifier<List<ClassModel>>;
String _$subjectsControllerHash() =>
    r'7cb48bc40bd15f2511b862a3bfb5e32fc36a6338';

/// See also [SubjectsController].
@ProviderFor(SubjectsController)
final subjectsControllerProvider = AutoDisposeAsyncNotifierProvider<
    SubjectsController, List<Subject>>.internal(
  SubjectsController.new,
  name: r'subjectsControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$subjectsControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$SubjectsController = AutoDisposeAsyncNotifier<List<Subject>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
