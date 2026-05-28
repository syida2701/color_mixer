import 'package:flutter/material.dart';

class ColorCircle extends StatelessWidget {
  final int red;
  final int green;
  final int blue;

  const ColorCircle({
    super.key,
    required this.red,
    required this.green,
    required this.blue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: 200,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Color.fromRGBO(red, green, blue, 1.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
    );
  }
}