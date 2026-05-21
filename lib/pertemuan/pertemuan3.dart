import 'package:flutter/material.dart';

class Pertemuan3Page extends StatelessWidget {
  const Pertemuan3Page({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pertemuan 3',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C63FF),
        ),
      ),
      home: const WidgetButtonPage(),
    );
  }
}

class WidgetButtonPage extends StatelessWidget {
  const WidgetButtonPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F4FF),

      appBar: AppBar(
        title: const Text('Pertemuan 3'),
        centerTitle: true,
        backgroundColor: const Color(0xFF6C63FF),
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.stretch,

          children: [

            // =====================
            // TEXT WIDGET
            // =====================

            const Text(
              'Contoh Widget Flutter',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A2E),
              ),
            ),

            const SizedBox(height: 20),

            // =====================
            // CONTAINER
            // =====================

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color:
                    const Color(0xFF6C63FF),

                borderRadius:
                    BorderRadius.circular(16),
              ),

              child: const Column(
                children: [

                  Icon(
                    Icons.flutter_dash,
                    color: Colors.white,
                    size: 60,
                  ),

                  SizedBox(height: 10),

                  Text(
                    'Belajar Widget Flutter',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight:
                          FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // =====================
            // BUTTON
            // =====================

            ElevatedButton.icon(
              onPressed: () {

                ScaffoldMessenger.of(context)
                    .showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Tombol Elevated ditekan',
                    ),
                  ),
                );
              },

              style: ElevatedButton.styleFrom(
                backgroundColor:
                    const Color(0xFF6C63FF),

                foregroundColor: Colors.white,

                padding:
                    const EdgeInsets.symmetric(
                  vertical: 16,
                ),

                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(14),
                ),
              ),

              icon: const Icon(Icons.touch_app),

              label: const Text(
                'Elevated Button',
              ),
            ),

            const SizedBox(height: 14),

            OutlinedButton.icon(
              onPressed: () {

                ScaffoldMessenger.of(context)
                    .showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Outlined Button ditekan',
                    ),
                  ),
                );
              },

              style:
                  OutlinedButton.styleFrom(
                foregroundColor:
                    const Color(0xFF6C63FF),

                side: const BorderSide(
                  color: Color(0xFF6C63FF),
                ),

                padding:
                    const EdgeInsets.symmetric(
                  vertical: 16,
                ),

                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(14),
                ),
              ),

              icon: const Icon(Icons.radio_button_checked),

              label: const Text(
                'Outlined Button',
              ),
            ),

            const SizedBox(height: 14),

            TextButton.icon(
              onPressed: () {

                ScaffoldMessenger.of(context)
                    .showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Text Button ditekan',
                    ),
                  ),
                );
              },

              icon: const Icon(
                Icons.text_fields,
              ),

              label: const Text(
                'Text Button',
              ),
            ),
          ],
        ),
      ),
    );
  }
}