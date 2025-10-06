// lib/domain/recordatorio.dart

class Recordatorio {
  String id;
  String medicamentoId;   // ID del medicamento asociado
  DateTime hora;          // Hora del recordatorio
  bool completado;        // Si ya tomó la pastilla
  String mensaje;         // Mensaje de notificación

  Recordatorio({
    required this.id,
    required this.medicamentoId,
    required this.hora,
    this.completado = false,
    this.mensaje = 'Es hora de tomar tu pastilla 💊',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'medicamentoId': medicamentoId,
      'hora': hora.toIso8601String(),
      'completado': completado,
      'mensaje': mensaje,
    };
  }

  factory Recordatorio.fromMap(Map<String, dynamic> map) {
    return Recordatorio(
      id: map['id'] ?? '',
      medicamentoId: map['medicamentoId'] ?? '',
      hora: DateTime.tryParse(map['hora'] ?? '') ?? DateTime.now(),
      completado: map['completado'] ?? false,
      mensaje: map['mensaje'] ?? 'Es hora de tomar tu pastilla 💊',
    );
  }
}
