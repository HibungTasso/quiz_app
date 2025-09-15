import 'package:flutter/material.dart';
import 'package:quiz_app/Data/quiz_answers.dart';
import 'package:quiz_app/questions_screen.dart';
import 'main_screen.dart';
import 'package:quiz_app/result_screen.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  var activeScreen = 'main_screen';
  List<String> answers = [];

  //Start Quiz Button
  void switchScreen() {
    setState(() {
      answers = [];
      activeScreen = 'question_screen';
    });
  }

  //Store Answers
  void chooseAnswer(String answer) {
    answers.add(answer);

    if (answers.length == questions.length) {
      setState(() {
        //answers = []; //transfer to result screen
        activeScreen = 'result_screen';
      });
    }
  }

  @override
  Widget build(context) {
    Widget screenWidget = MainScreen(switchScreen);

    if (activeScreen == "question_screen") {
      screenWidget = QuestionsScreen(onSelectAnswer: chooseAnswer);
    } else if (activeScreen == "result_screen") {
      screenWidget = ResultScreen(
        choosenAnswers: answers,
        switchScreen: switchScreen,
      );
    }

    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: BoxDecoration(color: Colors.lightBlue),
          child: screenWidget,
        ),
      ),
    );
  }
}
