import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Трекер привычек")),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. заголовок
              const Text(
                "Сегодняшние задачи",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              // 2. счетчик
              const CounterWidget(),
              const SizedBox(height: 20),

              // 3. список привычек
              Container(
                padding: const EdgeInsets.all(8),
                color: Colors.blue.shade50,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text("✓ Прочитать 10 страниц книги"),
                    Text("✓ Сделать зарядку"),
                    Text("x Выпить 2 литра воды"),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // 4. сообщение
              Container(
                padding: const EdgeInsets.all(8),
                color: Colors.green.shade100,
                child: const Text(
                  "Хороший результат.",
                  style: TextStyle(fontSize: 16),
                ),
              ),
              const SizedBox(height: 20),

              // 5. уведомления
              Row(
                children: [
                  const Text("Уведомления:"),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () {},
                    child: const Text("Вкл"),
                  ),
                  const SizedBox(width: 5),
                  ElevatedButton(
                    onPressed: () {},
                    child: const Text("Выкл"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// для счётчика
class CounterWidget extends StatefulWidget {
  const CounterWidget({super.key});

  @override
  State<CounterWidget> createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text("Выполнено: $count"),
        const SizedBox(width: 10),
        ElevatedButton(
          onPressed: () => setState(() => count++),
          child: const Text("Добавить"),
        ),
      ],
    );
  }
}
