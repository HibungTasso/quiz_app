import 'package:flutter/material.dart';
import 'package:quiz_app/style/mytext.dart';
import 'package:quiz_app/style/checkCorrectAnswer.dart';

class QuestionsSummary extends StatelessWidget {
  const QuestionsSummary({required this.summaryData, super.key});

  final List<Map<String, Object>> summaryData;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 400,
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: summaryData.map((item) {
              return Padding(
                padding: const EdgeInsets.all(10),
                child: Row(
                  children: [
                    //ROW 1
                    //Index
                    // Mytext(
                    //   text: ((item['question_index'] as int) + 1).toString(),
                    // ),
                    item['user_answer'] == item['correct_answer']
                        ? CheckCorrectAnswer(
                            text: ((item['question_index'] as int) + 1)
                                .toString(),
                          )
                        : CheckCorrectAnswer(
                            text: ((item['question_index'] as int) + 1)
                                .toString(),
                            color: Colors.red,
                          ),
                    SizedBox(width: 40),

                    //ROW 2
                    //question and correct answer
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          //Question
                          Mytext(
                            text: (item['question']) as String,
                            fontSize: 18,
                          ),
                          SizedBox(height: 5),

                          //User Answer
                          Mytext(
                            text:
                                "Your answer:  ${(item['user_answer']) as String}",
                          ),

                          //Correct Answer
                          Mytext(
                            text:
                                'Correct answer: ${(item['correct_answer']) as String}',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
