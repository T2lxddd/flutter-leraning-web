import 'package:flutter/material.dart';
import 'service/service-api.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: const HomePage());
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int count = 0;
  String username = "";
  String password = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('DAy2')),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextField(
            decoration: const InputDecoration(
              labelText: 'Enter your name',
              border: OutlineInputBorder(),
            ),
            onChanged: (value) {
              setState(() {
                username = value;
              });
            },
          ),
          TextField(
            decoration: const InputDecoration(
              labelText: 'Enter your password',
              border: OutlineInputBorder(),
            ),
            obscureText: true,
            onChanged: (value) {
              setState(() {
                password = value;
              });
            },
          ),
          ElevatedButton(
            onPressed: () async {
              try {
                Map<dynamic, dynamic> token = await AuthService().login(
                  username,
                  password,
                );
                // ทำสิ่งที่ต้องการกับ token เช่น แสดง dialog หรือเก็บไว้
                print('Login success: $token');
              } catch (e) {
                // แจ้งเตือนผู้ใช้ถ้า login ไม่สำเร็จ
                print('Login failed: $e');
              }
            },
            child: const Text('Login'),
          ),
        ],
      ),
    );
  }
}
