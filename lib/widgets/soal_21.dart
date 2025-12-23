import 'dart:math';

import 'package:flutter/material.dart';

class Soal21 extends StatelessWidget {
  Soal21({super.key});

  final List<dynamic> list = List.generate(100, (index) => index);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: FlutterLogo(size: 4),
        title: Text('Kisah ', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            onPressed: () {
              print("klik more");
            },
            icon: Icon(Icons.more_vert, color: Colors.white),
          ),
        ],
      ),
      body: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(width: 250, height: 250, color: Colors.purple),
            Container(width: 200, height: 200, color: Colors.amber),
            Container(width: 150, height: 150, color: Colors.blue),
            Container(width: 100, height: 100, color: Colors.red),
            Container(width: 50, height: 50, color: Colors.green),
          ],
        ),
      ),
    );
  }
}
