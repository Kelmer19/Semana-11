import 'package:flutter/material.dart';

class Contacto {
  String nombre;
  String telefono;
  String email;

  Contacto({
    required this.nombre,
    required this.telefono,
    required this.email,
  });
}

class RegistroScreen extends StatefulWidget {
  const RegistroScreen({super.key});

  @override
  State<StatefulWidget> createState() => _RegistroScreenState();
}

class _RegistroScreenState extends State<RegistroScreen> {
  final List<Contacto> contactos = [
    Contacto(
      nombre: "Rambo Roky",
      telefono: "000000000",
      email: "rambo@gmail.com",
    ),
    Contacto(
      nombre: "Kelmer Olivares",
      telefono: "991822696",
      email: "kelmer01@gmail.com",
    ),
    Contacto(
      nombre: "Jennyfer Motta",
      telefono: "987654321",
      email: "jenni@gmail.com",
    ),
  ];

  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _telefonoController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  void _agregar() {
    if (_nombreController.text.trim().isEmpty ||
        _telefonoController.text.trim().isEmpty ||
        _emailController.text.trim().isEmpty)
      return;

    setState(() {
      contactos.add(
        Contacto(
          nombre: _nombreController.text.trim(),
          telefono: _telefonoController.text.trim(),
          email: _emailController.text.trim(),
        ),
      );

      _nombreController.clear();
      _telefonoController.clear();
      _emailController.clear();
    });
  }

  void _eliminar(int index) {
    setState(() {
      contactos.removeAt(index);
    });
  }

  void _editar() {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Gestión de contactos")),
      body: Column(
        children: [
          Text(
            "Listado de contactos",
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          SizedBox(height: 20),

          // Campos de registro
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                TextField(
                  controller: _nombreController,
                  decoration: InputDecoration(
                    labelText: "Nombre",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),
                  ),
                ),
                SizedBox(height: 10),
                TextField(
                  controller: _telefonoController,
                  decoration: InputDecoration(
                    labelText: "Teléfono",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.phone),
                  ),
                  keyboardType: TextInputType.phone,
                ),
                SizedBox(height: 10),
                TextField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    labelText: "email",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.email),
                  ),
                  keyboardType: TextInputType.emailAddress,
                ),
                SizedBox(height: 10),
                ElevatedButton(onPressed: _agregar, child: Text("Agregar")),
              ],
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: contactos.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Icon(Icons.person),
                  title: Text(contactos[index].nombre),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.phone, size: 13),
                          SizedBox(width: 5),
                          Text(contactos[index].telefono),
                        ],
                      ),
                      SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.email, size: 13),
                          SizedBox(width: 5),
                          Text(contactos[index].email),
                        ],
                      ),
                    ],
                  ),
                  isThreeLine: true,
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.edit, color: Colors.blue),
                        onPressed: () => _editar(),
                      ),
                      IconButton(
                        icon: Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _eliminar(index),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
