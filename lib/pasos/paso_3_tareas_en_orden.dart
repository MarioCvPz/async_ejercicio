import 'package:flutter/material.dart';

class Paso3TareasEnOrden extends StatefulWidget {
  const Paso3TareasEnOrden({super.key});

  @override
  State<Paso3TareasEnOrden> createState() => _Paso3TareasEnOrdenState();
}

class _Paso3TareasEnOrdenState extends State<Paso3TareasEnOrden> {
  List<String> pasos = [];
  bool isLoading = false;
  String estadoGeneral = 'Presiona el botón para preparar la receta';
  DateTime? inicioTiempo;
  DateTime? finTiempo;

  void _agregarPaso(String texto) {
    setState(() {
      pasos.add(texto);
    });
  }

  Future<void> prepararReceta() async {
    setState(() {
      pasos.clear();
      isLoading = true;
      estadoGeneral = 'Preparando receta...';
      inicioTiempo = DateTime.now();
    });

    try {
      // Paso 1: Calentar agua
      _agregarPaso('🔥 Calentando agua...');
      await Future.delayed(const Duration(seconds: 2));
      _agregarPaso('✓ Agua caliente');

      // Paso 2: Poner el café
      _agregarPaso('☕ Poniendo café en la taza...');
      await Future.delayed(const Duration(seconds: 1));
      _agregarPaso('✓ Café añadido');

      // Paso 3: Infusionar
      _agregarPaso('⏱️ Esperando a que infusione...');
      await Future.delayed(const Duration(seconds: 3));
      _agregarPaso('✓ ¡Café listo!');

      finTiempo = DateTime.now();
      final duracion = finTiempo!.difference(inicioTiempo!);

      setState(() {
        estadoGeneral = '✓ Receta completada en ${duracion.inSeconds} segundos';
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        estadoGeneral = '❌ Error: $e';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Paso 3: Tareas Secuenciales'),
        backgroundColor: Colors.green.withOpacity(0.3),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(
              Icons.coffee,
              size: 60,
              color: Colors.green,
            ),
            const SizedBox(height: 16),
            Text(
              estadoGeneral,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Expanded(
              child: pasos.isEmpty
                  ? const Center(
                      child: Text(
                        'Los pasos aparecerán aquí',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: pasos.length,
                      itemBuilder: (context, index) {
                        final paso = pasos[index];
                        final esCompletado = paso.startsWith('✓');
                        return Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          color: esCompletado
                              ? Colors.green.withOpacity(0.1)
                              : Colors.orange.withOpacity(0.1),
                          child: ListTile(
                            leading: Icon(
                              esCompletado
                                  ? Icons.check_circle
                                  : Icons.hourglass_empty,
                              color: esCompletado ? Colors.green : Colors.orange,
                            ),
                            title: Text(
                              paso,
                              style: TextStyle(
                                fontWeight: esCompletado
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: isLoading ? null : prepararReceta,
              icon: const Icon(Icons.restaurant_menu),
              label: const Text('Preparar Receta'),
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
