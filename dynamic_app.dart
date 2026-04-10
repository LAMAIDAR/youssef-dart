import 'package:flutter/material.dart';

class DynamicApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    print("Parent Method Builed Called");
    return Scaffold(
      appBar: AppBar(title: Text("Dynamic App")),
      body: Center(child: MyText()),
    );
  }
}

class MyText extends StatefulWidget {
  const MyText({super.key});

  @override
  State<MyText> createState() => _MyTextState();
}

class _MyTextState extends State<MyText> {
  String message = "Bonjour";

  void sayBonsoir() {
    setState(() {
      message = "Bonsoir";
    });

    print("Message = $message");
  }

  @override
  Widget build(BuildContext context) {
    print("child Method Builed Called");
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(message, style: TextStyle(fontSize: 40)),
        ElevatedButton(onPressed: sayBonsoir, child: Text("Bonsoir")),
      ],
    );
  }
}
