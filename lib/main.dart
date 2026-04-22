import 'package:flutter/material.dart';
import 'package:mobile_app/screens/detail_profile.dart';
import 'package:mobile_app/screens/list_profile.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const ListProfile(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  final int step = 32;

  final TextEditingController _controller = TextEditingController();

  void _incrementCounter() {
    setState(() {
      _counter += step;
    });
  }

  void _decrementCounter() {
    setState(() {
      if (_counter - step < 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Counter tidak boleh negatif"),
          ),
        );
      } else {
        _counter -= step;
      }
    });
  }

  void _resetCounter() {
    setState(() {
      _counter = 0;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Counter direset ke 0"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Flutter Demo App"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'I Putu Pranata Ari Wiguna - 2415354032',
            ),
            const SizedBox(height: 10),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: _incrementCounter, child: Icon(Icons.add)),
                SizedBox(width: 8),
                ElevatedButton(onPressed: _decrementCounter, child: Icon(Icons.remove)),
                SizedBox(width: 8),
                ElevatedButton(onPressed: _resetCounter, child: Icon(Icons.refresh)),
              ],
            ),
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Masukkan nama",
                border: OutlineInputBorder(),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailProfile(name: _controller.text),
                  ),
                );
              },
              child: const Text("Go to Detail Profile"),
            ),
          ],
        ),
      ),

      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            heroTag: "increment",
            onPressed: _incrementCounter,
            child: const Icon(Icons.add),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: "decrement",
            onPressed: _decrementCounter,
            child: const Icon(Icons.remove),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: "reset",
            onPressed: _resetCounter,
            child: const Icon(Icons.refresh),
          ),
        ],
      ),
    );
  }
}