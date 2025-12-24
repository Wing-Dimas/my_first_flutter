import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomePage());
  }
}

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Map<String, dynamic>> data = [
    {"judul": "Pilihan ke - 1", "data": 1},
    {"judul": "Pilihan ke - 2", "data": 2},
    {"judul": "Pilihan ke - 3", "data": 3},
  ];

  late int dataAwal;

  @override
  void initState() {
    super.initState();
    dataAwal = data[0]['data'];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dropdown")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: DropdownButton<int>(
            value: dataAwal,
            dropdownColor: Colors.brown,
            focusColor: Colors.amber,
            style: TextStyle(color: Colors.black),
            items: data
                .map(
                  (e) => DropdownMenuItem(
                    value: e['data'] as int,
                    child: Text(
                      "${e['judul']}",
                      style: TextStyle(fontSize: 20, color: Colors.black),
                    ),
                  ),
                )
                .toList(),
            onChanged: (val) {
              setState(() {
                dataAwal = val!;
              });
            },
          ),
        ),
      ),
    );
  }
}
