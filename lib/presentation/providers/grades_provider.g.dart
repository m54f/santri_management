// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grades_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$gradesRepositoryHash() => r'0d840dd6233842731965e042814ce75d5f78d27e';

/// See also [gradesRepository].
@ProviderFor(gradesRepository)
final gradesRepositoryProvider = AutoDisposeProvider<GradesRepository>.internal(
  gradesRepository,
  name: r'gradesRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$gradesRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GradesRepositoryRef = AutoDisposeProviderRef<GradesRepository>;
String _$studentGradesHash() => r'04325246dc26645b7d03d992dd2111a9a47781dd';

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

/// See also [studentGrades].
@ProviderFor(studentGrades)
const studentGradesProvider = StudentGradesFamily();

/// See also [studentGrades].
class StudentGradesFamily extends Family<AsyncValue<List<Grade>>> {
  /// See also [studentGrades].
  const StudentGradesFamily();

  /// See also [studentGrades].
  StudentGradesProvider call(
    int studentId,
  ) {
    return StudentGradesProvider(
      studentId,
    );
  }

  @override
  StudentGradesProvider getProviderOverride(
    covariant StudentGradesProvider provider,
  ) {
    return call(
      provider.studentId,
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
  String? get name => r'studentGradesProvider';
}

/// See also [studentGrades].
class StudentGradesProvider extends AutoDisposeFutureProvider<List<Grade>> {
  /// See also [studentGrades].
  StudentGradesProvider(
    int studentId,
  ) : this._internal(
          (ref) => studentGrades(
            ref as StudentGradesRef,
            studentId,
          ),
          from: studentGradesProvider,
          name: r'studentGradesProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$studentGradesHash,
          dependencies: StudentGradesFamily._dependencies,
          allTransitiveDependencies:
              StudentGradesFamily._allTransitiveDependencies,
          studentId: studentId,
        );

  StudentGradesProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.studentId,
  }) : super.internal();

  final int studentId;

  @override
  Override overrideWith(
    FutureOr<List<Grade>> Function(StudentGradesRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: StudentGradesProvider._internal(
        (ref) => create(ref as StudentGradesRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        studentId: studentId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<Grade>> createElement() {
    return _StudentGradesProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is StudentGradesProvider && other.studentId == studentId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, studentId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin StudentGradesRef on AutoDisposeFutureProviderRef<List<Grade>> {
  /// The parameter `studentId` of this provider.
  int get studentId;
}

class _StudentGradesProviderElement
    extends AutoDisposeFutureProviderElement<List<Grade>>
    with StudentGradesRef {
  _StudentGradesProviderElement(super.provider);

  @override
  int get studentId => (origin as StudentGradesProvider).studentId;
}

String _$studentSubjectGradesHash() =>
    r'f177de20a08b3d459eaedb21eff3767e1d4201f3';

/// See also [studentSubjectGrades].
@ProviderFor(studentSubjectGrades)
const studentSubjectGradesProvider = StudentSubjectGradesFamily();

/// See also [studentSubjectGrades].
class StudentSubjectGradesFamily extends Family<AsyncValue<List<Grade>>> {
  /// See also [studentSubjectGrades].
  const StudentSubjectGradesFamily();

  /// See also [studentSubjectGrades].
  StudentSubjectGradesProvider call(
    int studentId,
    int subjectId,
  ) {
    return StudentSubjectGradesProvider(
      studentId,
      subjectId,
    );
  }

  @override
  StudentSubjectGradesProvider getProviderOverride(
    covariant StudentSubjectGradesProvider provider,
  ) {
    return call(
      provider.studentId,
      provider.subjectId,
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
  String? get name => r'studentSubjectGradesProvider';
}

/// See also [studentSubjectGrades].
class StudentSubjectGradesProvider
    extends AutoDisposeFutureProvider<List<Grade>> {
  /// See also [studentSubjectGrades].
  StudentSubjectGradesProvider(
    int studentId,
    int subjectId,
  ) : this._internal(
          (ref) => studentSubjectGrades(
            ref as StudentSubjectGradesRef,
            studentId,
            subjectId,
          ),
          from: studentSubjectGradesProvider,
          name: r'studentSubjectGradesProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$studentSubjectGradesHash,
          dependencies: StudentSubjectGradesFamily._dependencies,
          allTransitiveDependencies:
              StudentSubjectGradesFamily._allTransitiveDependencies,
          studentId: studentId,
          subjectId: subjectId,
        );

  StudentSubjectGradesProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.studentId,
    required this.subjectId,
  }) : super.internal();

  final int studentId;
  final int subjectId;

  @override
  Override overrideWith(
    FutureOr<List<Grade>> Function(StudentSubjectGradesRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: StudentSubjectGradesProvider._internal(
        (ref) => create(ref as StudentSubjectGradesRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        studentId: studentId,
        subjectId: subjectId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<Grade>> createElement() {
    return _StudentSubjectGradesProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is StudentSubjectGradesProvider &&
        other.studentId == studentId &&
        other.subjectId == subjectId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, studentId.hashCode);
    hash = _SystemHash.combine(hash, subjectId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin StudentSubjectGradesRef on AutoDisposeFutureProviderRef<List<Grade>> {
  /// The parameter `studentId` of this provider.
  int get studentId;

  /// The parameter `subjectId` of this provider.
  int get subjectId;
}

class _StudentSubjectGradesProviderElement
    extends AutoDisposeFutureProviderElement<List<Grade>>
    with StudentSubjectGradesRef {
  _StudentSubjectGradesProviderElement(super.provider);

  @override
  int get studentId => (origin as StudentSubjectGradesProvider).studentId;
  @override
  int get subjectId => (origin as StudentSubjectGradesProvider).subjectId;
}

String _$gradesControllerHash() => r'fe0f712bfdeeaabd72ca45439f17f8e6ae2f7629';

/// See also [GradesController].
@ProviderFor(GradesController)
final gradesControllerProvider =
    AutoDisposeAsyncNotifierProvider<GradesController, void>.internal(
  GradesController.new,
  name: r'gradesControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$gradesControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$GradesController = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
