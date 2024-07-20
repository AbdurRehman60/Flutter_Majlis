class Bookmark {
  final String id;
  final String userId;
  final String eventId;

  Bookmark({
    required this.id,
    required this.userId,
    required this.eventId,
  });

  factory Bookmark.fromJson(Map<String, dynamic> json) {
    return Bookmark(
      id: json['_id'] as String,
      userId: json['user'] as String,
      eventId: json['event'] as String,
    );
  }
}
