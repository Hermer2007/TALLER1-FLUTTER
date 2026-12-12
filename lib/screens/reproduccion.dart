import 'package:material_ui/material_ui.dart';
import 'package:video_player/video_player.dart';

class ReproduccionScreen extends StatefulWidget {
  final Map<String, String> pelicula;

  const ReproduccionScreen({
    super.key,
    required this.pelicula,
  });

  @override
  State<ReproduccionScreen> createState() => _ReproduccionScreenState();
}

class _ReproduccionScreenState extends State<ReproduccionScreen> {
  late VideoPlayerController controlador;
  late Future<void> inicializarVideo;

  double volumen = 1.0;

  @override
  void initState() {
    super.initState();

    final urlVideo = widget.pelicula['videoUrl'] ?? '';

    controlador = VideoPlayerController.networkUrl(Uri.parse(urlVideo));
    inicializarVideo = controlador.initialize();
  }

  @override
  void dispose() {
    controlador.dispose();
    super.dispose();
  }

  Future<void> cambiarReproduccion() async {
    if (controlador.value.isPlaying) {
      await controlador.pause();
    } else {
      await controlador.play();
    }

    setState(() {});
  }

  Future<void> cambiarPosicion(int segundos) async {
    final posicionActual = controlador.value.position;
    final duracion = controlador.value.duration;
    final nuevaPosicion =
        posicionActual + Duration(seconds: segundos);

    final milisegundosLimitados =
        nuevaPosicion.inMilliseconds.clamp(0, duracion.inMilliseconds);

    await controlador.seekTo(
      Duration(milliseconds: milisegundosLimitados.toInt()),
    );
  }

  Future<void> cambiarVolumen(double nuevoVolumen) async {
    setState(() {
      volumen = nuevoVolumen;
    });

    await controlador.setVolume(nuevoVolumen);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.pelicula['titulo'] ?? 'Reproducción'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FutureBuilder<void>(
              future: inicializarVideo,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.done &&
                    controlador.value.isInitialized) {
                  return Column(
                    children: [
                      AspectRatio(
                        aspectRatio: controlador.value.aspectRatio,
                        child: VideoPlayer(controlador),
                      ),
                      VideoProgressIndicator(
                        controlador,
                        allowScrubbing: true,
                        colors: const VideoProgressColors(
                          playedColor: Colors.red,
                          bufferedColor: Colors.white54,
                          backgroundColor: Colors.white24,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton(
                            tooltip: 'Retroceder 10 segundos',
                            onPressed: () => cambiarPosicion(-10),
                            icon: const Icon(Icons.replay_10),
                            iconSize: 36,
                          ),
                          IconButton(
                            tooltip: controlador.value.isPlaying
                                ? 'Pausar'
                                : 'Reproducir',
                            onPressed: cambiarReproduccion,
                            icon: Icon(
                              controlador.value.isPlaying
                                  ? Icons.pause_circle
                                  : Icons.play_circle,
                            ),
                            iconSize: 52,
                          ),
                          IconButton(
                            tooltip: 'Avanzar 10 segundos',
                            onPressed: () => cambiarPosicion(10),
                            icon: const Icon(Icons.forward_10),
                            iconSize: 36,
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Icon(
                            volumen == 0 ? Icons.volume_off : Icons.volume_up,
                          ),
                          Expanded(
                            child: Slider(
                              value: volumen,
                              min: 0,
                              max: 1,
                              onChanged: cambiarVolumen,
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
                }

                if (snapshot.hasError) {
                  return const Padding(
                    padding: EdgeInsets.all(24),
                    child: Text(
                      'No se pudo cargar el video. Revisa tu conexión a internet.',
                      textAlign: TextAlign.center,
                    ),
                  );
                }

                return const SizedBox(
                  height: 220,
                  child: Center(child: CircularProgressIndicator()),
                );
              },
            ),
            const SizedBox(height: 20),
            Text(
              widget.pelicula['titulo'] ?? 'Película',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              widget.pelicula['descripcion'] ?? '',
              style: const TextStyle(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}