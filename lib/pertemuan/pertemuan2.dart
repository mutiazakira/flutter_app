import 'package:flutter/material.dart';

class Pertemuan2Page extends StatelessWidget {
  const Pertemuan2Page({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: Scaffold(
        appBar: AppBar(
          title: const Text('Pertemuan 2'),
          centerTitle: true,
          backgroundColor:
              const Color(0xFF6C63FF),
          foregroundColor: Colors.white,
        ),

        body: const Center(
          child: Text(
            'Hello World',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}