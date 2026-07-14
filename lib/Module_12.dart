import 'package:flutter/material.dart';

import 'Module11.dart';
import 'TravelHomeScreen.dart';
import 'gridviewclass1.dart';

class class_1 extends StatelessWidget {
  const class_1({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Tab'),
          backgroundColor: Colors.teal,
          bottom: TabBar(
            tabs: [
              SizedBox(
                  width: 150,
                  child: Tab(icon: Icon(Icons.home), text: 'Home')),
              SizedBox(
                  width: 150,
                  child: Tab(icon: Icon(Icons.home), text: 'Fav')),
              SizedBox(
                  width: 150  ,
                  child: Tab(icon: Icon(Icons.home), text: 'Setting')),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Container(
            //   height: 200,
            //   color: Colors.red,
            //     child: Center(
            //       child: Text('Home',style: TextStyle(
            //            fontSize: 20,
            //             color: Colors.white
            //       ),),
            //     ),
            //
            // ),
            // Container(
            //   height: 200,
            //   color: Colors.black,
            //   child: Center(
            //     child: Text('Fev',style: TextStyle(
            //         fontSize: 20,
            //         color: Colors.white
            //     ),),
            //   ),
            //
            // ),
            // Container(
            //   height: 200,
            //   color: Colors.red,
            //   child: Center(
            //     child: Text('Setting',style: TextStyle(
            //         fontSize: 20,
            //         color: Colors.white
            //     ),),
            //   ),
            //
            // )
            TravelHomeScreen(),
            gridviewclass(),
            Module11(),
          ],
        ),
        drawer: Drawer(
          child: ListView(
            children: [
              DrawerHeader(child: Column(
                children: [
                 CircleAvatar(
                   radius:40,
                   backgroundImage: NetworkImage('https://lh3.googleusercontent.com/a/ACg8ocIsr8TAA8vZSPnag94r0Rpkiwox1YqjwPFGfrpfzYO4r9U6n5Q=s432-c-no'),
                 ) ,
                  SizedBox(height: 5,),
                  Text('Israfil Haque'),
                  Text('fahimkhan220099@gmail.com',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400
                  ),),



                ],
              )),
              ListTile(
                title: Text('Home'),
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>gridviewclass()));
                },
              ),
              Divider(),
              ListTile(
                title: Text('Item-1'),
              ),
              Divider(),
              ListTile(
                title: Text('Item-2'),
              ),
              Divider(),
              ListTile(
                title: Text('Item-3'),
              ),
              Divider(),
              ListTile(
                title: Text('Item-4'),
              ),
              Divider(),

            ],
          ),

        ),
      ),
    );
  }
}
