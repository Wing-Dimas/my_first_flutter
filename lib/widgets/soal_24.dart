import 'dart:math';

import 'package:flutter/material.dart';

class Soal24 extends StatelessWidget {
  Soal24({super.key});

  final List<dynamic> list = List.generate(100, (index) => index);

  @override
  Widget build(BuildContext context) {
    return
*.ipr
*.iws
.idea/Scaffold(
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
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.only(top: 10),
            child: Row(
              children: [
                SizedBox(width: 10),
                ...List.generate(10, (index) {
                  var color = index % 2 == 0 ? Colors.blue : Colors.amber;
                  return Container(
                    width: 100,
                    height: 100,
                    color: color,
                    margin: EdgeInsets.only(right: 10),
                  );
                }),
              ],
            ),
          ),
          SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(20),
              itemCount: 5,
              itemBuilder: (context, index) {
                var color = index % 2 == 0 ? Colors.blue : Colors.amber;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(color: color, height: 150),
                      SizedBox(height: 20),
                      Text(
                        "Hello ${index + 1}",
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.w600,
                        ),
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
