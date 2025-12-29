import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:my_first_fluuter/models/user.dart';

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
  List<UserModel> allUser = [];

  late Future myFuture;

  Future getAllUsers() async {
    // await Future.delayed(Duration(seconds: 3));
    // allUser.clear();
    try {
      var res = await http.get(
        Uri.parse("https://rest-api-dummy.vercel.app/users"),
      );

      List data = (jsonDecode(res.body) as Map<String, dynamic>)["data"];
      data.forEach((item) {
        allUser.add(UserModel.fromJson(item));
      });
      print(allUser);
    } catch (e) {
      print("Terjadi keasalan");
      print(e.toString());
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    myFuture = getAllUsers();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Future Builder")),
      body: FutureBuilder(
        future: myFuture,
        builder: (context, snapshot) {
          print("test ${snapshot.connectionState == ConnectionState.waiting}");
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: Text("Loading..."));
          } else {
            return ListView.builder(
              itemCount: allUser.length,
              itemBuilder: (context, index) => ListTile(
                leading: CircleAvatar(backgroundColor: Colors.amber),
                title: Text(allUser[index].name),
                subtitle: Text(allUser[index].email),
              ),
            );
          }
        },
      ),
    );
  }
}
