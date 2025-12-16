import '../../domain/entities/event.dart';
import '../../domain/repositories/event_repository.dart';
import '../datasources/event_local_datasource.dart';
import '../models/event_model.dart';

class EventRepositoryImpl implements EventRepository {
  final EventLocalDataSource localDataSource;

  EventRepositoryImpl(this.localDataSource);

  @override
  Future<List<Event>> getAllEvents() async {
    try {
      return await localDataSource.getAllEvents();
    } catch (e) {
      throw Exception('Error al obtener eventos');
    }
  }

  @override
  Future<void> createEvent(Event event) async {
    try {
      final eventModel = EventModel.fromEntity(event);
      await localDataSource.createEvent(eventModel);
    } catch (e) {
      throw Exception('Error al crear evento');
    }
  }

  @override
  Future<void> updateEvent(Event event) async {
    try {
      final eventModel = EventModel.fromEntity(event);
      await localDataSource.updateEvent(eventModel);
    } catch (e) {
      throw Exception('Error al actualizar evento');
    }
  }

  @override
  Future<void> deleteEvent(String id) async {
    try {
      await localDataSource.deleteEvent(id);
    } catch (e) {
      throw Exception('Error al eliminar evento');
    }
  }
}
