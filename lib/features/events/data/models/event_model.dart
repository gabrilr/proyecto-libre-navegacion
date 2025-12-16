import '../../domain/entities/event.dart';

class EventModel extends Event {
  EventModel({
    required super.id,
    required super.name,
    required super.date,
    required super.time,
    required super.location,
    required super.attendees,
    required super.description,
    required super.category,
  });

  factory EventModel.fromJson(Map<String, dynamic> json) {
    return EventModel(
      id: json['id'],
      name: json['name'],
      date: DateTime.parse(json['date']),
      time: json['time'],
      location: json['location'],
      attendees: json['attendees'],
      description: json['description'],
      category: json['category'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'date': date.toIso8601String(),
      'time': time,
      'location': location,
      'attendees': attendees,
      'description': description,
      'category': category,
    };
  }

  factory EventModel.fromEntity(Event event) {
    return EventModel(
      id: event.id,
      name: event.name,
      date: event.date,
      time: event.time,
      location: event.location,
      attendees: event.attendees,
      description: event.description,
      category: event.category,
    );
  }
}
