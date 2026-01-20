import 'package:flutter/material.dart';

class Tasktracker extends StatefulWidget {
  const Tasktracker({super.key});

  @override
  State<Tasktracker> createState() => _TasktrackerState();
}

class _TasktrackerState extends State<Tasktracker> {
  List<Map<String, dynamic>> task = [];
  void ShowDialoguebox({int? index}) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        TextEditingController addTaskTEController = TextEditingController();
        if(index != null){

          // If editing, pre-fill the controller with the current title
          addTaskTEController.text = task[index]['title'];
        }
        return AlertDialog(
          title: Text(index == null ?'Add Task': 'Edit Task'),
          content: TextField(
            controller: addTaskTEController,
            decoration: InputDecoration(hintText: 'Enter Task here'),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                if (addTaskTEController.text.isNotEmpty) {
                  setState(() {
                    if(index == null){
                      task.add({
                        'title': addTaskTEController.text,
                        'completed': false,
                      });
                    }
                    else{
                      task[index]['title'] = addTaskTEController.text;
                    }

                  });
                }
                Navigator.of(context).pop();
              },
              child: Text('ADD'),
            ),
          ],
        );
      },
    );
  }

  int get activeTasks => task.where((t) => !t['completed']).length;
  int get completedTasks => task.where((t) => t['completed']).length;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: Text('Expense Tracker'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: ShowDialoguebox,
        child: Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  color: Colors.green,
                  child: Column(children: [Text('$activeTasks'), Text('Active Task')]),
                ),

                Container(
                  color: Colors.lightBlueAccent,
                  child: Column(children: [Text('$completedTasks'), Text('Complete Task')]),
                ),
              ],
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: task.length,
                itemBuilder: (context, index) {
                  final tasks = task[index];
                  return Card(
                    child: ListTile(
                        title: Text(tasks['title']),
                      leading: Checkbox(value: tasks['completed'], onChanged: (value){
                        setState(() {
                          tasks['completed'] = value!;
                        });
                      }),
                      trailing: IconButton(onPressed: ()=> ShowDialoguebox(index: index), icon: Icon(Icons.edit)),
                    
                    
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
