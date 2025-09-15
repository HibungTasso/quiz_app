import 'package:flutter/material.dart';

class AnswerBtn extends StatelessWidget {
  final void Function() onpress;
  final String answer_txt;
  const AnswerBtn({required this.onpress, required this.answer_txt, super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onpress,
      style: ElevatedButton.styleFrom(
        //padding: EdgeInsets.symmetric(vertical: 10, horizontal: 50),
        foregroundColor: Colors.black,
        backgroundColor: Colors.white,
        textStyle: TextStyle(fontSize: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      child: Text(answer_txt),
    );
  }
}
