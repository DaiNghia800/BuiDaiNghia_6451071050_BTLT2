import 'package:flutter/material.dart';

class NewsView extends StatelessWidget {
  const NewsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('News', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildNewsCard(
              'https://images.unsplash.com/photo-1498050108023-c5249f4df085?w=500',
              'Article Title 1: Flutter is awesome!',
              'Learn about cross-platform development with the latest news on Flutter framework updates and community tutorials.',
            ),
            _buildNewsCard(
              'https://images.unsplash.com/photo-1509042239860-f550ce710b93?w=500',
              'Article Title 2: Local Coffee Shop Opens',
              'The cozy new cafe "The Daily Grind" offers local brews and a relaxing atmosphere for customers.',
            ),
            _buildNewsCard(
              'https://images.unsplash.com/photo-1518770660439-4636190af475?w=500',
              'Article Title 3: New Tech Gadgets',
              'Discover the newest smartphones, smartwatches, and innovative devices hitting the market this week.',
            ),
            const SizedBox(height: 20),
            // Yêu cầu bắt buộc: In MSSV
            Container(
              padding: const EdgeInsets.all(10),
              color: Colors.amber[100],
              child: const Text(
                'SV: Bùi Đại Nghĩa - MSSV: 6451071050',
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Hàm tạo Card để tái sử dụng code cho gọn
  Widget _buildNewsCard(String imgUrl, String title, String desc) {
    return Card(
      margin: const EdgeInsets.all(10),
      elevation: 3,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(imgUrl, height: 150, width: double.infinity, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(desc, style: const TextStyle(color: Colors.grey, fontSize: 14)),
              ],
            ),
          )
        ],
      ),
    );
  }
}