import 'package:flutter/material.dart';
import 'db_helper.dart';
import 'student_model.dart';
import ' screens/add_student.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  DBHelper dbHelper = DBHelper();
  List<Student> students = [];

  @override
  void initState() {
    super.initState();
    loadStudents();
  }

  void loadStudents() async {
    students = await dbHelper.getStudents();
    setState(() {});
  }

  void deleteStudent(int id) async {
    await dbHelper.deleteStudent(id);
    loadStudents();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Student Records")),
      body: ListView.builder(
        itemCount: students.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(students[index].name),
            subtitle: Text(students[index].course),
            trailing: IconButton(
              icon: Icon(Icons.delete),
              onPressed: () => deleteStudent(students[index].id!),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddStudent()),
          );
          loadStudents();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}