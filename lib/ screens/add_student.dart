import 'package:flutter/material.dart';
import '../db_helper.dart';
import '../student_model.dart';

class AddStudent extends StatefulWidget {
  @override
  _AddStudentState createState() => _AddStudentState();
}

class _AddStudentState extends State<AddStudent> {
  final nameController = TextEditingController();
  final courseController = TextEditingController();
  DBHelper dbHelper = DBHelper();

  void saveStudent() async {
    if (nameController.text.isNotEmpty &&
        courseController.text.isNotEmpty) {
      await dbHelper.insertStudent(
        Student(
          name: nameController.text,
          course: courseController.text,
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Student")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: "Name"),
            ),
            TextField(
              controller: courseController,
              decoration: InputDecoration(labelText: "Course"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: saveStudent,
              child: Text("Save"),
            )
          ],
        ),
      ),
    );
  }
}