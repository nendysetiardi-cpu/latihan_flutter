import 'package:flutter/material.dart';

class List1 extends StatelessWidget {
  const List1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("latihan layout")),
      body: ListView(
        padding: const EdgeInsets.all(8),
        children: [
           ListTile(
            title: Text("Mawar"),
            subtitle: Text("Manager"),
            leading: Icon(Icons.person),
            hoverColor: Colors.amber,
          ),
        ],
      ),
    );
  }
}
