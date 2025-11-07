import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'third_screen.dart';

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Второй экран'),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Второй экран',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            
            // Возврат на главный экран
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('← Назад'),
            ),
            const SizedBox(height: 10),
            
            // Переход на третий экран
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ThirdScreen()),
                );
              },
              child: const Text('→ Третий экран'),
            ),
            const SizedBox(height: 10),
            
            // GoRouter на третий экран
            ElevatedButton(
              onPressed: () {
                context.push('/third');
              },
              child: const Text('GoRouter → Third'),
            ),
            
            // Переход к Lab 1 UI
            const SizedBox(height: 20),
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