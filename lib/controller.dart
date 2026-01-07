import 'package:crudusinggetx/model.dart';
import 'package:get/get.dart';

class Studentcontroller extends GetxController {
  var studentlist = <Student>[].obs;

  // CREATE
  void addstudent(String name, int age) {
    studentlist.add(
      Student(
        id: studentlist.length + 1,
        name: name,
        age: age,
      ),
    );
  }

  // UPDATE ✅
  void updatestudent(int index, String name, int age) {
    studentlist[index].name = name;
    studentlist[index].age = age;
    studentlist.refresh();
  }

  // DELETE
  void deleteStudent(int index) {
    studentlist.removeAt(index);
  }
}
