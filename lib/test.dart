import 'package:flutter/material.dart';
class Test extends StatelessWidget {
  const Test({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Test view'),
        backgroundColor: Colors.black ,
      ),

      body: Center(
        child: Column(
          children: [
            Text('tast'),
            ElevatedButton(onPressed:(){
              Navigator.pop(context);

            }, child: Text('back'))
          ],
        ),
      ),


    );
  }
}
