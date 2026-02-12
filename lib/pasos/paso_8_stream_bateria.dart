import 'dart:async';
import 'package:flutter/material.dart';
import 'package:battery_plus/battery_plus.dart';

class Paso8StreamBateria extends StatefulWidget {
  const Paso8StreamBateria({super.key});

  @override
  State<Paso8StreamBateria> createState() => _Paso8StreamBateriaState();
}

class _Paso8StreamBateriaState extends State<Paso8StreamBateria> {
  final Battery _battery = Battery();
  late Stream<int> _bateriaStream;
  List<int> historial = [];
  StreamSubscription<int>? _subscription;

  Color _obtenerColor(int nivel) {
    if (nivel < 20) {
      return Colors.red;
    } else if (nivel < 50) {
      return Colors.orange;
    } else if (nivel < 80) {
      return Colors.yellow.shade700;
    } else {
      return Colors.green;
    }
  }

  Future<int> _obtenerBateria() async {
    try {
      return await _battery.batteryLevel;
    } catch (e) {
      return -1; // Error
    }
  }

  @override
  void initState() {
    super.initState();
    // Crear Stream que emite cada 1 segundo y compartirlo (broadcast)
    _bateriaStream = Stream.periodic(
      const Duration(seconds: 1),
      (_) => _obtenerBateria(),
    ).asyncMap((future) => future).asBroadcastStream();

    // Escuchar el stream para actualizar el historial
    _subscription = _bateriaStream.listen((nivel) {
      if (nivel >= 0 && mounted) {
        setState(() {
          historial.add(nivel);
          // Limitar a 10 elementos
          if (historial.length > 10) {
            historial.removeAt(0);
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Paso 8: Stream de Batería'),
        backgroundColor: Colors.red.withOpacity(0.3),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(
              Icons.battery_charging_full,
              size: 60,
              color: Colors.red,
            ),
            const SizedBox(height: 16),
            StreamBuilder<int>(
              stream: _bateriaStream,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Text(
                      'Error: ${snapshot.error}',
                      style: const TextStyle(color: Colors.red),
                    ),
                  );
                }

                if (snapshot.hasData) {
                  final nivel = snapshot.data!;

                  return Column(
                    children: [
                      SizedBox(
                        width: 200,
                        height: 200,
                        child: nivel >= 0
                            ? CircularProgressIndicator(
                                value: nivel / 100,
                                strokeWidth: 20,
                                backgroundColor: Colors.grey.shade300,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  _obtenerColor(nivel),
                                ),
                              )
                            : const Icon(
                                Icons.error,
                                size: 100,
                                color: Colors.red,
                              ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        nivel >= 0 ? '$nivel%' : 'Error',
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: nivel >= 0 ? _obtenerColor(nivel) : Colors.red,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Actualización automática cada segundo',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  );
                }

                return const Center(
                  child: Text('Sin datos'),
                );
              },
            ),
            const SizedBox(height: 32),
            const Text(
              'Historial (últimas 10 lecturas):',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: historial.isEmpty
                  ? const Center(
                      child: Text(
                        'Esperando datos...',
                        style: TextStyle(color: Colors.grey),
                      ),
                    )
                  : ListView.builder(
                      itemCount: historial.length,
                      itemBuilder: (context, index) {
                        final nivel = historial[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 4),
                          child: ListTile(
                            leading: Icon(
                              Icons.battery_charging_full,
                              color: _obtenerColor(nivel),
                            ),
                            title: Text('Lectura ${index + 1}'),
                            trailing: Text(
                              '$nivel%',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: _obtenerColor(nivel),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
