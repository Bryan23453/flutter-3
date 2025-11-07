class Alumno {
  String cuenta;
  String nombre;
  String apellido;
  String correo;
  String telefono;
  String edad;
  String carrera;
  String imagen;
  String genero;

  Alumno(
      {required this.cuenta,
      required this.apellido,
      required this.correo,
      required this.edad,
      required this.nombre,
      required this.carrera,
      required this.imagen,
      required this.telefono,
      required this.genero});

  String fullName() {
    return "$nombre $apellido";
  }
}
