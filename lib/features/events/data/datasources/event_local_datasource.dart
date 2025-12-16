import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/event_model.dart';

abstract class EventLocalDataSource {
  Future<List<EventModel>> getAllEvents();
  Future<void> createEvent(EventModel event);
  Future<void> updateEvent(EventModel event);
  Future<void> deleteEvent(String id);
}

const cachedEventsKey = 'CACHED_EVENTS';

class EventLocalDataSourceImpl implements EventLocalDataSource {
  final SharedPreferences sharedPreferences;

  EventLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<List<EventModel>> getAllEvents() {
    final jsonString = sharedPreferences.getString(cachedEventsKey);
    if (jsonString != null) {
      final List<dynamic> jsonList = json.decode(jsonString);
      return Future.value(
        jsonList.map((json) => EventModel.fromJson(json)).toList(),
      );
    } else {
      return Future.value([]);
    }
  }

  @override
  Future<void> createEvent(EventModel event) async {
    final events = await getAllEvents();
    events.add(event);
    await _cacheEvents(events);
  }

  @override
  Future<void> updateEvent(EventModel event) async {
    final events = await getAllEvents();
    final index = events.indexWhere((e) => e.id == event.id);
    if (index != -1) {
      events[index] = event;
      await _cacheEvents(events);
    }
  }

  @override
  Future<void> deleteEvent(String id) async {
    final events = await getAllEvents();
    events.removeWhere((e) => e.id == id);
    await _cacheEvents(events);
  }

  Future<void> _cacheEvents(List<EventModel> events) {
    final List<Map<String, dynamic>> jsonList = events
        .map((event) => event.toJson())
        .toList();
    return sharedPreferences.setString(cachedEventsKey, json.encode(jsonList));
  }
}
