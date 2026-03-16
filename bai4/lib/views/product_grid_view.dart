import 'package:flutter/material.dart';

class ProductGridView extends StatelessWidget {
  const ProductGridView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> products = [
      {'name': 'Giày Chạy Bộ Nam', 'price': '₫950,000', 'img': 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=300'},
      {'name': 'Áo Thun Tập Luyện', 'price': '₫320,000', 'img': 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=300'},
      {'name': 'Bóng Đá Thể Thao', 'price': '₫510,000', 'img': 'https://images.unsplash.com/photo-1614632537423-1e6c2e7e0aab?w=300'},
      {'name': 'Túi Thể Thao', 'price': '₫415,000', 'img': 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=300'},
      {'name': 'Mũ Lưỡi Trai', 'price': '₫185,000', 'img': 'https://images.unsplash.com/photo-1588850561407-ed78c282e89b?w=300'},
      {'name': 'Vớ Thể Thao Cao Cấp', 'price': '₫95,000', 'img': 'https://images.unsplash.com/photo-1586350977771-b3b0abd50c82?w=300'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cửa Hàng Thể Thao'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // 2 cột
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.75, // Tỷ lệ khung hình
              ),
              itemCount: products.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Image.network(products[index]['img']!, fit: BoxFit.contain),
                        ),
                      ),
                      Text(products[index]['name']!, style: const TextStyle(fontWeight: FontWeight.bold), textAlign: TextAlign.center),
                      Text(products[index]['price']!, style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 10),
                    ],
                  ),
                );
              },
            ),
          ),
          // Bắt buộc in MSSV
          Container(
            padding: const EdgeInsets.all(8),
            color: Colors.amber[100],
            width: double.infinity,
            alignment: Alignment.center,
            child: const Text('SV: Bùi Đại Nghĩa - MSSV: 6451071050', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
          )
        ],
      ),
    );
  }
}