import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/page2': (context) => const IncrementPage(),
        '/page3': (context) => const DecrementPage(),
      },
    );
  }
}

Color randomColor() {
  return Color.fromARGB(
    255,
    Random().nextInt(256),
    Random().nextInt(256),
    Random().nextInt(256),
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Halaman Utama')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/page2'),
              child: const Text('Ke Halaman 2 (Increment)'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/page3'),
              child: const Text('Ke Halaman 3 (Decrement)'),
            ),
          ],
        ),
      ),
    );
  }
}

class IncrementPage extends StatefulWidget {
  const IncrementPage({super.key});

  @override
  State<IncrementPage> createState() => _IncrementPageState();
}

class _IncrementPageState extends State<IncrementPage> {
  int number = 0;
  Color textColor = Colors.black;

  void updateNumber() {
    setState(() {
      number++;
      textColor = randomColor();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Halaman Increment')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$number',
              style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold, color: textColor),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: updateNumber,
              child: const Text('Tambah'),
            ),
          ],
        ),
      ),
    );
  }
}

class DecrementPage extends StatefulWidget {
  const DecrementPage({super.key});

  @override
  State<DecrementPage> createState() => _DecrementPageState();
}

class _DecrementPageState extends State<DecrementPage> {
  int number = 0;
  Color textColor = Colors.black;

  void updateNumber() {
    setState(() {
      number--;
      textColor = randomColor();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Halaman Decrement')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$number',
              style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold, color: textColor),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: updateNumber,
              child: const Text('Kurang'),
            ),
          ],
        ),
      ),
    );
  }
}
