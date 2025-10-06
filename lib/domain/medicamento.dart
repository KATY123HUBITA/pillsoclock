// lib/domain/medicamento.dart

class Medicamento {
  String id;
  String nombre;
  String dosis;
  String frecuencia; // ejemplo: "Cada 8 horas"
  String notas;

  Medicamento({
    required this.id,
    required this.nombre,
    required this.dosis,
    required this.frecuencia,
    this.notas = '',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'dosis': dosis,
      'frecuencia': frecuencia,
      'notas': notas,
    };
  }

  factory Medicamento.fromMap(Map<String, dynamic> map) {
    return Medicamento(
      id: map['id'] ?? '',
      nombre: map['nombre'] ?? '',
      dosis: map['dosis'] ?? '',
      frecuencia: map['frecuencia'] ?? '',
      notas: map['notas'] ?? '',
    );
  }
}
