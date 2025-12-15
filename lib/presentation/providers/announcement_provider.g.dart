// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'announcement_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$announcementRepositoryHash() =>
    r'7202c606fa537b59608b3710a327064a8d3e7620';

/// See also [announcementRepository].
@ProviderFor(announcementRepository)
final announcementRepositoryProvider =
    AutoDisposeProvider<AnnouncementRepository>.internal(
  announcementRepository,
  name: r'announcementRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$announcementRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AnnouncementRepositoryRef
    = AutoDisposeProviderRef<AnnouncementRepository>;
String _$announcementControllerHash() =>
    r'ec6eaafcc6686a03438a83bd0b5455e31575daed';

/// See also [AnnouncementController].
@ProviderFor(AnnouncementController)
final announcementControllerProvider = AutoDisposeAsyncNotifierProvider<
    AnnouncementController, List<Announcement>>.internal(
  AnnouncementController.new,
  name: r'announcementControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$announcementControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AnnouncementController = AutoDisposeAsyncNotifier<List<Announcement>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
