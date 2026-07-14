import 'package:flutter/material.dart' hide GridView;
import 'package:location/test.dart';
import 'Button_Group.dart';
import 'Class_3.dart';
import 'Module10Class3.dart';
import 'Module11.dart';
import 'Module12_class3.dart';
import 'Module_12.dart';
import 'TravelHomeScreen.dart';
import 'class_2.dart';
import 'gridviewclass1.dart';
import 'Class_1.dart';
import 'module_14/Class_3.dart';
import 'module_14/class_1.dart';
import 'module_14/module_14class_2.dart';
import 'module_15/calculator.dart';
import 'module_15/class_1gritveiw.dart';
import 'module_15/class_2.dart';

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: Colors.red,

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)
          ),
          focusedBorder: OutlineInputBorder(
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide(color: Colors.deepOrange,width: 1.5)),

        ),
          textTheme: TextTheme(
          bodyLarge: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),
              titleMedium: TextStyle(fontSize: 16 )
      ),
         cardTheme: CardThemeData(
           shape: RoundedRectangleBorder(
             borderRadius: BorderRadius.circular(10)
           ),
           color: Colors.orange,

      )
      ),
      title: 'batch-12',
      home:   CalculatorAap(),
      // initialRoute: '/bottomNev',
      // routes: {
      //   '/home': (context) => TravelHomeScreen(),
        //   '/class':(context) => Alert(),
      //   'class2':(context) => class_1(),
      //   '/bottomNev':(context) => BottomNav(),
     //     },

    );
  }
}



