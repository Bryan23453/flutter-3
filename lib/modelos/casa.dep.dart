

class Casadep {
  String id;
  String nombre;
  String numero_habitaciones;
  String numero_banos;
  String amenidades;
  String dirreccion;
  String cargos_servicio;
  String precio_noche;
  String isv;
  bool isdep=false;

  Casadep(
        { required this.id,
          required this.numero_habitaciones,
          required this.numero_banos,
          required this.dirreccion,
          required this.nombre,
          required this.amenidades,
          required this.cargos_servicio,
          required this.precio_noche,
          required this.isv,
          }
      );

  String fullName() {
    return "$nombre $dirreccion";
  }
}
