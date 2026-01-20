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
        if (index != null) {
          // If editing, pre-fill the controller with the current title
          addTaskTEController.text = task[index]['title'];
        }
        return AlertDialog(
          title: Text(index == null ? 'Add Task' : 'Edit Task'),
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
                    if (index == null) {
                      task.add({
                        'title': addTaskTEController.text,
                        'completed': false,
                        'createdAt': DateTime.now(),
                      });
                    } else {
                      task[index]['title'] = addTaskTEController.text;
                      task[index]['createdAt'] = DateTime.now();
                    }
                  });
                }
                Navigator.of(context).pop();
              },
              child: Text(index == null ? 'ADD' : 'SAVE'),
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
        centerTitle: true,
        backgroundColor: Colors.pinkAccent,
        title: Text('Task Tracker'),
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
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [Text('$activeTasks'), Text('Active Task')],
                  ),
                ),

                Container(
                  color: Colors.lightBlueAccent,
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [Text('$completedTasks'), Text('Complete Task')],
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: task.length,
                itemBuilder: (context, index) {
                  final tasks = task[index];
                  return Dismissible(
                    //key: Key(tasks['title'] + index.toString()),
                    key: UniqueKey(),
                    direction: DismissDirection
                        .horizontal, // Allow both left and right swipes
                    background: Container(
                      color: Colors.green,
                      alignment: Alignment.centerRight,
                      padding: EdgeInsets.only(right: 20),

                      child: Icon(Icons.check, color: Colors.white),
                    ),
                    secondaryBackground: Container(
                      // For right swipe
                      color: Colors.red,
                      alignment: Alignment.centerLeft,
                      padding: EdgeInsets.only(left: 20),
                      child: Icon(Icons.delete, color: Colors.white),
                    ),

                    onDismissed: (direction) {
                      if (direction == DismissDirection.endToStart) {
                        final removedTask =
                            task[index]; // Store the task before removing (use 'task' list)
                        setState(() {
                          task.removeAt(index);
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Task Deleted'),
                            action: SnackBarAction(
                              label: 'Undo',
                              onPressed: () {
                                setState(() {
                                  task.insert(
                                    index,
                                    removedTask,
                                  ); // Restore the task
                                });
                              },
                            ),
                          ),
                        );
                      } else if (direction == DismissDirection.startToEnd) {
                        // Right swipe: Toggle complete
                        setState(() {
                          tasks['completed'] =
                              !tasks['completed']; // Toggle completion
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Task ${tasks['completed'] ? 'Completed' : 'Marked Incomplete'}',
                            ),
                          ),
                        );
                      }
                    },
                    child: Card(
                      child: ListTile(
                        title: Text(tasks['title']),
                        subtitle: Text(
                          'Created: ${tasks['createdAt'].toString().split(' ')[0]} ${tasks['createdAt'].toString().split(' ')[1].substring(0, 5)}', // Format date/time
                        ),
                        leading: Checkbox(
                          value: tasks['completed'],
                          onChanged: (value) {
                            setState(() {
                              tasks['completed'] = value!;
                            });
                          },
                        ),
                        trailing: IconButton(
                          onPressed: () => ShowDialoguebox(index: index),
                          icon: Icon(Icons.edit),
                        ),
                      ),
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
