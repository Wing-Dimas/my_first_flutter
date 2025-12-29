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
  TextEditingController nameC = TextEditingController();
  TextEditingController emailC = TextEditingController();
  TextEditingController ageC = TextEditingController();
  TextEditingController cityC = TextEditingController();

  late String hasilReposponse = "Belum ada data";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("HTTP GET")),
      body: ListView(
        padding: EdgeInsets.all(10),
        children: [
          TextField(
            controller: nameC,
            autocorrect: false,
            keyboardType: TextInputType.text,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: "name",
            ),
          ),
          SizedBox(height: 10),
          TextField(
            controller: emailC,
            autocorrect: false,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: "email",
            ),
          ),
          SizedBox(height: 10),
          TextField(
            controller: ageC,
            autocorrect: false,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: "age",
            ),
          ),
          SizedBox(height: 10),
          TextField(
            controller: cityC,
            autocorrect: false,
            keyboardType: TextInputType.text,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: "city",
            ),
          ),
          SizedBox(height: 15),
          ElevatedButton(
            onPressed: () async {
              var res = await http.put(
                Uri.parse("https://rest-api-dummy.vercel.app/users/1"),
                headers: {
                  "Content-Type":
                      "application/json", // Wajib jika mengirim JSON
                },
                body: jsonEncode({
                  "name": nameC.text,
                  "email": emailC.text,
                  "age": int.parse(ageC.text),
                  "city": cityC.text,
                }),
              );

              Map<String, dynamic> data =
                  jsonDecode(res.body) as Map<String, dynamic>;

              setState(() {
                hasilReposponse = "${data["data"]["name"]}";
              });
            },
            child: Text("Submit"),
          ),
          Divider(color: Colors.black),
          SizedBox(height: 10),
          Text(hasilReposponse),
        ],
      ),
    );
  }
}
