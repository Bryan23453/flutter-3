import 'dart:math';

import 'package:flutter/material.dart';
import 'package:s3/modelos/alumno.dart';
import 'package:s3/modelos/maestro.dart';

class CrearPersonaForm extends StatefulWidget {
  final bool isAlumno;
  final Function? handleOnCreateAlumno;
  final Function? handleOnCreateMaestro;

  const CrearPersonaForm(
      {super.key,
      required this.isAlumno,
      this.handleOnCreateAlumno,
      this.handleOnCreateMaestro});

  @override
  _CrearPersonaFormState createState() => _CrearPersonaFormState();
}

class _CrearPersonaFormState extends State<CrearPersonaForm> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _edadController = TextEditingController();
  final TextEditingController _correoController = TextEditingController();
  final TextEditingController _telefonoController = TextEditingController();
  final TextEditingController _cuentaController = TextEditingController();
  final TextEditingController _apellidoController = TextEditingController();
  final TextEditingController _carreraController = TextEditingController();
  final TextEditingController _idController = TextEditingController();
  List<String> imagenes = [
    'https://upload.wikimedia.org/wikipedia/commons/d/d3/Albert_Einstein_Head.jpg',
    'https://upload.wikimedia.org/wikipedia/commons/1/18/Mark_Zuckerberg_F8_2019_Keynote_%2832830578717%29_%28cropped%29.jpg',
    'https://imagenes.lainformacion.com/files/image_656_370/uploads/imagenes/2022/12/21/elon-musk-propietario-de-twitter.jpeg',
    'https://hips.hearstapps.com/hmg-prod/images/photo-of-elvis-presley-posed-studio-portrait-of-elvis-news-photo-84857388-1552512781.jpg?crop=0.794xw:1.00xh;0.0102xw,0&resize=640:*',
  ];
  List<String> opciones = <String>['Femenino', 'Masculino', 'Otro'];
  String genero = "";

  @override
  void initState() {
    super.initState();
    genero = opciones.first;
  }

  void _crearPersona() {
    final String cuenta = _cuentaController.text;
    final String nombre = _nombreController.text;
    final String apellido = _apellidoController.text;
    final String correo = _correoController.text;
    final String telefono = _telefonoController.text;
    final String edad = _edadController.text;
    final String carrera = _carreraController.text;
    final String imagen = imagenes[Random().nextInt(imagenes.length)];
    final String id = _idController.text;
    String modelo = widget.isAlumno ? 'alumno' : 'maestro';

    if (widget.isAlumno) {
      widget.handleOnCreateAlumno!(Alumno(
          cuenta: cuenta,
          apellido: apellido,
          correo: correo,
          edad: edad,
          nombre: nombre,
          carrera: carrera,
          imagen: imagen,
          telefono: telefono,
          genero: genero));
    } else {
      widget.handleOnCreateMaestro!(Maestro(
          id: id,
          apellido: apellido,
          correo: correo,
          edad: edad,
          nombre: nombre,
          telefono: telefono));
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.blue,
        elevation: 2,
        duration: const Duration(seconds: 3),
        content: Text('Se creó con éxito el $modelo: $nombre'),
      ),
    );

    _cuentaController.clear();
    _nombreController.clear();
    _apellidoController.clear();
    _edadController.clear();
    _correoController.clear();
    _telefonoController.clear();
    _carreraController.clear();
    _idController.clear();
  }

  @override
  Widget build(BuildContext context) {
    String modelo = widget.isAlumno ? 'Alumno' : 'Maestro';
    return Scaffold(
      appBar: AppBar(
        title: Text('Crear $modelo'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                widget.isAlumno
                    ? TextFormField(
                        controller: _cuentaController,
                        decoration: const InputDecoration(labelText: 'Cuenta'),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Por favor, ingrese el numero de cuenta';
                          }
                          return null;
                        },
                      )
                    : TextFormField(
                        controller: _idController,
                        decoration: const InputDecoration(labelText: 'DNI'),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Por favor, ingrese el DNI';
                          }
                          return null;
                        },
                      ),
                TextFormField(
                  controller: _nombreController,
                  decoration: const InputDecoration(labelText: 'Nombre'),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Por favor, ingrese el nombre';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: _apellidoController,
                  decoration: const InputDecoration(labelText: 'Apellido'),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Por favor, ingrese el apellido';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: _correoController,
                  decoration: const InputDecoration(labelText: 'Correo'),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    const pattern =
                        r"(?:[a-z0-9!#$%&'*+/=?^_`{|}~-]+(?:\.[a-z0-9!#$%&'"
                        r'*+/=?^_`{|}~-]+)*|"(?:[\x01-\x08\x0b\x0c\x0e-\x1f\x21\x23-\x5b\x5d-'
                        r'\x7f]|\\[\x01-\x09\x0b\x0c\x0e-\x7f])*")@(?:(?:[a-z0-9](?:[a-z0-9-]*'
                        r'[a-z0-9])?\.)+[a-z0-9](?:[a-z0-9-]*[a-z0-9])?|\[(?:(?:(2(5[0-5]|[0-4]'
                        r'[0-9])|1[0-9][0-9]|[1-9]?[0-9]))\.){3}(?:(2(5[0-5]|[0-4][0-9])|1[0-9]'
                        r'[0-9]|[1-9]?[0-9])|[a-z0-9-]*[a-z0-9]:(?:[\x01-\x08\x0b\x0c\x0e-\x1f\'
                        r'x21-\x5a\x53-\x7f]|\\[\x01-\x09\x0b\x0c\x0e-\x7f])+)\])';
                    final regex = RegExp(pattern);
                    if (value!.isEmpty) {
                      return 'Por favor, ingrese el correo';
                    } else if (!regex.hasMatch(value)) {
                      return 'Por favor, ingrese un correo valido';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: _telefonoController,
                  decoration: const InputDecoration(labelText: 'Teléfono'),
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Por favor, ingrese el teléfono';
                    } else if (value.length < 8) {
                      return 'Por favor, ingrese un teléfono valido';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: _edadController,
                  decoration: const InputDecoration(labelText: 'Edad'),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Por favor, ingrese la edad';
                    }
                    return null;
                  },
                ),
                !widget.isAlumno
                    ? Container()
                    : TextFormField(
                        controller: _carreraController,
                        decoration: const InputDecoration(labelText: 'Carrera'),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Por favor, ingrese la carrera';
                          }
                          return null;
                        },
                      ),
                !widget.isAlumno
                    ? Container()
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Genero',
                            style: TextStyle(color: Colors.black, fontSize: 16),
                          ),
                          DropdownButton<String>(
                            value: genero,
                            icon: const Icon(Icons.arrow_downward),
                            elevation: 16,
                            underline: Container(
                              height: 3,
                              color: Colors.blue[500],
                            ),
                            onChanged: (String? value) {
                              // se manda a llamar cuando el ususario selecciona una opcion.
                              setState(() {
                                genero = value!;
                              });
                            },
                            items: opciones
                                .map<DropdownMenuItem<String>>((String value) {
                              return DropdownMenuItem<String>(
                                value: value,
                                child: Text(value),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.bottomRight,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        _crearPersona();
                        Navigator.pop(context);
                      }
                    },
                    child: const Text('Crear'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
