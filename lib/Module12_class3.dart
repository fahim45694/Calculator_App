import 'package:flutter/material.dart';
import 'package:location/TravelHomeScreen.dart';

import 'Class_3.dart';
import 'Module_12.dart';
class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  int _SelectedIndex = 0;
  List page = [
    TravelHomeScreen(),
    class_1(),
    Alert(),
  ];
  onTab(int index){
    print('test index $index');
    _SelectedIndex = index;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: page[_SelectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _SelectedIndex,
          onTap: onTab,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ]

      ),
    );
  }
}
