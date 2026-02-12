import 'dart:math';
import 'package:flutter/material.dart';

class Paso5Errores extends StatefulWidget {
  const Paso5Errores({super.key});

  @override
  State<Paso5Errores> createState() => _Paso5ErroresState();
}

class _Paso5ErroresState extends State<Paso5Errores> {
  String mensaje = 'Presiona el botón para intentar instalar la app';
  bool isLoading = false;
  int intentos = 0;
  int exitos = 0;
  int errores = 0;

  Future<void> intentarInstalarApp() async {
    setState(() {
      isLoading = true;
      mensaje = 'Instalando aplicación...';
      intentos++;
    });

    try {
      // Simular instalación que tarda 2 segundos
      await Future.delayed(const Duration(seconds: 2));

      // Generar número aleatorio entre 0 y 1
      final random = Random();
      final probabilidad = random.nextDouble();

      // 60% de probabilidad de éxito (>= 0.4)
      // 40% de probabilidad de error (< 0.4)
      if (probabilidad >= 0.4) {
        // Éxito
        setState(() {
          mensaje = '✓ Instalación completada exitosamente';
          isLoading = false;
          exitos++;
        });
      } else {
        // Error - lanzar excepción
        throw Exception('Error de conexión durante la instalación');
      }
    } catch (e) {
      // Capturar el error
      setState(() {
        mensaje = '❌ Error: $e';
        isLoading = false;
        errores++;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Paso 5: Manejo de Excepciones'),
        backgroundColor: Colors.orange.withOpacity(0.3),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.warning_amber_rounded,
                size: 80,
                color: Colors.orange,
              ),
              const SizedBox(height: 32),
              Text(
                mensaje,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text(
                        'Estadísticas',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            children: [
                              Text(
                                '$intentos',
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Text('Intentos'),
                            ],
                          ),
                          Column(
                            children: [
                              Text(
                                '$exitos',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
                                ),
                              ),
                              const Text('Éxitos'),
                            ],
                          ),
                          Column(
                            children: [
                              Text(
                                '$errores',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.red,
                                ),
                              ),
                              const Text('Errores'),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 48),
              if (isLoading)
                const CircularProgressIndicator()
              else
                ElevatedButton.icon(
                  onPressed: intentarInstalarApp,
                  icon: const Icon(Icons.download),
                  label: const Text('Intentar Instalar App'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                    textStyle: const TextStyle(fontSize: 18),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
