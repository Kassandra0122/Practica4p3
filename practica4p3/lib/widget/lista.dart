import 'package:flutter/material.dart';
import 'package:practica4p3/widget/detalles.dart';
import 'dart:math';

class Lista extends StatefulWidget {
  const Lista({super.key});

  @override
  State<StatefulWidget> createState() {
    return Clase();
  }
}

class Item {
  final String clave;
  final String nombre;
  final String correo;
  Item(this.clave, this.nombre, this.correo);
}

class Clase extends State<Lista> {
  TextEditingController nombre = TextEditingController();
  TextEditingController correo = TextEditingController();
  List<Item> items = [];

  // Placeholder para evitar referencia a función no definida
  void _agregar() {
    setState(() {
      final String n = nombre.text;
      final String c = correo.text;
      int numero = Random().nextInt(100);
      if (n.isNotEmpty && c.isNotEmpty) {
        final String clave =
            numero.toString() + n.substring(0, 2).toUpperCase();
        debugPrint(clave);
        items.add(Item('Clave: $clave', n, 'Correo: $c'));
        nombre.clear();
        correo.clear();
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Faltan datos")));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Listas'),
        backgroundColor: const Color.fromARGB(255, 164, 16, 43),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: SizedBox(
          // Give the card a bounded height so Expanded inside the column works
          height: MediaQuery.of(context).size.height * 0.8,
          child: Card(
            elevation: 10,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                TextField(
                  controller: nombre,
                  decoration: InputDecoration(
                    labelText: 'Nombre',
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 10),
                TextField(
                  controller: correo,
                  decoration: InputDecoration(
                    labelText: 'Correo',
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: _agregar,
                  icon: Icon(Icons.add),
                  label: Text('Agregar'),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: items.length,
                    itemBuilder: (context, index) => Card(
                      child: ListTile(
                        leading: Icon(Icons.person),
                        title: Text(items[index].clave),
                        subtitle: Column(
                          children: [
                            Text(
                              items[index].nombre,
                              style: TextStyle(
                                fontFamily: "Arial",
                                fontSize: 20,
                              ),
                            ),
                            Text(items[index].correo),
                          ],
                        ),
                        trailing: Icon(Icons.arrow_back_ios),
                        onTap: () {
                          debugPrint(
                            items[index].clave +
                                items[index].nombre +
                                items[index].correo,
                          );
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Detalles(
                                clave: items[index].clave,
                                nombre: items[index].nombre,
                                correo: items[index].correo,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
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
