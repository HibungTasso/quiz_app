import 'package:flutter/material.dart';

class Temptable extends StatelessWidget {
  const Temptable({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(50),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //Header
            Container(
              color: Colors.yellow,
              padding: EdgeInsets.all(5),
              child: Row(
                children: [
                  Expanded(child: Text("Sl. no.", textAlign: TextAlign.center)),
                  Expanded(child: Text("Name", textAlign: TextAlign.center)),
                  Expanded(child: Text("Age", textAlign: TextAlign.center)),
                ],
              ),
            ),
            Divider(thickness: 1),

            //Row 1
            Row(
              children: [
                Expanded(child: Text("1", textAlign: TextAlign.center)),
                Expanded(child: Text("Tasso", textAlign: TextAlign.center)),
                Expanded(child: Text("26", textAlign: TextAlign.center)),
              ],
            ),
            Divider(thickness: 1),

            //Row 2
            Row(
              children: [
                Expanded(child: Text("2", textAlign: TextAlign.center)),
                Expanded(child: Text("Salman", textAlign: TextAlign.center)),
                Expanded(child: Text("Akshay", textAlign: TextAlign.center)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
