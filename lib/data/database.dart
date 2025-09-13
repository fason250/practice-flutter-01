import 'package:hive_flutter/hive_flutter.dart';

class TodoDatabase {
  List todos = [];

  final _myBox = Hive.box("mybox");

  //init data
  void createInitialData() {
    print("first time in app");
  }

  // load the data from db
  void loadData() {
    todos = _myBox.get("TODOS");
  }

  //update the database
  void updateDatabase() {
    _myBox.put("TODOS", todos);
  }
}
