import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Formulario Demo',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const FormularioPage(),
    );
  }
}

class FormularioPage extends StatefulWidget {
  const FormularioPage({super.key});

  @override
  State<FormularioPage> createState() => _FormularioPageState();
}

class _FormularioPageState extends State<FormularioPage> {
  final TextEditingController nombreController = TextEditingController();
  final TextEditingController edadController = TextEditingController();
  final TextEditingController correoController = TextEditingController();

  final AudioPlayer _audioPlayer = AudioPlayer();

  String nombre = "";
  String edad = "";
  String correo = "";

  Future<void> _playSong() async {
    await _audioPlayer.play(AssetSource("audio/mi_cancion.mp3"));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Formulario sencillo")),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Campo nombre
              TextField(
                controller: nombreController,
                decoration:
                    const InputDecoration(labelText: "Nombre completo"),
              ),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    nombre = nombreController.text;
                  });
                },
                child: const Text("Agregar Nombre"),
              ),

              // Campo edad
              TextField(
                controller: edadController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Edad"),
              ),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    edad = edadController.text;
                  });
                },
                child: const Text("Agregar Edad"),
              ),

              // Campo correo
              TextField(
                controller: correoController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                    labelText: "Correo electrónico"),
              ),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    correo = correoController.text;
                  });
                },
                child: const Text("Agregar Correo"),
              ),

              const SizedBox(height: 20),

              // Confirmar
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text("Información confirmada"),
                      content: Text(
                          "Nombre: $nombre\nEdad: $edad\nCorreo: $correo"),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text("OK"),
                        ),
                      ],
                    ),
                  );
                  _playSong();
                },
                child: const Text("Confirmar Información"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
