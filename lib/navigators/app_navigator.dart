import 'package:material_ui/material_ui.dart';

import '../screens/bienvenida.dart';
import '../screens/login.dart';
import '../screens/registro.dart';
import '../screens/catalogo_peliculas.dart';
import '../screens/detalle_pelicula.dart';
import '../screens/reproduccion.dart';

class AppNavigator {
  static const String bienvenida = '/';
  static const String login = '/login';
  static const String registro = '/registro';
  static const String catalogo = '/catalogo';
  static const String detallePelicula = '/detalle-pelicula';
  static const String reproduccion = '/reproduccion';

  static Route<dynamic> generarRuta(RouteSettings settings) {
    switch (settings.name) {
      case bienvenida:
        return MaterialPageRoute(
          builder: (_) => const BienvenidaScreen(),
        );

      case login:
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
        );

      case registro:
        return MaterialPageRoute(
          builder: (_) => const RegistroScreen(),
        );

      case catalogo:
        return MaterialPageRoute(
          builder: (_) => const CatalogoPeliculasScreen(),
        );

      case detallePelicula:
        final pelicula =
            settings.arguments as Map<String, String>? ?? <String, String>{};

        return MaterialPageRoute(
          builder: (_) => DetallePeliculaScreen(pelicula: pelicula),
        );

      case reproduccion:
        final pelicula =
            settings.arguments as Map<String, String>? ?? <String, String>{};

        return MaterialPageRoute(
          builder: (_) => ReproduccionScreen(pelicula: pelicula),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text('Pantalla no encontrada'),
            ),
          ),
        );
    }
  }
}