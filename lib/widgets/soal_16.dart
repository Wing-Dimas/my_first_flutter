import 'dart:math';

import 'package:flutter/material.dart';

class Soal16 extends StatelessWidget {
  Soal16({super.key});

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
      body: SingleChildScrollView(
        child: Column(
          spacing: 20,
          children: List.generate(10, (index) {
            var color = index % 2 == 0 ? Colors.blue : Colors.amber;
            return Container(
              color: color,
              width: 150,
              height: 150,
              child: Center(
                child: Text(
                  "Hello",
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
