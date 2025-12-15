class Major {
  final int? id;
  final String name;

  Major({this.id, required this.name});

  Map<String, dynamic> toMap() => {'id': id, 'name': name};
  factory Major.fromMap(Map<String, dynamic> map) => Major(id: map['id'], name: map['name']);
}

class ClassModel {
  final int? id;
  final String name;
  final int majorId;

  ClassModel({this.id, required this.name, required this.majorId});

  Map<String, dynamic> toMap() => {'id': id, 'name': name, 'major_id': majorId};
  factory ClassModel.fromMap(Map<String, dynamic> map) => ClassModel(id: map['id'], name: map['name'], majorId: map['major_id']);
}

class Subject {
  final int? id;
  final String name;

  Subject({this.id, required this.name});

  Map<String, dynamic> toMap() => {'id': id, 'name': name};
  factory Subject.fromMap(Map<String, dynamic> map) => Subject(id: map['id'], name: map['name']);
}
