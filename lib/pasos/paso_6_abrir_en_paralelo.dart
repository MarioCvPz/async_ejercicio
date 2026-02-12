import 'dart:async';
import 'package:flutter/material.dart';

class Paso6AbrirEnParalelo extends StatefulWidget {
  const Paso6AbrirEnParalelo({super.key});

  @override
  State<Paso6AbrirEnParalelo> createState() => _Paso6AbrirEnParaleloState();
}

class _Paso6AbrirEnParaleloState extends State<Paso6AbrirEnParalelo> {
  Map<String, bool> appsAbiertas = {
    'Galería': false,
    'Calendario': false,
    'Reloj': false,
    'Calculadora': false,
  };
  bool isLoading = false;
  int tiempoTotal = 0;

  void _marcarApp(String nombre) {
    setState(() {
      appsAbiertas[nombre] = true;
    });
  }

  Future<void> _abrirGaleria() async {
    await Future.delayed(const Duration(seconds: 2));
    _marcarApp('Galería');
  }

  Future<void> _abrirCalendario() async {
    await Future.delayed(const Duration(seconds: 1));
    _marcarApp('Calendario');
  }

  Future<void> _abrirReloj() async {
    await Future.delayed(const Duration(seconds: 3));
    _marcarApp('Reloj');
  }

  Future<void> _abrirCalculadora() async {
    await Future.delayed(const Duration(seconds: 2));
    _marcarApp('Calculadora');
  }

  Future<void> abrirAppsEnParalelo() async {
    setState(() {
      // Resetear estado
      appsAbiertas = {
        'Galería': false,
        'Calendario': false,
        'Reloj': false,
        'Calculadora': false,
      };
      isLoading = true;
      tiempoTotal = 0;
    });

    final stopwatch = Stopwatch()..start();

    try {
      // Ejecutar todas las tareas en paralelo
      await Future.wait([
        _abrirGaleria(),
        _abrirCalendario(),
        _abrirReloj(),
        _abrirCalculadora(),
      ]);

      stopwatch.stop();
      setState(() {
        tiempoTotal = stopwatch.elapsedMilliseconds;
        isLoading = false;
      });
    } catch (e) {
      stopwatch.stop();
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Paso 6: Operaciones en Paralelo'),
        backgroundColor: Colors.orange.withOpacity(0.3),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(
              Icons.flash_on,
              size: 60,
              color: Colors.orange,
            ),
            const SizedBox(height: 16),
            if (tiempoTotal > 0)
              Card(
                color: Colors.green.withOpacity(0.1),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    'Tiempo total: ${tiempoTotal}ms\n'
                    '(Aproximadamente ${(tiempoTotal / 1000).toStringAsFixed(1)} segundos)',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            const SizedBox(height: 24),
            Expanded(
              child: ListView.builder(
                itemCount: appsAbiertas.length,
                itemBuilder: (context, index) {
                  final nombreApp = appsAbiertas.keys.elementAt(index);
                  final estaAbierta = appsAbiertas[nombreApp]!;
                  IconData icono;
                  switch (nombreApp) {
                    case 'Galería':
                      icono = Icons.photo_library;
                      break;
                    case 'Calendario':
                      icono = Icons.calendar_today;
                      break;
                    case 'Reloj':
                      icono = Icons.access_time;
                      break;
                    case 'Calculadora':
                      icono = Icons.calculate;
                      break;
                    default:
                      icono = Icons.apps;
                  }

                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    color: estaAbierta
                        ? Colors.green.withOpacity(0.1)
                        : Colors.grey.withOpacity(0.1),
                    child: ListTile(
                      leading: Icon(
                        icono,
                        color: estaAbierta ? Colors.green : Colors.grey,
                      ),
                      title: Text(nombreApp),
                      trailing: estaAbierta
                          ? const Icon(Icons.check_circle, color: Colors.green)
                          : isLoading
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.radio_button_unchecked,
                                  color: Colors.grey),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: isLoading ? null : abrirAppsEnParalelo,
              icon: const Icon(Icons.flash_on),
              label: const Text('Abrir Apps en Paralelo'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                textStyle: const TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
