import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AgregarRecordatorioScreen extends StatefulWidget {
  const AgregarRecordatorioScreen({Key? key}) : super(key: key);

  @override
  State<AgregarRecordatorioScreen> createState() =>
      _AgregarRecordatorioScreenState();
}

class _AgregarRecordatorioScreenState extends State<AgregarRecordatorioScreen> {
  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _intervaloController = TextEditingController();

  Future<void> _guardarRecordatorio() async {
    final nombre = _nombreController.text.trim();
    final intervalo = _intervaloController.text.trim();

    if (nombre.isEmpty || intervalo.isEmpty) return;

    await FirebaseFirestore.instance.collection('recordatorios').add({
      'medicamento': nombre,
      'intervaloHoras': intervalo,
      'timestamp': FieldValue.serverTimestamp(),
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agregar Recordatorio'),
        backgroundColor: const Color(0xFF6C63FF),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _nombreController,
              decoration: const InputDecoration(labelText: 'Nombre del medicamento'),
            ),
            TextField(
              controller: _intervaloController,
              decoration: const InputDecoration(labelText: 'Cada cuántas horas'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _guardarRecordatorio,
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF6C63FF)),
              child: const Text('Guardar'),
            ),
          ],
        ),
      ),
    );
  }
}
