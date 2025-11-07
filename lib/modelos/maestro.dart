class Maestro {
  String id;
  String nombre;
  String apellido;
  String correo;
  String telefono;
  String edad;

  Maestro(
      {required this.id,
      required this.apellido,
      required this.correo,
      required this.edad,
      required this.nombre,
      required this.telefono});

  String fullName() {
    return "$nombre $apellido";
  }
}
