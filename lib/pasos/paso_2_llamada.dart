import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class Paso2Llamada extends StatefulWidget {
  const Paso2Llamada({super.key});

  @override
  State<Paso2Llamada> createState() => _Paso2LlamadaState();
}

class _Paso2LlamadaState extends State<Paso2Llamada> {
  String mensaje = 'Presiona el botón para hacer una llamada';
  bool isLoading = false;
  final String numeroTelefono = '+34 666 66 66 66';

  Future<void> hacerLlamada(String numeroTelefono) async {
    setState(() {
      isLoading = true;
      mensaje = 'Preparando llamada...';
    });

    try {
      // Crear URI con scheme 'tel'
      final Uri uri = Uri(
        scheme: 'tel',
        path: numeroTelefono.replaceAll(' ', ''),
      );

      // Verificar si se puede lanzar la URL
      bool puedeLanzar = await canLaunchUrl(uri);

      if (puedeLanzar) {
        setState(() {
          mensaje = 'Abriendo aplicación de teléfono...';
        });

        // Lanzar la aplicación de teléfono
        await launchUrl(uri);

        setState(() {
          mensaje = '✓ Llamada iniciada';
          isLoading = false;
        });
      } else {
        setState(() {
          mensaje = '❌ No se puede hacer llamadas en este dispositivo';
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
        title: const Text('Paso 2: Llamada Telefónica'),
        backgroundColor: Colors.green.withOpacity(0.3),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.phone,
                size: 80,
                color: Colors.green,
              ),
              const SizedBox(height: 32),
              Text(
                'Número: $numeroTelefono',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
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
                  onPressed: () => hacerLlamada(numeroTelefono),
                  icon: const Icon(Icons.phone),
                  label: const Text('Hacer Llamada'),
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
