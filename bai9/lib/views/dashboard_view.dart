import 'package:flutter/material.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              padding: const EdgeInsets.all(20),
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
              children: [
                _buildDashCard(Icons.person, Colors.blue, 'Profile'),
                _buildDashCard(Icons.message, Colors.green, 'Messages'),
                _buildDashCard(Icons.settings, Colors.orange, 'Settings'),
                _buildDashCard(Icons.notifications, Colors.purple, 'Notifications'),
              ],
            ),
          ),
          // Chống gian lận nè
          Container(
            padding: const EdgeInsets.all(15),
            color: Colors.amber[100],
            width: double.infinity,
            alignment: Alignment.center,
            child: const Text('SV: Bùi Đại Nghĩa - MSSV: 6451071050', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red, fontSize: 16)),
          )
        ],
      ),
    );
  }

  Widget _buildDashCard(IconData icon, Color color, String title) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 60, color: color),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}