import 'package:flutter/material.dart';

class Module10class extends StatelessWidget {
  const Module10class({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('class 3 '),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
      ),
      body: Column(
        children: [
         Image.network('https://img.freepik.com/premium-vector/facebook-vector-social-media-icon_1073073-2139.jpg?semt=ais_hybrid&w=740&q=80',

           width: 250,

         )

        ],
      ),
    );
  }
}
