import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreHelper {
  static final FirestoreHelper instance = FirestoreHelper._init();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  FirestoreHelper._init();

  // Collections
  CollectionReference get users => _firestore.collection('users');
  CollectionReference get majors => _firestore.collection('majors');
  CollectionReference get classes => _firestore.collection('classes');
  CollectionReference get subjects => _firestore.collection('subjects');
  CollectionReference get teachers => _firestore.collection('teachers');
  CollectionReference get students => _firestore.collection('students');
  CollectionReference get teacherSubjects => _firestore.collection('teacher_subjects');
  CollectionReference get schedules => _firestore.collection('schedules');
  CollectionReference get grades => _firestore.collection('grades');
  CollectionReference get subjectWeights => _firestore.collection('subject_weights');
  CollectionReference get announcements => _firestore.collection('announcements');

  // Generic Methods
  Future<String> add(CollectionReference collection, Map<String, dynamic> data) async {
    final docRef = await collection.add(data);
    return docRef.id;
  }

  Future<void> set(CollectionReference collection, String id, Map<String, dynamic> data) async {
    await collection.doc(id).set(data);
  }

  Future<void> update(CollectionReference collection, String id, Map<String, dynamic> data) async {
    await collection.doc(id).update(data);
  }

  Future<void> delete(CollectionReference collection, String id) async {
    await collection.doc(id).delete();
  }

  Future<DocumentSnapshot> get(CollectionReference collection, String id) async {
    return await collection.doc(id).get();
  }

  Future<QuerySnapshot> getAll(CollectionReference collection) async {
    return await collection.get();
  }
}
