import 'package:material_ui/material_ui.dart';
import '../navigators/app_navigator.dart';

class DetallePeliculaScreen extends StatelessWidget {
  final Map<String, String> pelicula;

  const DetallePeliculaScreen({
    super.key,
    required this.pelicula,
  });

  @override
  Widget build(BuildContext context) {
    final imagen = pelicula['imagen'] ?? '';

    return Scaffold(
      appBar: AppBar(
        title: Text(pelicula['titulo'] ?? 'Detalle de película'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: imagen.isEmpty
                  ? Container(
                      height: 300,
                      color: Colors.white10,
                      child: const Icon(
                        Icons.movie_outlined,
                        size: 80,
                        color: Colors.white54,
                      ),
                    )
                  : Image.network(
                      imagen,
                      height: 300,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 300,
                          color: Colors.white10,
                          child: const Icon(
                            Icons.movie_outlined,
                            size: 80,
                            color: Colors.white54,
                          ),
                        );
                      },
                    ),
            ),
            const SizedBox(height: 20),
            Text(
              pelicula['titulo'] ?? 'Película',
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${pelicula['anio'] ?? ''} • '
              '${pelicula['duracion'] ?? ''} • '
              '${pelicula['categoria'] ?? ''}',
              style: const TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 20),
            const Text(
              'Descripción',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              pelicula['descripcion'] ?? 'No hay una descripción disponible.',
              style: const TextStyle(fontSize: 16, color: Colors.white70),
            ),
            const SizedBox(height: 28),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  AppNavigator.reproduccion,
                  arguments: pelicula,
                );
              },
              icon: const Icon(Icons.play_arrow),
              label: const Text('Reproducir película'),
            ),
          ],
        ),
      ),
    );
  }
}