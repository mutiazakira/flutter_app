import 'package:flutter/material.dart';

class Pertemuan1Page extends StatelessWidget {
  const Pertemuan1Page({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: Scaffold(
        appBar: AppBar(
          title: const Text('Pertemuan 1'),
          centerTitle: true,
          backgroundColor:
              const Color(0xFF6C63FF),
          foregroundColor: Colors.white,
        ),

        body: const Center(
          child: Text(
            'Akuu mah pemulaaa...',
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