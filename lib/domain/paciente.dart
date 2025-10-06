// lib/domain/paciente.dart

class Paciente {
  String id;
  String nombre;
  String correo;
  String contrasena;

  Paciente({
    required this.id,
    required this.nombre,
    required this.correo,
    required this.contrasena,
  });

  // Convierte objeto a mapa (para guardar en Firebase)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'correo': correo,
      'contrasena': contrasena,
    };
  }

  // Crea un objeto Paciente desde un mapa (para leer desde Firebase)
  factory Paciente.fromMap(Map<String, dynamic> map) {
    return Paciente(
      id: map['id'] ?? '',
      nombre: map['nombre'] ?? '',
      correo: map['correo'] ?? '',
      contrasena: map['contrasena'] ?? '',
    );
  }
}
