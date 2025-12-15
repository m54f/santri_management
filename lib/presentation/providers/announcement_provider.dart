import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/announcement_model.dart';
import '../../data/repositories/announcement_repository.dart';

part 'announcement_provider.g.dart';

@riverpod
AnnouncementRepository announcementRepository(AnnouncementRepositoryRef ref) {
  return AnnouncementRepository();
}

@riverpod
class AnnouncementController extends _$AnnouncementController {
  @override
  FutureOr<List<Announcement>> build() async {
    return ref.read(announcementRepositoryProvider).getAnnouncements();
  }

  Future<void> addAnnouncement(String title, String content, int adminId) async {
    try {
      final announcement = Announcement(
        title: title,
        content: content,
        createdAt: DateTime.now().toIso8601String(),
        adminId: adminId,
      );
      await ref.read(announcementRepositoryProvider).createAnnouncement(announcement);
      // Reload the list
      state = AsyncValue.data(
        await ref.read(announcementRepositoryProvider).getAnnouncements(),
      );
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
  
  Future<void> deleteAnnouncement(int id) async {
    try {
      await ref.read(announcementRepositoryProvider).deleteAnnouncement(id);
      // Reload the list
      state = AsyncValue.data(
        await ref.read(announcementRepositoryProvider).getAnnouncements(),
      );
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
