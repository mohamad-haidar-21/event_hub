import 'package:event_app/models/user.dart';

class Event {
  final int id;
  final String title;
  final String description;
  final String location;
  final String dateTime;
  final int maxAttendees;
  final int creatorId;
  final User? creator;
  final List<User>? attendees;
  final int attendeesCount;
  final String? createdAt;
  final String? updatedAt;
  bool isJoined;

  Event({
    required this.id,
    required this.title,
    required this.description,
    required this.location,
    required this.dateTime,
    required this.maxAttendees,
    required this.creatorId,
    this.creator,
    this.attendees,
    required this.attendeesCount,
    this.createdAt,
    this.updatedAt,
    required this.isJoined ,



  });

  // Convert JSON to Event object
  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      location: json['location'],
      dateTime: json['date_time'],
      maxAttendees: json['max_attendees'],
      creatorId: json['creator_id'],
      creator: json['creator'] != null ? User.fromJson(json['creator']) : null,
      attendees: json['attendees'] != null
          ? (json['attendees'] as List).map((e) => User.fromJson(e)).toList()
          : null,
      attendeesCount: json['attendees_count'] ?? 0,
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      isJoined: json['is_joined'] ?? false,

    );
  }
  Event copyWith({
    int? id,
    String? title,
    String? description,
    String? location,
    String? dateTime,
    int? maxAttendees,
    int? creatorId,
    bool? isJoined,
    User? creator,
    List<User>? attendees,
    int? attendeesCount,
    String? createdAt,
    String? updatedAt,
  }) {
    return Event(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      location: location ?? this.location,
      dateTime: dateTime ?? this.dateTime,
      maxAttendees: maxAttendees ?? this.maxAttendees,
      creatorId: creatorId ?? this.creatorId,
      isJoined: isJoined ?? this.isJoined,
      creator: creator ?? this.creator,
      attendees: attendees ?? this.attendees,
      attendeesCount: attendeesCount ?? this.attendeesCount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }


  // Convert Event object to JSON
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'location': location,
      'date_time': dateTime,
      'max_attendees': maxAttendees,
    };
  }

  // Check if event is full
  bool get isFull => attendeesCount >= maxAttendees;
}
