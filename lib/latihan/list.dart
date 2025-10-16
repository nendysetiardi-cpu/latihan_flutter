import 'package:flutter/material.dart';

class Statel1 extends StatefulWidget {
  const Statel1 ({super.key});

  @override
  State<Statel1> createState() => _Statel1State();
}

class _Statel1State extends State<Statel1> {
int totalklik = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Latihan State"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Hasil dari klik"),
            Text(totalklik.toString(),style: TextStyle(fontSize: 
            28)),
          ]),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            totalklik += 1;
          });
          
          print(totalklik);
        },
        child: Icon(Icons.add),
        ),
    );
  }
}