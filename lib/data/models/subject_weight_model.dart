class SubjectWeight {
  final int? id;
  final int subjectId;
  final double assignmentWeight;
  final double midtermWeight;
  final double finalWeight;
  final String? subjectName; // For display purposes (from JOIN)

  SubjectWeight({
    this.id,
    required this.subjectId,
    this.assignmentWeight = 30.0,
    this.midtermWeight = 30.0,
    this.finalWeight = 40.0,
    this.subjectName,
  });

  // Validation: weights must sum to 100
  bool get isValid => (assignmentWeight + midtermWeight + finalWeight) == 100.0;

  double get totalWeight => assignmentWeight + midtermWeight + finalWeight;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'subject_id': subjectId,
      'assignment_weight': assignmentWeight,
      'midterm_weight': midtermWeight,
      'final_weight': finalWeight,
    };
  }

  factory SubjectWeight.fromMap(Map<String, dynamic> map) {
    return SubjectWeight(
      id: map['id'],
      subjectId: map['subject_id'],
      assignmentWeight: map['assignment_weight'] ?? 30.0,
      midtermWeight: map['midterm_weight'] ?? 30.0,
      finalWeight: map['final_weight'] ?? 40.0,
      subjectName: map['subject_name'], // From JOIN query
    );
  }

  SubjectWeight copyWith({
    int? id,
    int? subjectId,
    double? assignmentWeight,
    double? midtermWeight,
    double? finalWeight,
    String? subjectName,
  }) {
    return SubjectWeight(
      id: id ?? this.id,
      subjectId: subjectId ?? this.subjectId,
      assignmentWeight: assignmentWeight ?? this.assignmentWeight,
      midtermWeight: midtermWeight ?? this.midtermWeight,
      finalWeight: finalWeight ?? this.finalWeight,
      subjectName: subjectName ?? this.subjectName,
    );
  }
}
