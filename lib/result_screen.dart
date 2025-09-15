import 'package:flutter/material.dart';
import 'package:quiz_app/Data/quiz_answers.dart';
import 'package:quiz_app/questions_summary.dart';
import 'package:quiz_app/style/mytext.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.choosenAnswers,
    required this.switchScreen,
  });

  final void Function() switchScreen;

  final List<String> choosenAnswers;
  //List<Map<String, Object>> summaryData;

  List<Map<String, Object>> getSummaryData() {
    final List<Map<String, Object>> summary = [];
    for (int i = 0; i < choosenAnswers.length; i++) {
      summary.add({
        'question_index': i,
        'question': questions[i].question,
        'correct_answer': questions[i].answers[0],
        'user_answer': choosenAnswers[i],
      });
    }
    return summary;
  }

  @override
  Widget build(BuildContext context) {
    final summaryData = getSummaryData();
    final int totalQuestions = questions.length;
    final int correctAnswers = summaryData.where((item) {
      return item['correct_answer'] == item['user_answer'];
    }).length;

    return Container(
      width: double.infinity,
      height: double.infinity,
      margin: EdgeInsets.all(40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          //Result
          Mytext(
            text:
                "You have answered $correctAnswers correct answers out of $totalQuestions Questions",
          ),
          SizedBox(height: 10),

          //Summary
          QuestionsSummary(summaryData: getSummaryData()),
          SizedBox(height: 20),

          //button
          OutlinedButton.icon(
            onPressed: () {
              switchScreen();
            },
            icon: const Icon(Icons.restart_alt),
            label: Text("Start Again"),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: Colors.lightGreen,
            ),
          ),
        ],
      ),
    );
  }
}
