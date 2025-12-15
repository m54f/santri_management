class Announcement {
  final int? id;
  final String title;
  final String content;
  final String createdAt;
  final int adminId;

  Announcement({
    this.id,
    required this.title,
    required this.content,
    required this.createdAt,
    required this.adminId,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'content': content,
    'created_at': createdAt,
    'admin_id': adminId,
  };

  factory Announcement.fromMap(Map<String, dynamic> map) {
    return Announcement(
      id: map['id'],
      title: map['title'],
      content: map['content'],
      createdAt: map['created_at'],
      adminId: map['admin_id'],
    );
  }
}
