import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/firestore_helper.dart';
import '../models/teacher_subject_model.dart';

class TeacherSubjectsRepository {
  final FirestoreHelper _firestoreHelper = FirestoreHelper.instance;

  Future<void> assignSubject(int teacherId, int subjectId) async {
    int newId = DateTime.now().millisecondsSinceEpoch;
    await _firestoreHelper.teacherSubjects.doc(newId.toString()).set({
      'id': newId,
      'teacher_id': teacherId, 
      'subject_id': subjectId
    });
  }

  Future<List<TeacherSubject>> getSubjectsByTeacher(int teacherId) async {
    final querySnapshot = await _firestoreHelper.teacherSubjects
        .where('teacher_id', isEqualTo: teacherId)
        .get();

    List<TeacherSubject> subjects = [];
    for (var doc in querySnapshot.docs) {
      final data = doc.data() as Map<String, dynamic>;
      final subjectId = data['subject_id'];

      // Fetch subject name
      final subjectSnapshot = await _firestoreHelper.subjects.doc(subjectId.toString()).get();
      if (subjectSnapshot.exists) {
        final subjectData = subjectSnapshot.data() as Map<String, dynamic>;
        data['subject_name'] = subjectData['name'];
        subjects.add(TeacherSubject.fromMap(data));
      }
    }
    return subjects;
  }
  
  Future<void> removeSubject(int id) async {
    await _firestoreHelper.teacherSubjects.doc(id.toString()).delete();
  }
}
