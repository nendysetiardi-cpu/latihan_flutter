import 'package:flutter/material.dart';

class List2 extends StatelessWidget {
  const List2({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> mhs = [
      {"nama": "Melati", "usia": 18},
      {"nama": "Anggrek", "usia": 15},
      {"nama": "Kamboja", "usia": 17},
      {"nama": "Lili", "usia": 19},
      {"nama": "Ujang", "usia": 16},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Latihan layout")),
      body: ListView.builder(
        itemCount: mhs.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              
              decoration: BoxDecoration(
                color: mhs[index]["usia"] <= 16
                    ? Colors.lightBlue
                    : Colors.cyanAccent,
              ),
              child: ListTile(
                title: Text(mhs[index]["nama"]),
                subtitle: Text(mhs[index]["usia"].toString()),
              ),
            ),
          );
        },
      ),
    );
  }
}
