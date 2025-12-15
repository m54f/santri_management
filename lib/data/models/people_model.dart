class Teacher {
  final int? id;
  final String nip;
  final int userId;
  final String? name; // Joined from users table

  Teacher({this.id, required this.nip, required this.userId, this.name});

  Map<String, dynamic> toMap() => {'id': id, 'nip': nip, 'user_id': userId};
  
  factory Teacher.fromMap(Map<String, dynamic> map) {
    return Teacher(
      id: map['id'],
      nip: map['nip'],
      userId: map['user_id'],
      name: map['name'], // Optional, from join
    );
  }
}

class Student {
  final int? id;
  final String nis;
  final int userId;
  final int classId;
  final String? name; // Joined from users table
  final String? className; // Joined from classes table

  Student({
    this.id,
    required this.nis,
    required this.userId,
    required this.classId,
    this.name,
    this.className,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'nis': nis,
    'user_id': userId,
    'class_id': classId,
  };

  factory Student.fromMap(Map<String, dynamic> map) {
    return Student(
      id: map['id'],
      nis: map['nis'],
      userId: map['user_id'],
      classId: map['class_id'],
      name: map['name'],
      className: map['class_name'],
    );
  }
}
