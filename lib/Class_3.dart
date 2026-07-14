import 'package:flutter/material.dart';
class Alert extends StatelessWidget {
  const Alert({super.key});

  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.of(context).size;
    showAlertDialog(){

      showDialog(context: context, builder: (context){
        return AlertDialog(
          title: Text('this is title'),
          content: Text('Are you Sure'),
                actions: [
                TextButton(onPressed: (){
                  Navigator.pop(context);
                },child: Text('Cancle')),
                 ElevatedButton(onPressed: (){}, child: Text('Submit')) 
      ],
        );

      });
    }

    showAlertDialogwithIcon(){
      showDialog(context: context, builder: (context){
        return AlertDialog(
          title: Text('Installation block'),
          content: Column(
            children: [
              Row(
             children: [
              Icon(Icons.warning,color:Colors.red,size: 40,),
              SizedBox(width: 5,),
              Text('Warring')
            ],
              ),
              SizedBox(height: 10,),
              Text('This emoji is used prominently within social media platform BeReal',
        style: TextStyle(
        color:Colors.green
        ),

              ),

            ],
          ),

          actions: [
            TextButton(onPressed: (){
              Navigator.pop(context);
            },child: Text('Cancle')),
            ElevatedButton(onPressed: (){}, child: Text('Submit'))
          ],
        );

      });
    }
    showSimpleDialog(){
     showDialog(context: context, builder: (context)=>SimpleDialog(
       title: Text('Simple dialog'),
       children: [
         SimpleDialogOption(
           child: Text('Option-1'),

         ),
         SimpleDialogOption(
           child: TextField(),
         )

       ],
       
     ));

    }

    showBottomSheetAlert(){
      showModalBottomSheet(context: context, builder: (context)=>Container(
        child: Column(
          children: [
            Text('Chose option',
            style: TextStyle(
              fontSize: 18
            ),
            ),
              ListTile(
                title: Text('option-1'),
              ),
            ListTile(
              title: Text('option-1'),
            ),
            ListTile(
              title: Text('option-1'),
            ),
            ListTile(
              title: Text('option-1'),
            ),
          ],
        ),
      ));
    }
    showCustomDialog(){
      showDialog(context: context, builder: (context)=>Dialog(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRJo7n7XXByw40QwFnGILGMq2BxD55PkKl8yA&s'),
            SizedBox(height: 10,),
            Text('Custom Dialog'),
            ElevatedButton(onPressed: (){
              Navigator.pop(context);
              }, child: Text('Close'))
          ],
        ),
      ));
    }
    return Scaffold(
      appBar:AppBar(
        title: Text('Alert veiw'),
        backgroundColor: Colors.red,
      ),
      body: Center(
        child:SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                color: Colors.orange,
                width: 200,
                height: 200,
              ),
              SizedBox(height: 10,),
              Container(
                color: Colors.red,
                width: screenSize.width*0.5,
                height: screenSize.height*0.2,

              ),
              SizedBox(height: 10,),
              ElevatedButton(onPressed: (){
                showAlertDialog();

              }, child: Text('Alert Dialog')),
              ElevatedButton(onPressed: (){
                showSimpleDialog ();

              }, child: Text('Dialog with options')),
              ElevatedButton(onPressed: (){
                showBottomSheetAlert();

              }, child: Text('Buttom sheet')),
              ElevatedButton(onPressed: (){
                showCustomDialog();

              }, child: Text('Dialog')),
            ],
          ),
        ),
      ),
    );
  }
}

