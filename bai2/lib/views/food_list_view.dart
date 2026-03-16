import 'package:flutter/material.dart';

class FoodListView extends StatelessWidget {
  const FoodListView({super.key});

  @override
  Widget build(BuildContext context) {
    // Dữ liệu món ăn bám sát theo mẫu PDF của thầy Dương
    final List<Map<String, String>> foods = [
      {'name': 'Phở Bò', 'desc': 'Phở Bò Đặc Biệt', 'price': '65,000 VNĐ', 'img': 'https://images.unsplash.com/photo-1582878826629-29b7ad1cdc43?w=150'},
      {'name': 'Bún Chả', 'desc': 'Bún Chả Hà Nội', 'price': '55,000 VNĐ', 'img': 'https://images.unsplash.com/photo-1605650893043-41bb7c040660?w=150'},
      {'name': 'Cơm Tấm', 'desc': 'Cơm Tấm Sườn Bì Chả', 'price': '50,000 VNĐ', 'img': 'https://images.unsplash.com/photo-1626082927389-6cd097cdc6ec?w=150'},
      {'name': 'Bánh Mì', 'desc': 'Bánh Mì Thịt Nướng', 'price': '35,000 VNĐ', 'img': 'https://images.unsplash.com/photo-1509722747041-616f39b57569?w=150'},
      {'name': 'Gỏi Cuốn', 'desc': 'Gỏi Cuốn Tôm Thịt', 'price': '40,000 VNĐ', 'img': 'https://images.unsplash.com/photo-1556656736-218a58a741fa?w=150'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('DANH SÁCH MÓN ĂN', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blue[800],
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: foods.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  elevation: 2, // Tạo độ đổ bóng nhẹ cho Card
                  child: Row(
                    children: [
                      // Cột 1: Ảnh món ăn bo tròn
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(50), 
                          child: Image.network(
                            foods[index]['img']!,
                            width: 70,
                            height: 70,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      // Cột 2: Thông tin món ăn
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              foods[index]['name']!, 
                              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)
                            ),
                            Text(
                              foods[index]['desc']!, 
                              style: const TextStyle(color: Colors.black87)
                            ),
                            Text(
                              foods[index]['price']!, 
                              style: const TextStyle(color: Colors.teal, fontWeight: FontWeight.bold)
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                );
              },
            ),
          ),
          // Bắt buộc in MSSV dưới đáy màn hình
          Container(
            padding: const EdgeInsets.all(10),
            color: Colors.amber[100],
            width: double.infinity,
            alignment: Alignment.center,
            child: const Text(
              'SV: Bùi Đại Nghĩa - MSSV: 6451071050',
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red),
            ),
          )
        ],
      ),
    );
  }
}