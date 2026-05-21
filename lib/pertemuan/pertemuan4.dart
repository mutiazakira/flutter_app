import 'package:cherry_toast/cherry_toast.dart';
import 'package:cherry_toast/resources/arrays.dart';
import 'package:flutter/material.dart';

class Pertemuan4Page extends StatelessWidget {
  const Pertemuan4Page({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pertemuan 4',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C63FF),
        ),
      ),
      home: const AlertToastPage(),
    );
  }
}

class AlertToastPage extends StatelessWidget {
  const AlertToastPage({super.key});

  void _showAlert(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Row(
            children: [
              Icon(
                Icons.info_rounded,
                color: Color(0xFF6C63FF),
              ),
              SizedBox(width: 8),
              Text('Simple Alert'),
            ],
          ),
          content: const Text(
            'Ini contoh simple alert dialog di Flutter.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Tutup'),
            ),
          ],
        );
      },
    );
  }

  // =========================
  // CHERRY TOAST
  // =========================

  void _showCherryToast(BuildContext context) {
    CherryToast.success(
      title: const Text('Berhasil'),
      description: const Text(
        'Cherry Toast berhasil ditampilkan!',
      ),
      animationType: AnimationType.fromTop,
      autoDismiss: true,
    ).show(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F4FF),

      appBar: AppBar(
        title: const Text('Pertemuan 4'),
        centerTitle: true,
        backgroundColor: const Color(0xFF6C63FF),
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // =================
              // BUTTON ALERT
              // =================

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    _showAlert(context);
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

                  icon:
                      const Icon(Icons.warning_amber),

                  label: const Text(
                    'Tampilkan Alert Dialog',
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // =================
              // BUTTON TOAST
              // =================

              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    _showCherryToast(context);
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

                  icon: const Icon(
                    Icons.notifications_active,
                  ),

                  label: const Text(
                    'Tampilkan Cherry Toast',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}