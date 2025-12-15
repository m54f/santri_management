// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'people_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$peopleRepositoryHash() => r'd6f35969e742b7f27691ecad3cfa110c1f94fbce';

/// See also [peopleRepository].
@ProviderFor(peopleRepository)
final peopleRepositoryProvider = AutoDisposeProvider<PeopleRepository>.internal(
  peopleRepository,
  name: r'peopleRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$peopleRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef PeopleRepositoryRef = AutoDisposeProviderRef<PeopleRepository>;
String _$studentsByClassHash() => r'be814686283d1b4f4aff3e48694da5c05efc77f4';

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

/// See also [studentsByClass].
@ProviderFor(studentsByClass)
const studentsByClassProvider = StudentsByClassFamily();

/// See also [studentsByClass].
class StudentsByClassFamily extends Family<AsyncValue<List<Student>>> {
  /// See also [studentsByClass].
  const StudentsByClassFamily();

  /// See also [studentsByClass].
  StudentsByClassProvider call(
    int classId,
  ) {
    return StudentsByClassProvider(
      classId,
    );
  }

  @override
  StudentsByClassProvider getProviderOverride(
    covariant StudentsByClassProvider provider,
  ) {
    return call(
      provider.classId,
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
  String? get name => r'studentsByClassProvider';
}

/// See also [studentsByClass].
class StudentsByClassProvider extends AutoDisposeFutureProvider<List<Student>> {
  /// See also [studentsByClass].
  StudentsByClassProvider(
    int classId,
  ) : this._internal(
          (ref) => studentsByClass(
            ref as StudentsByClassRef,
            classId,
          ),
          from: studentsByClassProvider,
          name: r'studentsByClassProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$studentsByClassHash,
          dependencies: StudentsByClassFamily._dependencies,
          allTransitiveDependencies:
              StudentsByClassFamily._allTransitiveDependencies,
          classId: classId,
        );

  StudentsByClassProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.classId,
  }) : super.internal();

  final int classId;

  @override
  Override overrideWith(
    FutureOr<List<Student>> Function(StudentsByClassRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: StudentsByClassProvider._internal(
        (ref) => create(ref as StudentsByClassRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        classId: classId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<Student>> createElement() {
    return _StudentsByClassProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is StudentsByClassProvider && other.classId == classId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, classId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin StudentsByClassRef on AutoDisposeFutureProviderRef<List<Student>> {
  /// The parameter `classId` of this provider.
  int get classId;
}

class _StudentsByClassProviderElement
    extends AutoDisposeFutureProviderElement<List<Student>>
    with StudentsByClassRef {
  _StudentsByClassProviderElement(super.provider);

  @override
  int get classId => (origin as StudentsByClassProvider).classId;
}

String _$teachersControllerHash() =>
    r'8a7074d21e88c65e374959fe47a60c57b6399e23';

/// See also [TeachersController].
@ProviderFor(TeachersController)
final teachersControllerProvider = AutoDisposeAsyncNotifierProvider<
    TeachersController, List<Teacher>>.internal(
  TeachersController.new,
  name: r'teachersControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$teachersControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$TeachersController = AutoDisposeAsyncNotifier<List<Teacher>>;
String _$studentsControllerHash() =>
    r'08ff664eb5c0ae0516ab7eb8e440b17fe0fa24b1';

/// See also [StudentsController].
@ProviderFor(StudentsController)
final studentsControllerProvider = AutoDisposeAsyncNotifierProvider<
    StudentsController, List<Student>>.internal(
  StudentsController.new,
  name: r'studentsControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$studentsControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$StudentsController = AutoDisposeAsyncNotifier<List<Student>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
