import 'package:flutter/material.dart';

class CheckCorrectAnswer extends StatelessWidget {
  const CheckCorrectAnswer({
    required this.text,
    this.color = Colors.lightGreen,
    super.key,
  });

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 13,
          color: Colors.white,
          backgroundColor: color,
        ),
      ),
    );
  }
}
