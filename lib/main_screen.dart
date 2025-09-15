import 'package:flutter/material.dart';

class MainScreen extends StatelessWidget {
  //Start quiz function
  final void Function() startQuiz;

  //Constructor
  const MainScreen(this.startQuiz, {super.key});

  @override
  Widget build(context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          //Image
          Image.asset('assets/images/quiz-logo.png', width: 300),
          SizedBox(height: 50),

          //text
          Text(
            "Basic Quiz App - by Tasso",
            style: TextStyle(
              color: Color.fromARGB(255, 255, 255, 255),
              fontSize: 20,
            ),
          ),
          SizedBox(height: 20),

          //button
          OutlinedButton.icon(
            onPressed: startQuiz,
            //style
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: Colors.lightGreen,
              padding: EdgeInsets.only(left: 35, right: 50),
              textStyle: TextStyle(fontSize: 20),
            ),
            icon: Icon(Icons.arrow_right_alt),
            label: Text("Start"),
          ),
        ],
      ),
    );
  }
}
