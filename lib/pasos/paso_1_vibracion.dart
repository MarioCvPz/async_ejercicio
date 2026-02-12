import 'package:flutter/material.dart';
import 'package:vibration/vibration.dart';

class Paso1Vibracion extends StatefulWidget {
  const Paso1Vibracion({super.key});

  @override
  State<Paso1Vibracion> createState() => _Paso1VibracionState();
}

class _Paso1VibracionState extends State<Paso1Vibracion> {
  String mensaje = 'Presiona el botón para vibrar';
  bool isLoading = false;

  Future<void> hacerVibrar() async {
    setState(() {
      isLoading = true;
      mensaje = 'Verificando soporte de vibración...';
    });

    try {
      // Verificar si el dispositivo soporta vibración
      bool? tieneVibrador = await Vibration.hasVibrator();

      if (tieneVibrador == true) {
        setState(() {
          mensaje = '¡Vibrando...';
        });

        // Hacer vibrar durante 500ms
        await Vibration.vibrate(duration: 500);

        setState(() {
          mensaje = '✓ Vibración completada';
          isLoading = false;
        });
      } else {
        setState(() {
          mensaje = '❌ Este dispositivo no soporta vibración';
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        mensaje = '❌ Error: $e';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Paso 1: Vibración Asincrónica'),
        backgroundColor: Colors.green.withOpacity(0.3),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.vibration,
                size: 80,
                color: Colors.green,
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
              const SizedBox(height: 48),
              if (isLoading)
                const CircularProgressIndicator()
              else
                ElevatedButton.icon(
                  onPressed: hacerVibrar,
                  icon: const Icon(Icons.vibration),
                  label: const Text('Hacer Vibrar'),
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
