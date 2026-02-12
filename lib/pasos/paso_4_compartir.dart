import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

class Paso4Compartir extends StatefulWidget {
  const Paso4Compartir({super.key});

  @override
  State<Paso4Compartir> createState() => _Paso4CompartirState();
}

class _Paso4CompartirState extends State<Paso4Compartir> {
  String mensaje = 'Presiona el botón para compartir contenido';
  bool isLoading = false;

  Future<void> compartirContenido() async {
    setState(() {
      isLoading = true;
      mensaje = 'Abriendo diálogo de compartir...';
    });

    try {
      const String textoCompartir =
          '🎓 Estoy aprendiendo programación asincrónica en Flutter!\n\n'
          'Este ejercicio me está enseñando a trabajar con Futures, async/await y Streams.\n\n'
          '#Flutter #Dart #AsyncProgramming';

      // Compartir el contenido
      final ShareResult result = await Share.share(textoCompartir);

      // Verificar el resultado
      setState(() {
        isLoading = false;
        if (result.status == ShareResultStatus.success) {
          mensaje = '✓ Contenido compartido exitosamente';
        } else if (result.status == ShareResultStatus.dismissed) {
          mensaje = 'ℹ️ Compartir cancelado por el usuario';
        } else {
          mensaje = '❌ Error al compartir';
        }
      });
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
        title: const Text('Paso 4: Compartir en Redes Sociales'),
        backgroundColor: Colors.orange.withOpacity(0.3),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.share,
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
              const SizedBox(height: 48),
              if (isLoading)
                const CircularProgressIndicator()
              else
                ElevatedButton.icon(
                  onPressed: compartirContenido,
                  icon: const Icon(Icons.share),
                  label: const Text('Compartir Contenido'),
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
