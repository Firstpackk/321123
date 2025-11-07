import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Lab1UiScreen extends StatelessWidget {
  const Lab1UiScreen({super.key});

  void _onButtonPressed() {
    debugPrint('Button pressed from Lab 1 UI!');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Лабораторная работа №1'),
        backgroundColor: Colors.purple,
        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            onPressed: () {
              context.go('/');
            },
            tooltip: 'На главную',
          ),
        ],
      ),
      body: Column(
        children: [
          // Первый Container
          Container(
            width: double.infinity,
            height: 100,
            color: Colors.red,
            child: const Center(
              child: Text(
                'Верхний контейнер',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          
          // Row с тремя Text виджетами
          Container(
            margin: const EdgeInsets.symmetric(vertical: 20),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  'Текст 1',
                  style: TextStyle(fontSize: 16),
                ),
                Text(
                  'Текст 2',
                  style: TextStyle(fontSize: 16),
                ),
                Text(
                  'Текст 3',
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),
          
          // Expanded с Row и CircleAvatar
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.orange,
                    child: const Text(
                      'AV1',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  CircleAvatar(
                    radius: 60,
                    backgroundImage: NetworkImage(
                      'https://images.unsplash.com/photo-1541963463532-d68292c34b19?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=100&q=80',
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Второй Container
          Container(
            width: 200,
            height: 150,
            color: Colors.green,
            child: const Center(
              child: Text(
                'Нижний контейнер',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                ),
              ),
            ),
          ),
          
          // Кнопка для возврата к навигации
          Container(
            margin: const EdgeInsets.all(20),
            child: ElevatedButton(
              onPressed: () {
                context.go('/');
              },
              child: const Text('← Вернуться к навигации'),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _onButtonPressed,
        tooltip: 'Нажми меня',
        backgroundColor: Colors.purple,
        child: const Icon(Icons.add),
      ),
    );
  }
}