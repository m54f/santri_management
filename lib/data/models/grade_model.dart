class Grade {
  final int? id;
  final int studentId;
  final int subjectId;
  final int teacherId;
  final double assignment;
  final double midTerm;
  final double finalExam;
  final double? finalScore;
  final String? predicate;
  final String semester;
  final String? subjectName; // Add this field for displaying subject name

  Grade({
    this.id,
    required this.studentId,
    required this.subjectId,
    required this.teacherId,
    this.assignment = 0,
    this.midTerm = 0,
    this.finalExam = 0,
    this.finalScore,
    this.predicate,
    required this.semester,
    this.subjectName,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'student_id': studentId,
      'subject_id': subjectId,
      'teacher_id': teacherId,
      'assignment': assignment,
      'mid_term': midTerm,
      'final_exam': finalExam,
      'semester': semester,
      'final_score': finalScore,
      'predicate': predicate,
    };
  }

  factory Grade.fromMap(Map<String, dynamic> map) {
    return Grade(
      id: map['id'],
      studentId: map['student_id'],
      subjectId: map['subject_id'],
      teacherId: map['teacher_id'],
      assignment: map['assignment'],
      midTerm: map['mid_term'],
      finalExam: map['final_exam'],
      finalScore: map['final_score'],
      predicate: map['predicate'],
      semester: map['semester'],
      subjectName: map['subject_name'], // Map subject_name from JOIN query
    );
  }
}
