import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as myhttp;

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
  late int userId;
  late int id;
  late String title;
  late bool completed;

  @override
  void initState() {
    userId = 0;
    id = 0;
    title = "";
    completed = false;
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("HTTP GET")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("USER ID : $userId", style: TextStyle(fontSize: 20)),
            Text("ID : $id", style: TextStyle(fontSize: 20)),
            Text("TITLE: $title", style: TextStyle(fontSize: 20)),
            Text("COMPLETED: $completed", style: TextStyle(fontSize: 20)),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                var res = await myhttp.get(
                  Uri.parse("https://jsonplaceholder.typicode.com/todos"),
                );

                if (res.statusCode == 200) {
                  // berhail get data
                  print("berhasil get data ${res.body}");
                  var data = jsonDecode(res.body);
                  setState(() {
                    userId = int.parse(data[0]["userId"].toString());
                    id = int.parse(data[0]["id"].toString());
                    title = data[0]["title"].toString();
                    completed = data[0]["userId"].toString() == true;
                  });
                } else {
                  setState(() {
                    print("ERROR : ${res.statusCode}");
                  });
                  // tidak berhasil get data
                }
              },
              child: Text("GetData"),
            ),
          ],
        ),
      ),
    );
  }
}
