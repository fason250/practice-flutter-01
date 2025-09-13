import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:newapp/data/database.dart';
import 'package:newapp/utils/dialog_box.dart';
import 'package:newapp/utils/todo_tiles.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _myBox = Hive.box("mybox");
  final _controller = TextEditingController();
  // list of db.todos
  TodoDatabase db = TodoDatabase();

  @override
  void initState() {
    if (_myBox.get("TODOS") == null) {
      db.createInitialData();
    } else {
      db.loadData();
    }
  }

  // hanfel change checkbox
  void handleChangeCheckbox(bool? value, int index) {
    setState(() {
      db.todos[index][1] = value;
    });
    db.updateDatabase();
  }

  // save new task
  void saveNewTask() {
    setState(() {
      db.todos.add([_controller.text, false]);
    });
    Navigator.of(context).pop();
    _controller.clear();
    db.updateDatabase();
  }

  //create a new task
  void createNewTask() {
    showDialog(
      context: context,
      builder: (context) {
        return DialogBox(
          controller: _controller,
          onSave: saveNewTask,
          onCancel: () {
            Navigator.of(context).pop();
            _controller.clear();
          },
        );
      },
    );
    db.updateDatabase();
  }

  // delete a task
  void removeTask(int index) {
    setState(() {
      db.todos.removeAt(index);
    });
    db.updateDatabase();
  }

  // complte a task
  void handleCompleteTask(int index) {
    setState(() {
      db.todos[index][1] = true;
    });
    db.updateDatabase();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[200],
      appBar: AppBar(
        backgroundColor: Colors.yellow,
        title: Text("To do"),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: createNewTask,
        child: Icon(Icons.add),
      ),
      body: db.todos.length > 0
          ? ListView.builder(
              itemCount: db.todos.length,
              itemBuilder: (context, index) {
                return TodoTile(
                  taskName: db.todos[index][0],
                  taskCompleted: db.todos[index][1],
                  onChanged: (value) => handleChangeCheckbox(value, index),
                  deleteTask: (context) => removeTask(index),
                  completeTask: (context) => handleCompleteTask(index),
                );
              },
            )
          : Expanded(
              child: Center(
                child: Text(
                  "No tasks added yet",
                  style: TextStyle(fontSize: 20),
                ),
              ),
            ),
    );
  }
}
