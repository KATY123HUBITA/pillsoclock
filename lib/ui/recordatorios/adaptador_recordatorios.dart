import 'package:flutter/material.dart';
import '../../domain/recordatorio.dart';

class AdaptadorRecordatorios extends StatelessWidget {
  final List<Recordatorio> recordatorios;

  const AdaptadorRecordatorios({Key? key, required this.recordatorios})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (recordatorios.isEmpty) {
      return const Center(
        child: Text('No hay recordatorios registrados aún.'),
      );
    }

    return ListView.builder(
      itemCount: recordatorios.length,
      itemBuilder: (context, index) {
        final recordatorio = recordatorios[index];

        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          child: ListTile(
            leading: const Icon(Icons.alarm, color: Color(0xFF6C63FF)),
            title: Text(
              recordatorio.mensaje, // ✅ usa el mensaje del recordatorio
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              'Hora: ${recordatorio.hora.hour.toString().padLeft(2, '0')}:${recordatorio.hora.minute.toString().padLeft(2, '0')}',
            ),
            trailing: Icon(
              recordatorio.completado
                  ? Icons.check_circle
                  : Icons.access_time,
              color: recordatorio.completado ? Colors.green : Colors.orange,
            ),
          ),
        );
      },
    );
  }
}
