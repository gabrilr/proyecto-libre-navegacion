import '../entities/event.dart';
import '../repositories/event_repository.dart';

class CreateEvent {
  final EventRepository repository;

  CreateEvent(this.repository);

  Future<void> call(Event event) async {
    return await repository.createEvent(event);
  }
}
