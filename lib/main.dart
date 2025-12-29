import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import "dart:convert";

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
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String data = "belum ada data";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("HTTP DELETE"),
        actions: [
          IconButton(
            onPressed: () async {
              var res = await http.get(
                Uri.parse("https://rest-api-dummy.vercel.app/users/1"),
              );
              Map<String, dynamic> body = jsonDecode(res.body)["data"];
              setState(() {
                data = "NAMA: ${body["name"]} ";
              });
            },
            icon: Icon(Icons.download),
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(10),
        children: [
          Text(data),
          ElevatedButton(
            onPressed: () async {
              var res = await http.delete(
                Uri.parse("https://rest-api-dummy.vercel.app/users/4"),
              );
              print(res.statusCode);
              // Map<String, dynamic> body = jsonDecode(res.body)["data"];
              if (res.statusCode == 200) {
                setState(() {
                  data = "Berhasil menghapus data ";
                });
              }
            },
            child: Text("DELETE"),
          ),
        ],
      ),
    );
  }
}
