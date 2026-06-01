import 'package:flutter/material.dart';

void main() {
  runApp(Myapp());
}

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:PeliculasScreen() ,
    );
  }
}

class AsistenciaScreen extends StatefulWidget {
  const AsistenciaScreen({super.key});

  @override
  State<AsistenciaScreen> createState() => _AsistenciaScreenState();
}

class _AsistenciaScreenState extends State<AsistenciaScreen> {
  int asistentes = 0;

  void ingresarPersona() {
    setState(() {
      asistentes++;
    });
  }

  void salirPersona() {
    setState(() {
      if (asistentes > 0) {
        asistentes--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Control de Asistencia"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Evento de Tecnología 2026",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              Text(
                "Asistentes: $asistentes",
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: () {
                  ingresarPersona();
                },
                child: const Text("Ingresó persona"),
              ),

              const SizedBox(height: 15),

              ElevatedButton(
                onPressed: () {
                  salirPersona();
                },
                child: const Text("Salió persona"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ColorScreen extends StatefulWidget {
  const ColorScreen({super.key});

  @override
  State<ColorScreen> createState() => _ColorScreenState();
}

class _ColorScreenState extends State<ColorScreen> {
  Color colorFondo = Colors.white;

  void cambiarColor(Color nuevoColor) {
    setState(() {
      colorFondo = nuevoColor;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Selector de Color"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: colorFondo,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Selecciona un color de fondo",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: () {
                  cambiarColor(Colors.blue);
                },
                child: const Text("Azul"),
              ),

              const SizedBox(height: 10),

              ElevatedButton(
                onPressed: () {
                  cambiarColor(Colors.green);
                },
                child: const Text("Verde"),
              ),

              const SizedBox(height: 10),

              ElevatedButton(
                onPressed: () {
                  cambiarColor(Colors.orange);
                },
                child: const Text("Naranja"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TareasScreen extends StatefulWidget {
  const TareasScreen({super.key});

  @override
  State<TareasScreen> createState() => _TareasScreenState();
}

class _TareasScreenState extends State<TareasScreen> {
  final TextEditingController tareaController = TextEditingController();

  List<String> tareas = [];

  void agregarTarea() {
    if (tareaController.text.trim().isNotEmpty) {
      setState(() {
        tareas.add(tareaController.text);
        tareaController.clear();
      });
    }
  }

  @override
  void dispose() {
    tareaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Registro de Tareas"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            TextField(
              controller: tareaController,
              decoration: const InputDecoration(
                labelText: "Nueva tarea",
                prefixIcon: Icon(Icons.task),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: () {
                agregarTarea();
              },
              child: const Text("Agregar"),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: tareas.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      leading: const Icon(Icons.check_circle),
                      title: Text(tareas[index]),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TemperaturaScreen extends StatefulWidget {
  const TemperaturaScreen({super.key});

  @override
  State<TemperaturaScreen> createState() => _TemperaturaScreenState();
}

class _TemperaturaScreenState extends State<TemperaturaScreen> {
  int temperatura = 20;

  void aumentarTemperatura() {
    setState(() {
      temperatura++;
    });
  }

  void disminuirTemperatura() {
    setState(() {
      temperatura--;
    });
  }

  String obtenerEstado() {
    if (temperatura < 18) {
      return "Frío";
    } else if (temperatura <= 25) {
      return "Agradable";
    } else {
      return "Caluroso";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Simulador de Temperatura"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "$temperatura °C",
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              obtenerEstado(),
              style: const TextStyle(
                fontSize: 24,
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                aumentarTemperatura();
              },
              child: const Text("+"),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                disminuirTemperatura();
              },
              child: const Text("-"),
            ),
          ],
        ),
      ),
    );
  }
}

class PeliculasScreen extends StatefulWidget {
  const PeliculasScreen({super.key});

  @override
  State<PeliculasScreen> createState() => _PeliculasScreenState();
}

class _PeliculasScreenState extends State<PeliculasScreen> {
  List<Map<String, dynamic>> peliculas = [
    {"nombre": "Avatar", "favorito": false},
    {"nombre": "Interestelar", "favorito": false},
    {"nombre": "Titanic", "favorito": false},
    {"nombre": "Minecraft Movie", "favorito": false},
    {"nombre": "Deadpool", "favorito": false},
  ];

  void cambiarFavorito(int index) {
    setState(() {
      peliculas[index]["favorito"] = !peliculas[index]["favorito"];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Películas Favoritas"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: peliculas.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(peliculas[index]["nombre"]),
            trailing: IconButton(
              icon: Icon(
                peliculas[index]["favorito"]
                    ? Icons.favorite
                    : Icons.favorite_border,
                color: peliculas[index]["favorito"]
                    ? Colors.red
                    : Colors.grey,
              ),
              onPressed: () {
                cambiarFavorito(index);
              },
            ),
          );
        },
      ),
    );
  }
}