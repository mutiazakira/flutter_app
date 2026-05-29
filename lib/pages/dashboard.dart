import 'package:flutter/material.dart';
import 'package:flutter_app/pertemuan/pertemuan1.dart';
import 'package:flutter_app/pertemuan/pertemuan2.dart';
import 'package:flutter_app/pertemuan/pertemuan3.dart';
import 'package:flutter_app/pertemuan/pertemuan4.dart';
import 'package:flutter_app/pertemuan/pertemuan5.dart';
import 'package:flutter_app/pertemuan/pertemuan6.dart';
import 'package:flutter_app/pertemuan/pertemuan7.dart';
import 'package:flutter_app/pertemuan/pertemuan8.dart';
import 'package:flutter_app/pertemuan/pertemuan9.dart';
import 'package:flutter_app/auth/auth_page.dart';

class DashboardPage extends StatelessWidget {
  DashboardPage({super.key});

  final List<Map<String, dynamic>> menuItems =  [
    {
      "title": "Pertemuan 1",
      "icon": Icons.emoji_people_rounded,
      "color": const Color.fromARGB(255, 3, 6, 65),
      "page": Pertemuan1Page(),
    },
    {
      "title": "Pertemuan 2",
      "icon": Icons.public_rounded,
      "color": const Color.fromARGB(255, 181, 217, 247),
      "page": Pertemuan2Page(),
    },
    {
      "title": "Pertemuan 3",
      "icon": Icons.dashboard_customize_rounded,
      "color": const Color.fromARGB(255, 246, 143, 143),
      "page": Pertemuan3Page(),
    },
    {
      "title": "Pertemuan 4",
      "icon": Icons.notification_important_rounded,
      "color": const Color.fromARGB(255, 244, 3, 3),
      "page": Pertemuan4Page(),
    },
    {
      "title": "Pertemuan 5",
      "icon": Icons.view_list_rounded,
      "color": const Color.fromARGB(255, 176, 239, 200),
      "page": ListviewPage(),
    },
    {
      "title": "Pertemuan 6",
      "icon": Icons.task_alt_rounded,
      "color": const Color.fromARGB(255, 5, 246, 9),
      "page": CheckboxPage(),
    },
    {
      "title": "Pertemuan 7",
      "icon": Icons.tune_rounded,
      "color": const Color.fromARGB(255, 247, 227, 199),
      "page": RadiobuttonPage(),
    },
    {
      "title": "Pertemuan 8",
      "icon": Icons.sync_alt_rounded,
      "color": const Color.fromARGB(255, 207, 88, 8),
      "page": AutocompleteSpinPage(),
    },
    {
      "title": "Pertemuan 9",
      "icon": Icons.calendar_month_rounded,
      "color": const Color.fromARGB(255, 230, 238, 164),
      "page": Pertemuan9Page(),
    },
    {
  "title": "Pertemuan 10",
  "icon": Icons.login_rounded,
  "color": Colors.blue,
  "page": const AuthPage(),
},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 185, 209, 240),
      appBar: AppBar(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(24),
          ),
        ),
        elevation: 0,
        title: const Text("Ini tuh Dashboard"),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 1,
        ),
        itemCount: menuItems.length,
        itemBuilder: (context, index) {
          final item = menuItems[index];
          return _buildMenuCard(
            context,
            title: item['title'],
            icon: item['icon'],
            color: item['color'],
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => item['page']),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildMenuCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      elevation: 5,
      shadowColor: Colors.black26,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: 40,
                  color: color,
                ),
              ),
              const SizedBox(height: 15),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}