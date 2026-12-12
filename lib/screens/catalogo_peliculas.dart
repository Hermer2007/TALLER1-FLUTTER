import 'package:material_ui/material_ui.dart';
import '../navigators/app_navigator.dart';

class CatalogoPeliculasScreen extends StatefulWidget {
  const CatalogoPeliculasScreen({super.key});

  @override
  State<CatalogoPeliculasScreen> createState() =>
      _CatalogoPeliculasScreenState();
}

class _CatalogoPeliculasScreenState extends State<CatalogoPeliculasScreen> {
  String categoriaSeleccionada = 'Todas';

  final List<String> categorias = [
    'Todas',
    'Populares',
    'Tendencias',
    'Nuevas llegadas',
  ];

  final List<Map<String, String>> peliculas = [
    {
      'titulo': 'Interestelar',
      'categoria': 'Populares',
      'descripcion':
          'Un grupo de exploradores viaja por el espacio en busca de un nuevo hogar para la humanidad.',
      'anio': '2014',
      'duracion': '2 h 49 min',
      'imagen':
          'https://image.tmdb.org/t/p/w500/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg',
      'videoUrl':
          'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
    },
    {
      'titulo': 'Duna',
      'categoria': 'Tendencias',
      'descripcion':
          'Paul Atreides llega a un planeta desértico que guarda un recurso muy valioso.',
      'anio': '2021',
      'duracion': '2 h 35 min',
      'imagen':
          'https://image.tmdb.org/t/p/w500/d5NXSklXo0qyIYkgV94XAgMIckC.jpg',
      'videoUrl':
          'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
    },
    {
      'titulo': 'El origen',
      'categoria': 'Populares',
      'descripcion':
          'Un especialista en sueños recibe una misión que pondrá a prueba su habilidad.',
      'anio': '2010',
      'duracion': '2 h 28 min',
      'imagen':
          'https://image.tmdb.org/t/p/w500/oYuLEt3zVCKq57qu2F8dT7NIa6f.jpg',
      'videoUrl':
          'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
    },
    {
      'titulo': 'The Batman',
      'categoria': 'Nuevas llegadas',
      'descripcion':
          'Batman investiga una serie de crímenes que sacuden Ciudad Gótica.',
      'anio': '2022',
      'duracion': '2 h 56 min',
      'imagen':
          'https://image.tmdb.org/t/p/w500/74xTEgt7R36Fpooo50r9T25onhq.jpg',
      'videoUrl':
          'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
    },
  ];

  List<Map<String, String>> get peliculasFiltradas {
    if (categoriaSeleccionada == 'Todas') {
      return peliculas;
    }

    return peliculas
        .where((pelicula) => pelicula['categoria'] == categoriaSeleccionada)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo de películas'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              'Explora películas',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(
            height: 48,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: categorias.length,
              itemBuilder: (context, index) {
                final categoria = categorias[index];

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    label: Text(categoria),
                    selected: categoriaSeleccionada == categoria,
                    onSelected: (seleccionado) {
                      setState(() {
                        categoriaSeleccionada = categoria;
                      });
                    },
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: peliculasFiltradas.length,
              itemBuilder: (context, index) {
                final pelicula = peliculasFiltradas[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 14),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        AppNavigator.detallePelicula,
                        arguments: pelicula,
                      );
                    },
                    child: Row(
                      children: [
                        SizedBox(
                          width: 100,
                          height: 145,
                          child: Image.network(
                            pelicula['imagen']!,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: Colors.white10,
                                child: const Icon(
                                  Icons.movie_outlined,
                                  size: 48,
                                  color: Colors.white54,
                                ),
                              );
                            },
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  pelicula['titulo']!,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  '${pelicula['anio']} • ${pelicula['categoria']}',
                                  style: const TextStyle(color: Colors.white70),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  pelicula['descripcion']!,
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(color: Colors.white70),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.only(right: 12),
                          child: Icon(Icons.chevron_right),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}