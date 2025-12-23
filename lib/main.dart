import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MyKisah());
}

// Stateless -> tampilan static -> tidak terjadi perubahan state pada screen
// Stateful -> tampilan yang bisa dynamic (terjadi perubahan state pada screen)

class MyKisah extends StatefulWidget {
  MyKisah({super.key});

  @override
  State<MyKisah> createState() => _MyKisahState();
}

class _MyKisahState extends State<MyKisah> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text('Counter APPS ', style: TextStyle(color: Colors.white)),
          centerTitle: true,
          backgroundColor: Colors.blue,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("$counter", style: TextStyle(fontSize: 50)),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      counter--;
                      print(counter);
                      setState(() {});
                    },
                    style: ButtonStyle(
                      shape: WidgetStatePropertyAll(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                        ),
                      ),
                      backgroundColor: WidgetStatePropertyAll(Colors.blue),
                    ),
                    child: Icon(Icons.remove, color: Colors.white),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      counter++;
                      print(counter);
                      setState(() {});
                    },
                    style: ButtonStyle(
                      shape: WidgetStatePropertyAll(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                        ),
                      ),
                      backgroundColor: WidgetStatePropertyAll(Colors.blue),
                    ),
                    child: Icon(Icons.add, color: Colors.white),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
