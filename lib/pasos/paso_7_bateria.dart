import 'package:flutter/material.dart';
import 'package:battery_plus/battery_plus.dart';

class Paso7Bateria extends StatefulWidget {
  const Paso7Bateria({super.key});

  @override
  State<Paso7Bateria> createState() => _Paso7BateriaState();
}

class _Paso7BateriaState extends State<Paso7Bateria> {
  final Battery _battery = Battery();
  int? nivelBateria;
  bool isLoading = false;
  String mensaje = 'Presiona el botón para leer el nivel de batería';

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

  Future<void> leerNivelBateria() async {
    setState(() {
      isLoading = true;
      mensaje = 'Leyendo nivel de batería...';
    });

    try {
      final nivel = await _battery.batteryLevel;
      setState(() {
        nivelBateria = nivel;
        mensaje = '✓ Nivel de batería leído';
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        mensaje = '❌ Error al leer la batería: $e';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Paso 7: Batería del Dispositivo'),
        backgroundColor: Colors.orange.withOpacity(0.3),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.battery_charging_full,
                size: 80,
                color: Colors.orange,
              ),
              const SizedBox(height: 32),
              if (nivelBateria != null) ...[
                SizedBox(
                  width: 200,
                  height: 200,
                  child: CircularProgressIndicator(
                    value: nivelBateria! / 100,
                    strokeWidth: 20,
                    backgroundColor: Colors.grey.shade300,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      _obtenerColor(nivelBateria!),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  '$nivelBateria%',
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: _obtenerColor(nivelBateria!),
                  ),
                ),
              ] else
                const SizedBox(
                  width: 200,
                  height: 200,
                  child: Icon(
                    Icons.battery_unknown,
                    size: 100,
                    color: Colors.grey,
                  ),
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
                  onPressed: leerNivelBateria,
                  icon: const Icon(Icons.battery_charging_full),
                  label: const Text('Leer Batería'),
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
