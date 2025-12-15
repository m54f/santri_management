import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/firestore_helper.dart';
import '../models/grade_model.dart';
import '../models/subject_weight_model.dart';

class GradesRepository {
  final FirestoreHelper _firestoreHelper = FirestoreHelper.instance;

  Future<int> insertGrade(Grade grade) async {
    // Calculate final score and predicate before inserting
    final calculatedGrade = await _calculateGrade(grade);
    
    int newId = grade.id ?? DateTime.now().millisecondsSinceEpoch;
    final newGrade = Grade(
      id: newId,
      studentId: calculatedGrade.studentId,
      subjectId: calculatedGrade.subjectId,
      teacherId: calculatedGrade.teacherId,
      assignment: calculatedGrade.assignment,
      midTerm: calculatedGrade.midTerm,
      finalExam: calculatedGrade.finalExam,
      semester: calculatedGrade.semester,
      finalScore: calculatedGrade.finalScore,
      predicate: calculatedGrade.predicate,
      subjectName: calculatedGrade.subjectName,
    );

    await _firestoreHelper.grades.doc(newId.toString()).set(newGrade.toMap());
    return newId;
  }

  Future<int> updateGrade(Grade grade) async {
    // Calculate final score and predicate before updating
    final calculatedGrade = await _calculateGrade(grade);
    
    if (grade.id == null) return 0;
    await _firestoreHelper.grades.doc(grade.id.toString()).update(calculatedGrade.toMap());
    return 1;
  }

  // Helper to calculate final score and predicate
  Future<Grade> _calculateGrade(Grade grade) async {
    // Get subject weights
    final weightSnapshot = await _firestoreHelper.subjectWeights
        .where('subject_id', isEqualTo: grade.subjectId)
        .get();

    SubjectWeight weight;
    if (weightSnapshot.docs.isNotEmpty) {
      final data = weightSnapshot.docs.first.data() as Map<String, dynamic>;
      weight = SubjectWeight.fromMap(data);
    } else {
      // Default weights if not configured
      weight = SubjectWeight(subjectId: grade.subjectId);
    }

    // Calculate final score
    final double finalScore = 
        (grade.assignment * weight.assignmentWeight / 100) +
        (grade.midTerm * weight.midtermWeight / 100) +
        (grade.finalExam * weight.finalWeight / 100);

    // Determine predicate
    String predicate;
    if (finalScore >= 85) {
      predicate = 'A';
    } else if (finalScore >= 75) {
      predicate = 'B';
    } else if (finalScore >= 60) {
      predicate = 'C';
    } else if (finalScore >= 50) {
      predicate = 'D';
    } else {
      predicate = 'E';
    }

    // Return new grade object with calculated values
    return Grade(
      id: grade.id,
      studentId: grade.studentId,
      subjectId: grade.subjectId,
      teacherId: grade.teacherId,
      assignment: grade.assignment,
      midTerm: grade.midTerm,
      finalExam: grade.finalExam,
      semester: grade.semester,
      finalScore: double.parse(finalScore.toStringAsFixed(2)), // Round to 2 decimals
      predicate: predicate,
      subjectName: grade.subjectName,
    );
  }

  Future<List<Grade>> getGradesByStudent(int studentId) async {
    final gradesSnapshot = await _firestoreHelper.grades
        .where('student_id', isEqualTo: studentId)
        .get();

    List<Grade> grades = [];
    for (var doc in gradesSnapshot.docs) {
      final data = doc.data() as Map<String, dynamic>;
      final subjectId = data['subject_id'];

      // Fetch subject name
      final subjectSnapshot = await _firestoreHelper.subjects.doc(subjectId.toString()).get();
      if (subjectSnapshot.exists) {
        final subjectData = subjectSnapshot.data() as Map<String, dynamic>;
        data['subject_name'] = subjectData['name'];
      }
      grades.add(Grade.fromMap(data));
    }
    
    // Sort manually since Firestore query sorting is limited without composite indexes
    grades.sort((a, b) {
      int semesterComp = b.semester.compareTo(a.semester);
      if (semesterComp != 0) return semesterComp;
      return (a.subjectName ?? '').compareTo(b.subjectName ?? '');
    });

    return grades;
  }
  
  Future<List<Grade>> getGradesByTeacher(int teacherId) async {
    final gradesSnapshot = await _firestoreHelper.grades
        .where('teacher_id', isEqualTo: teacherId)
        .get();

    List<Grade> grades = [];
    for (var doc in gradesSnapshot.docs) {
      final data = doc.data() as Map<String, dynamic>;
      final subjectId = data['subject_id'];

      // Fetch subject name
      final subjectSnapshot = await _firestoreHelper.subjects.doc(subjectId.toString()).get();
      if (subjectSnapshot.exists) {
        final subjectData = subjectSnapshot.data() as Map<String, dynamic>;
        data['subject_name'] = subjectData['name'];
      }
      grades.add(Grade.fromMap(data));
    }


    // Sort manually
    grades.sort((a, b) {
      int semesterComp = b.semester.compareTo(a.semester);
      if (semesterComp != 0) return semesterComp;
      return (a.subjectName ?? '').compareTo(b.subjectName ?? '');
    });

    return grades;
  }

  Future<int> deleteGrade(int id) async {
    await _firestoreHelper.grades.doc(id.toString()).delete();
    return 1;
  }

  Future<List<Grade>> getGradesByStudentAndSubject(int studentId, int subjectId) async {
    final querySnapshot = await _firestoreHelper.grades
        .where('student_id', isEqualTo: studentId)
        .where('subject_id', isEqualTo: subjectId)
        .get();

    final grades = <Grade>[];
    for (var doc in querySnapshot.docs) {
      final data = doc.data() as Map<String, dynamic>;
      final grade = Grade.fromMap(data);
      
      // Fetch subject name
      final subjectSnapshot = await _firestoreHelper.subjects.doc(subjectId.toString()).get();
      if (subjectSnapshot.exists) {
        final subjectData = subjectSnapshot.data() as Map<String, dynamic>;
        grades.add(Grade(
          id: grade.id,
          studentId: grade.studentId,
          subjectId: grade.subjectId,
          teacherId: grade.teacherId,
          assignment: grade.assignment,
          midTerm: grade.midTerm,
          finalExam: grade.finalExam,
          finalScore: grade.finalScore,
          predicate: grade.predicate,
          semester: grade.semester,
          subjectName: subjectData['name'],
        ));
      } else {
        grades.add(grade);
      }
    }

    // Sort by semester descending
    grades.sort((a, b) => b.semester.compareTo(a.semester));
    return grades;
  }
}
