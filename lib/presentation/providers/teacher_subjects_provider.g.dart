// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'teacher_subjects_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$teacherSubjectsRepositoryHash() =>
    r'1edf4bef9bec7333c54e42f6e89d65447e8fc0e6';

/// See also [teacherSubjectsRepository].
@ProviderFor(teacherSubjectsRepository)
final teacherSubjectsRepositoryProvider =
    AutoDisposeProvider<TeacherSubjectsRepository>.internal(
  teacherSubjectsRepository,
  name: r'teacherSubjectsRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$teacherSubjectsRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef TeacherSubjectsRepositoryRef
    = AutoDisposeProviderRef<TeacherSubjectsRepository>;
String _$teacherSubjectsControllerHash() =>
    r'd4e5e3f91b208dfcea530ce9c664d78da794bfac';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

abstract class _$TeacherSubjectsController
    extends BuildlessAutoDisposeAsyncNotifier<List<TeacherSubject>> {
  late final int teacherId;

  FutureOr<List<TeacherSubject>> build(
    int teacherId,
  );
}

/// See also [TeacherSubjectsController].
@ProviderFor(TeacherSubjectsController)
const teacherSubjectsControllerProvider = TeacherSubjectsControllerFamily();

/// See also [TeacherSubjectsController].
class TeacherSubjectsControllerFamily
    extends Family<AsyncValue<List<TeacherSubject>>> {
  /// See also [TeacherSubjectsController].
  const TeacherSubjectsControllerFamily();

  /// See also [TeacherSubjectsController].
  TeacherSubjectsControllerProvider call(
    int teacherId,
  ) {
    return TeacherSubjectsControllerProvider(
      teacherId,
    );
  }

  @override
  TeacherSubjectsControllerProvider getProviderOverride(
    covariant TeacherSubjectsControllerProvider provider,
  ) {
    return call(
      provider.teacherId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'teacherSubjectsControllerProvider';
}

/// See also [TeacherSubjectsController].
class TeacherSubjectsControllerProvider
    extends AutoDisposeAsyncNotifierProviderImpl<TeacherSubjectsController,
        List<TeacherSubject>> {
  /// See also [TeacherSubjectsController].
  TeacherSubjectsControllerProvider(
    int teacherId,
  ) : this._internal(
          () => TeacherSubjectsController()..teacherId = teacherId,
          from: teacherSubjectsControllerProvider,
          name: r'teacherSubjectsControllerProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$teacherSubjectsControllerHash,
          dependencies: TeacherSubjectsControllerFamily._dependencies,
          allTransitiveDependencies:
              TeacherSubjectsControllerFamily._allTransitiveDependencies,
          teacherId: teacherId,
        );

  TeacherSubjectsControllerProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.teacherId,
  }) : super.internal();

  final int teacherId;

  @override
  FutureOr<List<TeacherSubject>> runNotifierBuild(
    covariant TeacherSubjectsController notifier,
  ) {
    return notifier.build(
      teacherId,
    );
  }

  @override
  Override overrideWith(TeacherSubjectsController Function() create) {
    return ProviderOverride(
      origin: this,
      override: TeacherSubjectsControllerProvider._internal(
        () => create()..teacherId = teacherId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        teacherId: teacherId,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<TeacherSubjectsController,
      List<TeacherSubject>> createElement() {
    return _TeacherSubjectsControllerProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is TeacherSubjectsControllerProvider &&
        other.teacherId == teacherId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, teacherId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin TeacherSubjectsControllerRef
    on AutoDisposeAsyncNotifierProviderRef<List<TeacherSubject>> {
  /// The parameter `teacherId` of this provider.
  int get teacherId;
}

class _TeacherSubjectsControllerProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<TeacherSubjectsController,
        List<TeacherSubject>> with TeacherSubjectsControllerRef {
  _TeacherSubjectsControllerProviderElement(super.provider);

  @override
  int get teacherId => (origin as TeacherSubjectsControllerProvider).teacherId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
