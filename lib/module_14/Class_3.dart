import 'package:flutter/material.dart';


class TodoApp extends StatefulWidget {
  const TodoApp({super.key});

  @override
  State<TodoApp> createState() => _TodoAppState();
}

class _TodoAppState extends State<TodoApp> {
  TextEditingController taskController = TextEditingController();
  List<String> tasks = [];
  addTask(){
    final task = taskController.text;
    if(task.isNotEmpty){
      setState(() {
        tasks.add(task);
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tobo app'),
        backgroundColor: Colors.blue,
      ),
    body: Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            children: [
              Expanded(child: TextField(
                controller: taskController,
                decoration: InputDecoration(
                  labelText: 'Enter Text'
                ),
              )),
              SizedBox(width: 8,),
              ElevatedButton(onPressed: (){}, child: Text('Add'))

            ],
          ),
        ),

        Expanded(
          child: ListView.builder(
            itemCount: tasks.length,
              itemBuilder: (context,index){
              return Card(
                child: ListTile(
                  title: Text('Exam on Monday'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                     IconButton(onPressed: (){}, icon: Icon(
                       Icons.edit,
                       color: Colors.red,
                     )),
                      IconButton(onPressed: (){}, icon: Icon(
                        Icons.edit,
                        color: Colors.red,
                      )),

                    ],
                  )
                ),
              );
          
              }
          
          ),
        )
      ],
    ),
    );
  }
}
