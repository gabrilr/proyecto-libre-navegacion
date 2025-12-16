class Event {
  final String id;
  final String name;
  final DateTime date;
  final String time;
  final String location;
  final int attendees;
  final String description;
  final String category;

  Event({
    required this.id,
    required this.name,
    required this.date,
    required this.time,
    required this.location,
    required this.attendees,
    required this.description,
    required this.category,
  });

  Event copyWith({
    String? id,
    String? name,
    DateTime? date,
    String? time,
    String? location,
    int? attendees,
    String? description,
    String? category,
  }) {
    return Event(
      id: id ?? this.id,
      name: name ?? this.name,
      date: date ?? this.date,
      time: time ?? this.time,
      location: location ?? this.location,
      attendees: attendees ?? this.attendees,
      description: description ?? this.description,
      category: category ?? this.category,
    );
  }
}