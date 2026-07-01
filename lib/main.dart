import 'package:flutter/material.dart';
import 'views/redacteur_interface.dart';

void main() {
  runApp(MonApplication());
}

class MonApplication extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestion des rédacteurs',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: RedacteurInterface(),
    );
  }
}
