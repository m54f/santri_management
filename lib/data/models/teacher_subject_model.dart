class TeacherSubject {
  final int? id;
  final int teacherId;
  final int subjectId;
  final String? subjectName;

  TeacherSubject({this.id, required this.teacherId, required this.subjectId, this.subjectName});

  Map<String, dynamic> toMap() => {
    'id': id,
    'teacher_id': teacherId,
    'subject_id': subjectId,
  };

  factory TeacherSubject.fromMap(Map<String, dynamic> map) {
    return TeacherSubject(
      id: map['id'],
      teacherId: map['teacher_id'],
      subjectId: map['subject_id'],
      subjectName: map['subject_name'],
    );
  }
}
