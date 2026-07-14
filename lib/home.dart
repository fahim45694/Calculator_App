import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('This is app bar')  ,
        centerTitle: true,
        backgroundColor: Colors.red,
      ),
      body: Text('This is body',
      style: TextStyle(
        fontSize: 30,
        color: Colors.deepPurple  ,


      ),

      ),


    );
  }
}

