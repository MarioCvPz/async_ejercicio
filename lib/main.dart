import 'package:flutter/material.dart';
import 'pasos/paso_1_vibracion.dart';
import 'pasos/paso_2_llamada.dart';
import 'pasos/paso_3_tareas_en_orden.dart';
import 'pasos/paso_4_compartir.dart';
import 'pasos/paso_5_errores.dart';
import 'pasos/paso_6_abrir_en_paralelo.dart';
import 'pasos/paso_7_bateria.dart';
import 'pasos/paso_8_stream_bateria.dart';
import 'pasos/paso_9_dos_streams.dart';
import 'pasos/paso_10_panel.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ejercicio de Asincronía',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const MenuPrincipal(),
    );
  }
}

class MenuPrincipal extends StatelessWidget {
  const MenuPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    final pasos = [
      {'titulo': 'Paso 1: Vibración Simple', 'widget': const Paso1Vibracion(), 'nivel': 'Básico'},
      {'titulo': 'Paso 2: Hacer Llamadas', 'widget': const Paso2Llamada(), 'nivel': 'Básico'},
      {'titulo': 'Paso 3: Tareas en Orden', 'widget': const Paso3TareasEnOrden(), 'nivel': 'Básico'},
      {'titulo': 'Paso 4: Compartir Contenido', 'widget': const Paso4Compartir(), 'nivel': 'Intermedio'},
      {'titulo': 'Paso 5: Manejo de Errores', 'widget': const Paso5Errores(), 'nivel': 'Intermedio'},
      {'titulo': 'Paso 6: Ejecución Paralela', 'widget': const Paso6AbrirEnParalelo(), 'nivel': 'Intermedio'},
      {'titulo': 'Paso 7: Datos Reales del Dispositivo', 'widget': const Paso7Bateria(), 'nivel': 'Intermedio'},
      {'titulo': 'Paso 8: Stream de Batería', 'widget': const Paso8StreamBateria(), 'nivel': 'Avanzado'},
      {'titulo': 'Paso 9: Múltiples Streams', 'widget': const Paso9DosStreams(), 'nivel': 'Avanzado'},
      {'titulo': 'Paso 10: Panel de Control', 'widget': const Paso10Panel(), 'nivel': 'Avanzado'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('🎓 Ejercicio de Asincronía'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: pasos.length,
        itemBuilder: (context, index) {
          final paso = pasos[index];
          final nivel = paso['nivel'] as String;
          Color nivelColor;
          IconData nivelIcon;
          
          switch (nivel) {
            case 'Básico':
              nivelColor = Colors.green;
              nivelIcon = Icons.check_circle_outline;
              break;
            case 'Intermedio':
              nivelColor = Colors.orange;
              nivelIcon = Icons.star_outline;
              break;
            case 'Avanzado':
              nivelColor = Colors.red;
              nivelIcon = Icons.rocket_launch;
              break;
            default:
              nivelColor = Colors.grey;
              nivelIcon = Icons.help_outline;
          }

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: nivelColor.withOpacity(0.2),
                child: Icon(nivelIcon, color: nivelColor),
              ),
              title: Text(
                paso['titulo'] as String,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text('Nivel: $nivel'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => paso['widget'] as Widget,
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
