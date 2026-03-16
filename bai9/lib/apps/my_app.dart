import 'package:flutter/material.dart';
import '../views/dashboard_view.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài 9',
      // Anh đổi theme sang màu Teal cho tông xuyệt tông với cái AppBar của bài này
      theme: ThemeData(primarySwatch: Colors.teal), 
      home: const DashboardView(),
    );
  }
}