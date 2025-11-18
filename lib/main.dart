import 'package:flutter/material.dart';

void main() {
  runApp(const Myapp());
}

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Flutter app",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: const Color.fromARGB(162, 203, 36, 36),
        ),
        body: SingleChildScrollView(
          child: Center(
            child: Column(
              children: [
                const SizedBox(height: 20),
                const _ImageLoader(),
                const SizedBox(height: 30),
                _SimpleForm(),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ImageLoader extends StatelessWidget {
  const _ImageLoader();

  @override
  Widget build(BuildContext context) {
    return Image.network(
      "https://i.pinimg.com/1200x/a9/4b/45/a94b45e1e8a894e7e7583ea44c55d001.jpg",
      width: 300,
      height: 300,
      fit: BoxFit.cover,
    );
  }
}

class _SimpleForm extends StatefulWidget {
  @override
  State<_SimpleForm> createState() => _SimpleFormState();
}

class _SimpleFormState extends State<_SimpleForm> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Nombre',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 15),
          TextField(
            controller: _emailController,
            decoration: const InputDecoration(
              labelText: 'Correo',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Hola ${_nameController.text}')),
              );
            },
            child: const Text('Enviar'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }
}
