import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TodoScreen(),
    );
  }
}

class TodoScreen extends StatefulWidget {

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {

  TextEditingController taskController =
      TextEditingController();

  List<String> tasks = [];

  @override
  void initState() {
    super.initState();
    loadTasks();
  }

  // LOAD TASKS
  void loadTasks() async {

    SharedPreferences prefs =
        await SharedPreferences.getInstance();

    setState(() {
      tasks = prefs.getStringList('tasks') ?? [];
    });
  }

  // SAVE TASKS
  void saveTasks() async {

    SharedPreferences prefs =
        await SharedPreferences.getInstance();

    prefs.setStringList('tasks', tasks);
  }

  // ADD TASK
  void addTask() {

    if (taskController.text.isNotEmpty) {

      setState(() {
        tasks.add(taskController.text);
      });

      saveTasks();

      taskController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("To-Do List App"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),

        child: Column(

          children: [

            Row(

              children: [

                Expanded(
                  child: TextField(
                    controller: taskController,

                    decoration: InputDecoration(
                      hintText: "Enter Task",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),

                SizedBox(width: 10),

                ElevatedButton(
                  onPressed: addTask,
                  child: Text("Add"),
                ),
              ],
            ),

            SizedBox(height: 20),

            Expanded(

              child: ListView.builder(

                itemCount: tasks.length,

                itemBuilder: (context, index) {

                  return Card(

                    child: ListTile(
                      leading: Icon(Icons.task),
                      title: Text(tasks[index]),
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