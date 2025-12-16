import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'features/events/domain/entities/event.dart';
import 'features/events/presentation/pages/event_form_page.dart';
import 'features/events/presentation/pages/event_list_page.dart';
import 'features/events/presentation/providers/event_provider.dart';
import 'injection_container.dart' as di;

import 'package:intl/date_symbol_data_local.dart';

void main() async {
  // Asegura que Flutter esté inicializado
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializa las dependencias
  await di.init();

  // Inicializa el formato de fechas para español
  await initializeDateFormatting('es', null);

  // Inicia la aplicación
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      // Crea y provee el EventProvider a toda la app
      create: (_) => di.sl<EventProvider>(),
      child: MaterialApp(
        title: 'Gestor de Eventos',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.purple,
          visualDensity: VisualDensity.adaptivePlatformDensity,
          useMaterial3: true,
        ),
        // Ruta inicial
        initialRoute: '/',
        // Generador de rutas (navegación)
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case '/':
              return MaterialPageRoute(builder: (_) => const EventListPage());
            case '/event-form':
              // Recibe el evento como argumento (null si es nuevo evento)
              final event = settings.arguments as Event?;
              return MaterialPageRoute(
                builder: (_) => EventFormPage(event: event),
              );
            default:
              return MaterialPageRoute(builder: (_) => const EventListPage());
          }
        },
      ),
    );
  }
}
