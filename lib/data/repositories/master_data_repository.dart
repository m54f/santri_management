import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/firestore_helper.dart';
import '../models/master_data_models.dart';

class MasterDataRepository {
  final FirestoreHelper _firestoreHelper = FirestoreHelper.instance;

  // Majors
  Future<int> createMajor(Major major) async {
    int newId = major.id ?? DateTime.now().millisecondsSinceEpoch;
    final newMajor = Major(id: newId, name: major.name);
    await _firestoreHelper.majors.doc(newId.toString()).set(newMajor.toMap());
    return newId;
  }

  Future<List<Major>> getMajors() async {
    final querySnapshot = await _firestoreHelper.majors.get();
    return querySnapshot.docs.map((doc) {
      final data = doc.data() as Map<String, dynamic>;
      return Major.fromMap(data);
    }).toList();
  }
  
  Future<int> deleteMajor(int id) async {
    await _firestoreHelper.majors.doc(id.toString()).delete();
    return 1;
  }

  Future<int> updateMajor(Major major) async {
    if (major.id == null) return 0;
    await _firestoreHelper.majors.doc(major.id.toString()).update(major.toMap());
    return 1;
  }

  // Classes
  Future<int> createClass(ClassModel classModel) async {
    int newId = classModel.id ?? DateTime.now().millisecondsSinceEpoch;
    final newClass = ClassModel(
      id: newId, 
      name: classModel.name, 
      majorId: classModel.majorId
    );
    await _firestoreHelper.classes.doc(newId.toString()).set(newClass.toMap());
    return newId;
  }

  Future<List<ClassModel>> getClasses() async {
    final querySnapshot = await _firestoreHelper.classes.get();
    return querySnapshot.docs.map((doc) {
      final data = doc.data() as Map<String, dynamic>;
      return ClassModel.fromMap(data);
    }).toList();
  }
  
  Future<int> deleteClass(int id) async {
    await _firestoreHelper.classes.doc(id.toString()).delete();
    return 1;
  }

  Future<int> updateClass(ClassModel classModel) async {
    if (classModel.id == null) return 0;
    await _firestoreHelper.classes.doc(classModel.id.toString()).update(classModel.toMap());
    return 1;
  }

  // Subjects
  Future<int> createSubject(Subject subject) async {
    int newId = subject.id ?? DateTime.now().millisecondsSinceEpoch;
    final newSubject = Subject(id: newId, name: subject.name);
    await _firestoreHelper.subjects.doc(newId.toString()).set(newSubject.toMap());
    return newId;
  }

  Future<List<Subject>> getSubjects() async {
    final querySnapshot = await _firestoreHelper.subjects.get();
    return querySnapshot.docs.map((doc) {
      final data = doc.data() as Map<String, dynamic>;
      return Subject.fromMap(data);
    }).toList();
  }
  
  Future<int> deleteSubject(int id) async {
    await _firestoreHelper.subjects.doc(id.toString()).delete();
    return 1;
  }

  Future<int> updateSubject(Subject subject) async {
    if (subject.id == null) return 0;
    await _firestoreHelper.subjects.doc(subject.id.toString()).update(subject.toMap());
    return 1;
  }
}
