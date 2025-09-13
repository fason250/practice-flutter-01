import 'package:flutter/material.dart';
import 'package:newapp/utils/my_button.dart';

class DialogBox extends StatelessWidget {
  final TextEditingController controller;
  VoidCallback onSave;
  VoidCallback onCancel;

  DialogBox({
    super.key,
    required this.controller,
    required this.onSave,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.yellow[200],
      content: Container(
        height: 140,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text("Add A New Task"),
            SizedBox(height: 10),
            TextField(
              controller: controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "e.g. Buy Groceries",
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  MyButton(onPressed: onSave, text: "Save"),
                  SizedBox(width: 10),
                  MyButton(onPressed: onCancel, text: "Cancel"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
