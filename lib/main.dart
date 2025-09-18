import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String _selectedEmoji = "😀";
  double _emojiSize = 100; 

  final List<String> emojis = ["😀", "❤", "⭐", "🥳", "🎉"];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Smiley Face")),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  "Task 1: Basic Shapes",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(
                height: 200,
                child: CustomPaint(
                  painter: BasicShapesPainter(),
                  child: Container(),
                ),
              ),
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  "Task 2: Styled Shapes - Color Spectrum",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              Container(
                height: 100,
                width: double.infinity,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.red,
                      Colors.orange,
                      Colors.yellow,
                      Colors.green,
                      Colors.blue,
                      Colors.indigo,
                      Colors.purple
                    ],
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  "Task 3: Emoji Selection",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: DropdownButton<String>(
                  value: _selectedEmoji,
                  items: emojis
                      .map((emoji) => DropdownMenuItem(
                            value: emoji,
                            child: Text(
                              emoji,
                              style: const TextStyle(fontSize: 24),
                            ),
                          ))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedEmoji = value!;
                    });
                  },
                ),
              ),
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  "Adjust Emoji Size",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
              ),
              Slider(
                min: 50,
                max: 200,
                divisions: 15,
                value: _emojiSize,
                label: "${_emojiSize.round()}",
                onChanged: (value) {
                  setState(() {
                    _emojiSize = value;
                  });
                },
              ),
              Center(
                child: Text(
                  _selectedEmoji,
                  style: TextStyle(fontSize: _emojiSize),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BasicShapesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()..style = PaintingStyle.fill;
    paint.color = Colors.blue;
    canvas.drawCircle(const Offset(50, 100), 40, paint);
    paint.color = Colors.red;
    canvas.drawRect(const Rect.fromLTWH(120, 60, 80, 80), paint);
    paint.color = Colors.green;
    canvas.drawRect(const Rect.fromLTWH(230, 80, 100, 50), paint);
    paint.color = Colors.orange;
    final Path triangle = Path()
      ..moveTo(380, 140)
      ..lineTo(340, 60)
      ..lineTo(420, 60)
      ..close();
    canvas.drawPath(triangle, paint);
    paint.color = Colors.purple;
    canvas.drawArc(
      Rect.fromCircle(center: const Offset(500, 100), radius: 40),
      0,
      pi,
      true,
      paint,
    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
