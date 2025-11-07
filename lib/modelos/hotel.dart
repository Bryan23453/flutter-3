
class Casa {
  String id;
  String nombre;
  String numero_habitacion;
  String numero_camas;
  String detalles;
  String dirreccion;
  String cargos_servicio;
  String precio_noche;
  String isv;

  Casa(
        { required this.id,
          required this.numero_habitacion,
          required this.numero_camas,
          required this.dirreccion,
          required this.nombre,
          required this.detalles,
          required this.cargos_servicio,
          required this.precio_noche,
          required this.isv,
          }
      );

  String fullName() {
    return "$nombre $dirreccion";
  }
}
