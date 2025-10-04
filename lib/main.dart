import 'package:flutter/material.dart';
import 'package:pr_3/widgets/counter.dart';
import 'package:pr_3/main.dart';
import 'package:pr_3/widgets/main_page.dart';
import 'package:pr_3/widgets/user_info.dart';
import 'package:pr_3/widgets/settings.dart';
import 'package:pr_3/widgets/info.dart';

void main() {
  runApp(const MyApp());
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
    const UserInfoWidget(),
    const InfoWidget(),
    const SettingsWidget(),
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

