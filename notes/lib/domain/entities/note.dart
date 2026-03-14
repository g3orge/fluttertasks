class Note {
  final String id;
  final String title;
  final String body;
  final DateTime updatedAt;
  final String? imagePath;

  Note({
    required this.id,
    required this.title,
    required this.body,
    DateTime? updatedAt,
    this.imagePath,
  }) : updatedAt = updatedAt ?? DateTime.now();

  Note copyWith({
    String? id,
    String? title,
    String? body,
    DateTime? updatedAt,
    String? imagePath,
  }) {
    return Note(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      updatedAt: updatedAt ?? this.updatedAt,
      imagePath: imagePath ?? this.imagePath,
    );
  }
}
