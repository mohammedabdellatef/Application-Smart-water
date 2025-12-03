import 'package:flutter/material.dart';
import 'package:smart_water_application/screens/Login.dart';

void main() {
  runApp(Startup_app());
}

class Startup_app extends StatelessWidget {
  const Startup_app({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "e-commmen",
      debugShowCheckedModeBanner: false,

      home: Login(),
    );
  }
}
