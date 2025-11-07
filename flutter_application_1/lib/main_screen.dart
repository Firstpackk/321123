import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Главный экран - Lab 2'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Лабораторная работа №2',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            const Text(
              'Навигация в Flutter',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
            const SizedBox(height: 40),
            
            ElevatedButton(
              onPressed: () {
                context.push('/second');
              },
              child: const Text('GoRouter → Second'),
            ),
            const SizedBox(height: 10),
            
            ElevatedButton(
              onPressed: () {
                context.push('/third');
              },
              child: const Text('GoRouter → Third'),
            ),
            const SizedBox(height: 10),
            
            ElevatedButton(
              onPressed: () {
                context.push('/lab1');
              },
              child: const Text('→ Перейти к Lab 1 UI'),
            ),
          ],
        ),
      ),
    );
  }
}