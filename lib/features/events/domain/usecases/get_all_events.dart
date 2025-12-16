import '../entities/event.dart';
import '../repositories/event_repository.dart';

class GetAllEvents {
  final EventRepository repository;

  GetAllEvents(this.repository);

  Future<List<Event>> call() async {
    return await repository.getAllEvents();
  }
}
