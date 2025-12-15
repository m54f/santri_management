class User {
  final int? id;
  final String username;
  final String passwordHash;
  final String name;
  final int role; // 0=admin, 1=teacher, 2=student

  User({
    this.id,
    required this.username,
    required this.passwordHash,
    required this.name,
    required this.role,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'username': username,
      'password_hash': passwordHash,
      'name': name,
      'role': role,
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'],
      username: map['username'],
      passwordHash: map['password_hash'],
      name: map['name'],
      role: map['role'],
    );
  }
}
