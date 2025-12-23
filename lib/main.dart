import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomePage());
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Snackbar", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                duration: Duration(seconds: 2),
                content: Text("Update profile success"),
                action: SnackBarAction(
                  label: "UNDO",
                  onPressed: () {
                    print("UNDO");
                  },
                ),
                margin: EdgeInsets.all(20),
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            );

            Future.delayed(Duration(seconds: 2), () {
              // Cek apakah snackbar masih aktif/belum ditutup user
              try {
                ScaffoldMessenger.of(context).hideCurrentSnackBar();
              } catch (e) {
                // jaga-jaga jika context sudah tidak valid (user pindah halaman)
              }
            });
          },
          child: Text("Show Snackbar"),
        ),
      ),
    );
  }
}
