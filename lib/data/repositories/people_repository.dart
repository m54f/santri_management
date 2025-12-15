import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/firestore_helper.dart';
import '../models/people_model.dart';
import '../models/user_model.dart';

class PeopleRepository {
  final FirestoreHelper _firestoreHelper = FirestoreHelper.instance;

  // Teachers
  Future<void> createTeacher(User user, String nip) async {
    final batch = FirebaseFirestore.instance.batch();
    
    // Create User
    int newUserId = user.id ?? DateTime.now().millisecondsSinceEpoch;
    final newUser = User(
      id: newUserId,
      username: user.username,
      passwordHash: user.passwordHash,
      name: user.name,
      role: user.role,
    );
    final userRef = _firestoreHelper.users.doc(newUserId.toString());
    batch.set(userRef, newUser.toMap());

    // Create Teacher
    int newTeacherId = DateTime.now().millisecondsSinceEpoch + 1; // Ensure different ID
    final teacherRef = _firestoreHelper.teachers.doc(newTeacherId.toString());
    batch.set(teacherRef, {
      'id': newTeacherId,
      'nip': nip, 
      'user_id': newUserId,
      'name': user.name // Denormalize name for easier access if needed, though we fetch from user
    });

    await batch.commit();
  }

  Future<List<Teacher>> getTeachers() async {
    final teachersSnapshot = await _firestoreHelper.teachers.get();
    List<Teacher> teachers = [];

    for (var doc in teachersSnapshot.docs) {
      final teacherData = doc.data() as Map<String, dynamic>;
      final userId = teacherData['user_id'];
      
      // Fetch user to get name
      final userSnapshot = await _firestoreHelper.users.doc(userId.toString()).get();
      if (userSnapshot.exists) {
        final userData = userSnapshot.data() as Map<String, dynamic>;
        teacherData['name'] = userData['name']; // Inject name from user
        teachers.add(Teacher.fromMap(teacherData));
      }
    }
    return teachers;
  }

  Future<void> updateTeacher(int teacherId, String name, String nip) async {
    final teacherDoc = await _firestoreHelper.teachers.doc(teacherId.toString()).get();
    if (!teacherDoc.exists) return;
    
    final teacherData = teacherDoc.data() as Map<String, dynamic>;
    final userId = teacherData['user_id'];

    final batch = FirebaseFirestore.instance.batch();
    
    // Update user name
    batch.update(_firestoreHelper.users.doc(userId.toString()), {'name': name});
    
    // Update teacher nip
    batch.update(_firestoreHelper.teachers.doc(teacherId.toString()), {'nip': nip});
    
    await batch.commit();
  }

  // Students
  Future<void> createStudent(User user, String nis, int classId) async {
    final batch = FirebaseFirestore.instance.batch();
    
    // Create User
    int newUserId = user.id ?? DateTime.now().millisecondsSinceEpoch;
    final newUser = User(
      id: newUserId,
      username: user.username,
      passwordHash: user.passwordHash,
      name: user.name,
      role: user.role,
    );
    final userRef = _firestoreHelper.users.doc(newUserId.toString());
    batch.set(userRef, newUser.toMap());

    // Create Student
    int newStudentId = DateTime.now().millisecondsSinceEpoch + 1;
    final studentRef = _firestoreHelper.students.doc(newStudentId.toString());
    batch.set(studentRef, {
      'id': newStudentId,
      'nis': nis, 
      'user_id': newUserId, 
      'class_id': classId,
      'name': user.name
    });

    await batch.commit();
  }

  Future<List<Student>> getStudents() async {
    final studentsSnapshot = await _firestoreHelper.students.get();
    List<Student> students = [];

    for (var doc in studentsSnapshot.docs) {
      final studentData = doc.data() as Map<String, dynamic>;
      final userId = studentData['user_id'];
      final classId = studentData['class_id'];

      // Fetch user for name
      final userSnapshot = await _firestoreHelper.users.doc(userId.toString()).get();
      if (userSnapshot.exists) {
        final userData = userSnapshot.data() as Map<String, dynamic>;
        studentData['name'] = userData['name'];
      }

      // Fetch class for class_name
      if (classId != null) {
        final classSnapshot = await _firestoreHelper.classes.doc(classId.toString()).get();
        if (classSnapshot.exists) {
          final classData = classSnapshot.data() as Map<String, dynamic>;
          studentData['class_name'] = classData['name'];
        }
      }
      
      students.add(Student.fromMap(studentData));
    }
    return students;
  }

  Future<List<Student>> getStudentsByClass(int classId) async {
    final studentsSnapshot = await _firestoreHelper.students.where('class_id', isEqualTo: classId).get();
    List<Student> students = [];

    for (var doc in studentsSnapshot.docs) {
      final studentData = doc.data() as Map<String, dynamic>;
      final userId = studentData['user_id'];

      // Fetch user for name
      final userSnapshot = await _firestoreHelper.users.doc(userId.toString()).get();
      if (userSnapshot.exists) {
        final userData = userSnapshot.data() as Map<String, dynamic>;
        studentData['name'] = userData['name'];
      }
      
      // Fetch class name (we know the ID, but need the name)
      final classSnapshot = await _firestoreHelper.classes.doc(classId.toString()).get();
      if (classSnapshot.exists) {
        final classData = classSnapshot.data() as Map<String, dynamic>;
        studentData['class_name'] = classData['name'];
      }

      students.add(Student.fromMap(studentData));
    }
    return students;
  }

  Future<Student?> getStudentByUserId(int userId) async {
    final studentsSnapshot = await _firestoreHelper.students.where('user_id', isEqualTo: userId).get();
    
    if (studentsSnapshot.docs.isNotEmpty) {
      final studentData = studentsSnapshot.docs.first.data() as Map<String, dynamic>;
      final classId = studentData['class_id'];

      // Fetch user for name
      final userSnapshot = await _firestoreHelper.users.doc(userId.toString()).get();
      if (userSnapshot.exists) {
        final userData = userSnapshot.data() as Map<String, dynamic>;
        studentData['name'] = userData['name'];
      }

      // Fetch class
      if (classId != null) {
        final classSnapshot = await _firestoreHelper.classes.doc(classId.toString()).get();
        if (classSnapshot.exists) {
          final classData = classSnapshot.data() as Map<String, dynamic>;
          studentData['class_name'] = classData['name'];
        }
      }

      return Student.fromMap(studentData);
    }
    return null;
  }

  Future<void> updateStudent(int studentId, String name, String nis, int? classId) async {
    final studentDoc = await _firestoreHelper.students.doc(studentId.toString()).get();
    if (!studentDoc.exists) return;
    
    final studentData = studentDoc.data() as Map<String, dynamic>;
    final userId = studentData['user_id'];

    final batch = FirebaseFirestore.instance.batch();
    
    // Update user name
    batch.update(_firestoreHelper.users.doc(userId.toString()), {'name': name});
    
    // Update student details
    batch.update(_firestoreHelper.students.doc(studentId.toString()), {
      'nis': nis, 
      'class_id': classId
    });
    
    await batch.commit();
  }
}
