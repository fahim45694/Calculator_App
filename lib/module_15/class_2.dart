import 'package:flutter/material.dart';

import 'class_1gritveiw.dart';
class LifeCycle extends StatefulWidget {
   LifeCycle({super.key}){
    print('1 Construcor');
  }

  @override
  State<LifeCycle> createState() => _LifeCycleState();
}

class _LifeCycleState extends State<LifeCycle> {
  void initState(){
    print('3 InitState');

    super.initState();
  }

  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
    print('didChangeDependencies called');
  }

  @override
  void dispose(){
    super.dispose();
  }
  void deactivete(){
    super.deactivate();
  }
  Widget build(BuildContext context) {
    return Scaffold(
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder:(context)=>StateClass()));
          }, child: Text('BTN-1')),
          ElevatedButton(onPressed: (){
            Navigator.pushReplacement(context, MaterialPageRoute(builder:(context)=>StateClass()));
          }, child: Text('BTN-2')),

        ],
      ),
    ),
    );
  }
}
