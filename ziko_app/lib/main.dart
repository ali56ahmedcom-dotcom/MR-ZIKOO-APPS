import 'package:flutter/material.dart';

void main() {
  runApp(const ZikoLiveApp());
}

class ZikoLiveApp extends StatelessWidget {
  const ZikoLiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ZIKO LIVE',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF100B1D),
        primaryColor: const Color(0xFF8B5CF6),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B1230),
        title: const Text(
          'ZIKO LIVE',
          style: TextStyle(
            color: Color(0xFFB794FF),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.graphic_eq,
              size: 90,
              color: Color(0xFF9B6DFF),
            ),
            SizedBox(height: 20),
            Text(
              'أهلاً بيكم في ZIKO LIVE',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'عالم الغرف الصوتية والأصدقاء',
              style: TextStyle(
                fontSize: 16,
                color: Colors.white70,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
