import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'features/events/data/datasources/event_local_datasource.dart';
import 'features/events/data/repositories_impl/event_repository_impl.dart';
import 'features/events/domain/repositories/event_repository.dart';
import 'features/events/domain/usecases/create_event.dart';
import 'features/events/domain/usecases/delete_event.dart';
import 'features/events/domain/usecases/get_all_events.dart';
import 'features/events/domain/usecases/update_event.dart';
import 'features/events/presentation/providers/event_provider.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);

  // Provider
  // Se registra como Factory para crear nuevas instancias
  sl.registerFactory(
    () => EventProvider(
      getAllEvents: sl(),
      createEvent: sl(),
      updateEvent: sl(),
      deleteEvent: sl(),
    ),
  );

  // Use cases (Casos de uso)
  // Se registran como Singleton para reutilizar la misma instancia
  sl.registerLazySingleton(() => GetAllEvents(sl()));
  sl.registerLazySingleton(() => CreateEvent(sl()));
  sl.registerLazySingleton(() => UpdateEvent(sl()));
  sl.registerLazySingleton(() => DeleteEvent(sl()));

  // Repository (Repositorio)
  // Implementación concreta del repositorio
  sl.registerLazySingleton<EventRepository>(() => EventRepositoryImpl(sl()));

  // Data sources (Fuentes de datos)
  // Fuente de datos local
  sl.registerLazySingleton<EventLocalDataSource>(
    () => EventLocalDataSourceImpl(sharedPreferences: sl()),
  );
}
