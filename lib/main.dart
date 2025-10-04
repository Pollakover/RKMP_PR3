import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class TitleWidget extends StatelessWidget {
  final String text;
  const TitleWidget({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    );
  }
}


class CounterWidget extends StatefulWidget {
  const CounterWidget({super.key});

  @override
  State<CounterWidget> createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("Счётчик: $count"),
        ElevatedButton(
          onPressed: () => setState(() => count++),
          child: const Text("Увеличить"),
        ),
      ],
    );
  }
}


class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _index = 0;

  final List<Widget> pages = [
    const TitleWidget(text: "Главная"),
    const CounterWidget(),
    const Text("Поляков Алексей Михайлович, ИКБО-12-22"),
    const Text("Информация"),
    const Text("Настройки"),
  ];


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Практическая работа №3")),
        body: Center(child: pages[_index]),
        bottomNavigationBar: BottomNavigationBar(
          selectedItemColor: Colors.red,
          unselectedItemColor: Colors.black54,
          currentIndex: _index,
          onTap: (i) => setState(() => _index = i),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Главная'),
            BottomNavigationBarItem(icon: Icon(Icons.add), label: 'Добавить'),
            BottomNavigationBarItem(icon: Icon(Icons.account_circle), label: 'Аккаунт'),
            BottomNavigationBarItem(icon: Icon(Icons.info), label: 'Информация'),
            BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Настройки'),
          ],
        ),
      ),
    );
  }
}

