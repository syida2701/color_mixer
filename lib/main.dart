import 'package:flutter/material.dart';
import 'color_circle.dart';
import 'color_value_changer.dart';

void main() {
  runApp(const ColorMixerApp());
}

class ColorMixerApp extends StatelessWidget {
  const ColorMixerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Color Mixer',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ColorMixerScreen(),
    );
  }
}

class ColorMixerScreen extends StatefulWidget {
  const ColorMixerScreen({super.key});

  @override
  State<ColorMixerScreen> createState() => _ColorMixerScreenState();
}

class _ColorMixerScreenState extends State<ColorMixerScreen> {
  int _red = 127;
  int _green = 127;
  int _blue = 127;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RGB Color Mixer'),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ColorCircle(red: _red, green: _green, blue: _blue),
          
          const SizedBox(height: 40),
          
          ColorValueChanger(
            label: 'Red',
            value: _red,
            activeColor: Colors.red,
            onChanged: (newValue) {
              setState(() {
                _red = newValue.toInt();
              });
            },
          ),
          
          ColorValueChanger(
            label: 'Green',
            value: _green,
            activeColor: Colors.green,
            onChanged: (newValue) {
              setState(() {
                _green = newValue.toInt();
              });
            },
          ),
          
          ColorValueChanger(
            label: 'Blue',
            value: _blue,
            activeColor: Colors.blue,
            onChanged: (newValue) {
              setState(() {
                _blue = newValue.toInt();
              });
            },
          ),
        ],
      ),
    );
  }
}