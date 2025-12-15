import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/firestore_helper.dart';
import '../models/announcement_model.dart';

class AnnouncementRepository {
  final FirestoreHelper _firestoreHelper = FirestoreHelper.instance;

  Future<int> createAnnouncement(Announcement announcement) async {
    int newId = announcement.id ?? DateTime.now().millisecondsSinceEpoch;
    final newAnnouncement = Announcement(
      id: newId,
      title: announcement.title,
      content: announcement.content,
      createdAt: announcement.createdAt,
      adminId: announcement.adminId,
    );
    await _firestoreHelper.announcements.doc(newId.toString()).set(newAnnouncement.toMap());
    return newId;
  }

  Future<List<Announcement>> getAnnouncements() async {
    final querySnapshot = await _firestoreHelper.announcements
        .orderBy('created_at', descending: true)
        .get();
    return querySnapshot.docs.map((doc) {
      final data = doc.data() as Map<String, dynamic>;
      return Announcement.fromMap(data);
    }).toList();
  }
  
  Future<int> deleteAnnouncement(int id) async {
    await _firestoreHelper.announcements.doc(id.toString()).delete();
    return 1;
  }
}
