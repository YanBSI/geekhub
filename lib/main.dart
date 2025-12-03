import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(GeekHubApp());
}

class GeekHubApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GeekHub',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        useMaterial3: true, // Interface responsiva e moderna 
      ),
      home: HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}