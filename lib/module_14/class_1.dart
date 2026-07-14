import 'package:flutter/material.dart';

class Res extends StatelessWidget {
  const Res({super.key});

  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.of(context).size;
   final bool isTablet = screenSize.width > 600;
    return Scaffold(
      appBar: AppBar(
        title: Text('Responsive'),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text('Fixed size'),
            SizedBox(height: 8,),
            Container(
              width: 150,
              height: 100,
              color: Colors.blue,
              child: Text('150*100'),

            ),
            
            Text('Aspect ratio'),
            SizedBox(height: 0,),
            AspectRatio(aspectRatio: 21/9,
            child:Container(
               color: Colors.red,
            )


            ),
            SizedBox(height: 8,),
            Container(
              color: Colors.purple,
              width: screenSize.width*0.3,
              height: screenSize.height*0.2,

            ),

            Text('This is text',
              style: TextStyle(
                fontSize: screenSize.width > 600 ? 32 : 18
              ),
              
                


            ),
            SizedBox(height: 10,),
            Text('Adaptive layout ${isTablet ? 'Tablet' : 'Mobile'}'
            ),
            Row(
              children: [
                Icon(Icons.phone,size:50,),
                Icon(Icons.tablet,size:50,),
                Icon(Icons.window_sharp,size:50,),
              ],
            )

          ],
        ),
      ),
    );
  }
}
