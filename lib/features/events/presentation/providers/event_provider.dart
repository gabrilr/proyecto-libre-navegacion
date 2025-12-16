import 'package:flutter/foundation.dart';
import '../../domain/entities/event.dart';
import '../../domain/usecases/create_event.dart';
import '../../domain/usecases/delete_event.dart';
import '../../domain/usecases/get_all_events.dart';
import '../../domain/usecases/update_event.dart';

class EventProvider extends ChangeNotifier {
  final GetAllEvents getAllEvents;
  final CreateEvent createEvent;
  final UpdateEvent updateEvent;
  final DeleteEvent deleteEvent;

  EventProvider({
    required this.getAllEvents,
    required this.createEvent,
    required this.updateEvent,
    required this.deleteEvent,
  });

  // Estados
  List<Event> _events = [];
  List<Event> _filteredEvents = [];
  bool _isLoading = false;
  String? _errorMessage;
  String _searchQuery = '';

  // Getters
  List<Event> get events => _events;
  List<Event> get filteredEvents =>
      _filteredEvents.isEmpty && _searchQuery.isEmpty
      ? _events
      : _filteredEvents;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasError => _errorMessage != null;

  // Cargar eventos
  Future<void> loadEvents() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _events = await getAllEvents();
      _filteredEvents = List.from(_events);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Error al cargar eventos: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
    }
  }

  // Crear evento
  Future<bool> addEvent(Event event) async {
    try {
      await createEvent(event);
      await loadEvents();
      return true;
    } catch (e) {
      _errorMessage = 'Error al crear evento: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  // Actualizar evento
  Future<bool> editEvent(Event event) async {
    try {
      await updateEvent(event);
      await loadEvents();
      return true;
    } catch (e) {
      _errorMessage = 'Error al actualizar evento: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  // Eliminar evento
  Future<bool> removeEvent(String id) async {
    try {
      await deleteEvent(id);
      await loadEvents();
      return true;
    } catch (e) {
      _errorMessage = 'Error al eliminar evento: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  // Buscar eventos
  void searchEvents(String query) {
    _searchQuery = query.toLowerCase();

    if (_searchQuery.isEmpty) {
      _filteredEvents = List.from(_events);
    } else {
      _filteredEvents = _events.where((event) {
        return event.name.toLowerCase().contains(_searchQuery) ||
            event.location.toLowerCase().contains(_searchQuery) ||
            event.category.toLowerCase().contains(_searchQuery) ||
            event.description.toLowerCase().contains(_searchQuery);
      }).toList();
    }

    notifyListeners();
  }

  // Limpiar error
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
