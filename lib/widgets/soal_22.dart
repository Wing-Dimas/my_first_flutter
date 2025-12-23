import 'dart:math';

import 'package:flutter/material.dart';

class Soal22 extends StatelessWidget {
  Soal22({super.key});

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
        child: Container(
          width: 225,
          height: 225,
          decoration: BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.circular(225 / 2),
            border: Border.all(
              color: Colors.blue[900] ?? Colors.blue,
              width: 10,
            ),
            image: DecorationImage(
              image: NetworkImage("https://picsum.photos/id/777/200/300"),
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}
