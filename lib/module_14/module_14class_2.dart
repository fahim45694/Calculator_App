import 'package:flutter/material.dart';

class ResPkg extends StatelessWidget {
  const ResPkg({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          children: [
            Container(
              height: 200,
              width: 200,
              color: Colors.red,
            ),
            Container(
              height: 300,
              width: 500,
              color: Colors.blue,
            ),
            Text('Hello test',
            style: TextStyle(
              fontSize: 25
            ),


            )
          ],
        ),
      ),
    );
  }
}
