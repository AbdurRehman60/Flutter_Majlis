import 'create_majlis_model.dart';

class BookmarkEvent {
  final String id;
  final String userId;
  final String eventId;

  BookmarkEvent({
    required this.id,
    required this.userId,
    required this.eventId,
  });

  factory BookmarkEvent.fromJson(Map<String, dynamic> json) {
    return BookmarkEvent(
      id: json['_id'] as String,
      userId: json['user'] as String,
      eventId: json['event'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'user': userId,
      'event': eventId,
    };
  }

  factory BookmarkEvent.fromBookmark(Bookmark bookmark) {
    return BookmarkEvent(
      id: bookmark.id,
      userId: bookmark.userId,
      eventId: bookmark.event.id ?? '',
    );
  }
}