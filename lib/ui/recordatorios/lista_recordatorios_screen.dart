import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/recordatorio.dart';
import 'adaptador_recordatorios.dart';

class ListaRecordatoriosScreen extends StatelessWidget {
  const ListaRecordatoriosScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final CollectionReference recordatoriosRef =
        FirebaseFirestore.instance.collection('recordatorios');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Recordatorios'),
        backgroundColor: const Color(0xFF6C63FF),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: recordatoriosRef.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Error al cargar datos'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data!.docs
              .map((doc) => Recordatorio.fromMap(doc.data() as Map<String, dynamic>))
              .toList();

          return AdaptadorRecordatorios(recordatorios: data);
        },
      ),
    );
  }
}
