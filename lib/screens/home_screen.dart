import 'package:flutter/material.dart';
import 'dart:math';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Color _backgroundColor = Colors.green;

  final random = Random();

  void _changeColor() {
    int first = random.nextInt(255);
    int second = random.nextInt(255);
    int third = random.nextInt(255);

    setState(() {
      _backgroundColor = Color.fromARGB(255, first, second, third);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: _backgroundColor,
        title: Text(
          'Change Background Color App',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      backgroundColor: _backgroundColor,
      body: Center(
        child: TextButton(
          onPressed: () {
            _changeColor();
          },
          style: TextButton.styleFrom(
            foregroundColor: Colors.white,
            // backgroundColor: Colors.white,
            textStyle: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          child: Text('Change Color'),
        ),
      ),
    );
  }
}
