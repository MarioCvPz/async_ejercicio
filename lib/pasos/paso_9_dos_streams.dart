import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:battery_plus/battery_plus.dart';

class Paso9DosStreams extends StatefulWidget {
  const Paso9DosStreams({super.key});

  @override
  State<Paso9DosStreams> createState() => _Paso9DosStreamsState();
}

class _Paso9DosStreamsState extends State<Paso9DosStreams> {
  final Battery _battery = Battery();
  late Stream<int> _bateriaStream;
  late Stream<double> _velocidadStream;

  Color _obtenerColorBateria(int nivel) {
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

  Color _obtenerColorVelocidad(double velocidad) {
    if (velocidad < 10) {
      return Colors.red;
    } else if (velocidad < 50) {
      return Colors.orange;
    } else {
      return Colors.green;
    }
  }

  Future<int> _obtenerBateria() async {
    try {
      return await _battery.batteryLevel;
    } catch (e) {
      return -1;
    }
  }

  Future<double> _obtenerVelocidadInternet() async {
    // Simular lectura de velocidad de internet
    await Future.delayed(const Duration(milliseconds: 100));
    return Random().nextDouble() * 100; // 0-100 Mbps
  }

  @override
  void initState() {
    super.initState();
    // Stream de batería cada 1 segundo
    _bateriaStream = Stream.periodic(
      const Duration(seconds: 1),
      (_) => _obtenerBateria(),
    ).asyncMap((future) => future);

    // Stream de velocidad cada 500ms
    _velocidadStream = Stream.periodic(
      const Duration(milliseconds: 500),
      (_) => _obtenerVelocidadInternet(),
    ).asyncMap((future) => future);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Paso 9: Múltiples Streams'),
        backgroundColor: Colors.red.withOpacity(0.3),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(
              Icons.speed,
              size: 60,
              color: Colors.red,
            ),
            const SizedBox(height: 16),
            // Stream de Batería
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const Text(
                      'Nivel de Batería',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    StreamBuilder<int>(
                      stream: _bateriaStream,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const CircularProgressIndicator();
                        }

                        if (snapshot.hasError) {
                          return Text(
                            'Error: ${snapshot.error}',
                            style: const TextStyle(color: Colors.red),
                          );
                        }

                        if (snapshot.hasData) {
                          final nivel = snapshot.data!;
                          if (nivel < 0) {
                            return const Text(
                              'Error al leer batería',
                              style: TextStyle(color: Colors.red),
                            );
                          }

                          return Column(
                            children: [
                              SizedBox(
                                width: 150,
                                height: 150,
                                child: CircularProgressIndicator(
                                  value: nivel / 100,
                                  strokeWidth: 15,
                                  backgroundColor: Colors.grey.shade300,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    _obtenerColorBateria(nivel),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                '$nivel%',
                                style: TextStyle(
                                  fontSize: 36,
                                  fontWeight: FontWeight.bold,
                                  color: _obtenerColorBateria(nivel),
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Actualiza cada 1 segundo',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          );
                        }

                        return const Text('Sin datos');
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Stream de Velocidad de Internet
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const Text(
                      'Velocidad de Internet',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    StreamBuilder<double>(
                      stream: _velocidadStream,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const CircularProgressIndicator();
                        }

                        if (snapshot.hasError) {
                          return Text(
                            'Error: ${snapshot.error}',
                            style: const TextStyle(color: Colors.red),
                          );
                        }

                        if (snapshot.hasData) {
                          final velocidad = snapshot.data!;
                          return Column(
                            children: [
                              SizedBox(
                                width: 150,
                                height: 150,
                                child: CircularProgressIndicator(
                                  value: velocidad / 100,
                                  strokeWidth: 15,
                                  backgroundColor: Colors.grey.shade300,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    _obtenerColorVelocidad(velocidad),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                '${velocidad.toStringAsFixed(1)} Mbps',
                                style: TextStyle(
                                  fontSize: 36,
                                  fontWeight: FontWeight.bold,
                                  color: _obtenerColorVelocidad(velocidad),
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Actualiza cada 500ms',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          );
                        }

                        return const Text('Sin datos');
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
