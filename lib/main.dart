import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// Root widget
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'State Management Exercise',
      home: CounterPage(),
    );
  }
}

class CounterPage extends StatefulWidget {
  @override
  _CounterPageState createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int counter = 0;

  final List<Color> colors = [
    Colors.white,
    Colors.red,
    Colors.green,
    Colors.blue,
    Colors.purple,
    Colors.black,
  ];

  Color currentColor = Colors.white;

  void _increment() {
    setState(() {
      counter++;
      currentColor = colors[counter % colors.length];
    });
  }

  bool isDark(Color color) {
    return color.computeLuminance() < 0.5;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: currentColor,
      appBar: AppBar(
        title: Text("Counter + Color Exercise"),
      ),
      body: Center(
        child: Text(
          'Count: $counter',
          style: TextStyle(
            fontSize: 24,
            color: isDark(currentColor) ? Colors.white : Colors.black,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _increment,
        child: Icon(Icons.add),
      ),
    );
  }
}