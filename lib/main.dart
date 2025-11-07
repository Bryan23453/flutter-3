import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:s3/crear_persona.dart';
import 'package:s3/modelos/alumno.dart';
import 'package:s3/modelos/maestro.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: MyHomePage(title: 'Registro de Alumnos y Maestros'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Alumno> alumnos = [];
  List<Maestro> maestros = [];

  handleOnCreateAlumno(Alumno value) {
    setState(() {
      alumnos.add(value);
    });
  }

  handleOnCreateMaestro(Maestro value) {
    setState(() {
      maestros.add(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            title: Text(widget.title),
            bottom: const TabBar(
              tabs: [
                Tab(text: 'Casa'),
                Tab(text: 'Apartamentos'),
                Tab(text: 'Hotel'),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              AlumnosTab(
                alumnos: alumnos,
              ),
              MaestrosTab(
                maestros: maestros,
              ),
              MaestrosTab(
                maestros: maestros,
              ),
            ],
          ),
          drawer: MiDrawer(
            handleOnCreateAlumno: handleOnCreateAlumno,
            handleOnCreateMaestro: handleOnCreateMaestro,
          ),
          floatingActionButton: MiFAB(
            handleOnCreateAlumno: handleOnCreateAlumno,
            handleOnCreateMaestro: handleOnCreateMaestro,
          ),
        ),
      ),
    );
  }
}

class AlumnosTab extends StatelessWidget {
  final List<Alumno> alumnos;

  const AlumnosTab({super.key, required this.alumnos});

  Widget getAlumno(Alumno alumno) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child:
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Row(
            children: [
              ClipOval(
                child: CachedNetworkImage(
                  imageUrl: alumno.imagen,
                  width: 70.0,
                  height: 70.0,
                  placeholder: (context, url) =>
                      const CircularProgressIndicator(),
                ),
              ),
              const SizedBox(
                width: 20,
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    alumno.fullName(),
                    style: const TextStyle(
                        fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Text(alumno.telefono),
                  const SizedBox(
                    height: 5,
                  ),
                  Text(alumno.genero),
                ],
              ),
            ],
          ),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: alumnos.length,
        itemBuilder: (BuildContext context, int index) {
          Alumno temp = alumnos[index];
          return getAlumno(temp);
        });
  }
}

class MaestrosTab extends StatelessWidget {
  final List<Maestro> maestros;

  const MaestrosTab({super.key, required this.maestros});

  Widget getMaestro(Maestro maestro) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child:
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Row(
            children: [
              const CircleAvatar(
                child: Icon(Icons.person),
              ),
              const SizedBox(
                width: 20,
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    maestro.fullName(),
                    style: const TextStyle(
                        fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Text(maestro.correo),
                  const SizedBox(
                    height: 5,
                  ),
                  Text(maestro.telefono),
                ],
              ),
            ],
          ),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: maestros.length,
        itemBuilder: (BuildContext context, int index) {
          Maestro temp = maestros[index];
          return getMaestro(temp);
        });
  }
}


class MiDrawer extends StatelessWidget {
  final Function? handleOnCreateAlumno;
  final Function? handleOnCreateMaestro;

  const MiDrawer(
      {super.key, this.handleOnCreateAlumno, this.handleOnCreateMaestro});
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
           const DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.blue,
            ),
            child: Text('Creación de Perfil'),
          ),
          ListTile(
            leading: const Icon(Icons.person_2),
            title: const Text('Crear Alumno'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CrearPersonaForm(
                    isAlumno: true,
                    handleOnCreateAlumno: handleOnCreateAlumno,
                  ),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.person),
            
            title: const Text('Crear Maestro'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CrearPersonaForm(
                    isAlumno: false,
                    handleOnCreateMaestro: handleOnCreateMaestro,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class MiFAB extends StatelessWidget {
  final Function? handleOnCreateAlumno;
  final Function? handleOnCreateMaestro;
  const MiFAB(
      {super.key, this.handleOnCreateAlumno, this.handleOnCreateMaestro});

  @override
  Widget build(BuildContext context) {
    return SpeedDial(
      icon: Icons.add,
      buttonSize: const Size(50, 50),
      activeIcon: Icons.close,
      visible: true,
      children: [
        SpeedDialChild(
          child: const Icon(Icons.person),
          labelWidget: const Text(
            'Agregar Maestro',
            style: TextStyle(fontSize: 20),
          ),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => CrearPersonaForm(
                  isAlumno: false,
                  handleOnCreateMaestro: handleOnCreateMaestro,
                ),
              ),
            );
          },
        ),
        SpeedDialChild(
          child: const Icon(Icons.person_2),
          labelWidget: const Text(
            'Agregar Alumno',
            style: TextStyle(fontSize: 20),
          ),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => CrearPersonaForm(
                  isAlumno: true,
                  handleOnCreateAlumno: handleOnCreateAlumno,
                ),
              ),
            );
          },
        )
      ],
    );
  }
}