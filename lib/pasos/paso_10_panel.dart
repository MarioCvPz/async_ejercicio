import 'dart:async';
import 'package:flutter/material.dart';

class Paso10Panel extends StatefulWidget {
  const Paso10Panel({super.key});

  @override
  State<Paso10Panel> createState() => _Paso10PanelState();
}

class _Paso10PanelState extends State<Paso10Panel> {
  StreamController<double>? _streamController;
  Stream<double>? _progresoStream;
  bool _isPaused = false;
  bool _isDownloading = false;
  double _progresoActual = 0.0;
  Timer? _timer;
  DateTime? _inicioTiempo;
  double _velocidadPromedio = 0.0;

  @override
  void dispose() {
    _timer?.cancel();
    _streamController?.close();
    super.dispose();
  }

  void iniciarDescarga() {
    setState(() {
      _progresoActual = 0.0;
      _isPaused = false;
      _isDownloading = true;
      _inicioTiempo = DateTime.now();
      _velocidadPromedio = 0.0;
    });

    _streamController = StreamController<double>();
    _progresoStream = _streamController!.stream;

    // Emitir progreso cada 100ms
    _timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      if (!_isPaused && _progresoActual < 1.0) {
        setState(() {
          _progresoActual += 0.01; // Incrementar 1% cada 100ms
          if (_progresoActual > 1.0) {
            _progresoActual = 1.0;
          }
        });

        _streamController?.add(_progresoActual);

        // Calcular velocidad promedio
        if (_inicioTiempo != null) {
          final tiempoTranscurrido =
              DateTime.now().difference(_inicioTiempo!).inMilliseconds / 1000.0;
          if (tiempoTranscurrido > 0) {
            _velocidadPromedio = (_progresoActual * 100) / tiempoTranscurrido;
          }
        }

        // Si llegó al 100%, detener
        if (_progresoActual >= 1.0) {
          timer.cancel();
          setState(() {
            _isDownloading = false;
          });
          _streamController?.close();
        }
      }
    });
  }

  void pausarDescarga() {
    setState(() {
      _isPaused = true;
    });
  }

  void reanudarDescarga() {
    setState(() {
      _isPaused = false;
    });
  }

  void cancelarDescarga() {
    _timer?.cancel();
    _streamController?.close();
    setState(() {
      _progresoActual = 0.0;
      _isPaused = false;
      _isDownloading = false;
      _inicioTiempo = null;
      _velocidadPromedio = 0.0;
    });
  }

  String _formatearTiempo(double segundos) {
    if (segundos < 60) {
      return '${segundos.toStringAsFixed(1)}s';
    } else {
      final minutos = (segundos / 60).floor();
      final segs = (segundos % 60).floor();
      return '${minutos}m ${segs}s';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Paso 10: Panel de Control'),
        backgroundColor: Colors.red.withOpacity(0.3),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(
              Icons.download,
              size: 60,
              color: Colors.red,
            ),
            const SizedBox(height: 24),
            // Barra de progreso
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const Text(
                      'Progreso de Descarga',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    StreamBuilder<double>(
                      stream: _progresoStream,
                      builder: (context, snapshot) {
                        final progreso = snapshot.hasData
                            ? snapshot.data!
                            : _progresoActual;

                        return Column(
                          children: [
                            LinearProgressIndicator(
                              value: progreso,
                              minHeight: 20,
                              backgroundColor: Colors.grey.shade300,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                _isPaused ? Colors.orange : Colors.green,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '${(progreso * 100).toStringAsFixed(1)}%',
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Información en tiempo real
            if (_inicioTiempo != null && _progresoActual > 0)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Información en Tiempo Real',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildInfoRow(
                        'Tiempo transcurrido',
                        _formatearTiempo(
                          DateTime.now()
                              .difference(_inicioTiempo!)
                              .inMilliseconds /
                              1000.0,
                        ),
                      ),
                      _buildInfoRow(
                        'Velocidad promedio',
                        '${_velocidadPromedio.toStringAsFixed(2)} MB/s',
                      ),
                      if (_progresoActual < 1.0 && _velocidadPromedio > 0)
                        _buildInfoRow(
                          'Tiempo estimado restante',
                          _formatearTiempo(
                            (1.0 - _progresoActual) /
                                (_velocidadPromedio / 100),
                          ),
                        ),
                      if (_isPaused)
                        const Padding(
                          padding: EdgeInsets.only(top: 8.0),
                          child: Text(
                            '⏸ Descarga pausada',
                            style: TextStyle(
                              color: Colors.orange,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            const Spacer(),
            // Botones de control
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                if (!_isDownloading && _progresoActual == 0)
                  ElevatedButton.icon(
                    onPressed: iniciarDescarga,
                    icon: const Icon(Icons.play_arrow),
                    label: const Text('Iniciar'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 16,
                      ),
                    ),
                  ),
                if (_isDownloading && !_isPaused)
                  ElevatedButton.icon(
                    onPressed: pausarDescarga,
                    icon: const Icon(Icons.pause),
                    label: const Text('Pausar'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 16,
                      ),
                      backgroundColor: Colors.orange,
                    ),
                  ),
                if (_isPaused)
                  ElevatedButton.icon(
                    onPressed: reanudarDescarga,
                    icon: const Icon(Icons.play_arrow),
                    label: const Text('Reanudar'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 16,
                      ),
                      backgroundColor: Colors.green,
                    ),
                  ),
                if (_progresoActual > 0)
                  ElevatedButton.icon(
                    onPressed: cancelarDescarga,
                    icon: const Icon(Icons.stop),
                    label: const Text('Cancelar'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 16,
                      ),
                      backgroundColor: Colors.red,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
