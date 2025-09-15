import 'package:flutter/material.dart';
import 'package:quiz_app/button/answer_btn.dart';
import 'package:quiz_app/Data/quiz_answers.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({super.key, required this.onSelectAnswer});

  final void Function(String) onSelectAnswer;

  @override
  State<QuestionsScreen> createState() {
    return _QuestionsScreenState();
  }
}

class _QuestionsScreenState extends State<QuestionsScreen> {
  int counter = 0;

  //jump next question
  void answerQuestion(String selectedAnswer) {
    widget.onSelectAnswer(selectedAnswer);

    setState(() {
      counter++;
    });
  }

  @override
  Widget build(context) {
    final currentQuestion = questions[counter];

    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              currentQuestion.question,
              style: GoogleFonts.lato(color: Colors.white, fontSize: 20),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 20),

            //list of multiple answers buttons
            ...currentQuestion.getShuffledAnswer().map((item) {
              return AnswerBtn(
                onpress: () {
                  answerQuestion(item);
                },
                answer_txt: item,
              );
            }),
          ],
        ),
      ),
    );
  }
}
