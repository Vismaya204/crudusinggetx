import 'package:crudusinggetx/controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Crud extends StatelessWidget {
  Crud({super.key});

  final Studentcontroller controller = Get.put(Studentcontroller());

  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();

  void openStudentDialog({int? index}) {
    // Prefill for update
    if (index != null) {
      nameController.text = controller.studentlist[index].name;
      ageController.text = controller.studentlist[index].age.toString();
    } else {
      nameController.clear();
      ageController.clear();
    }

    Get.dialog(
      AlertDialog(
        title: Text(index == null ? "Add Student" : "Update Student"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: nameController,
              decoration: InputDecoration(
                hintText: "Name",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 15),
            TextFormField(
              controller: ageController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Age",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ],
        ),
        actions: [
          ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.green,foregroundColor: Colors.white),
            onPressed: () {
              if (nameController.text.isEmpty || ageController.text.isEmpty) {
                Get.snackbar("Error", "All fields are required");
                return;
              }

              final int age = int.tryParse(ageController.text) ?? 0;

              if (index == null) {
                controller.addstudent(nameController.text, age);
              } else {
                controller.updatestudent(index, nameController.text, age);
              }
              Get.back();
            },
            child: Text(index == null ? "Add" : "Update"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Center(
          child: const Text("CRUD", style: TextStyle(color: Colors.white)),
        ),
      ),
      floatingActionButton: FloatingActionButton(backgroundColor: Colors.blue,
        onPressed: () => openStudentDialog(),
        child: const Icon(Icons.add,color: Colors.white,),
      ),
      body: Obx(
        () => ListView.builder(
          itemCount: controller.studentlist.length,
          itemBuilder: (context, index) {
            final student = controller.studentlist[index];
            return Card(
              child: ListTile(
                title: Text(student.name),
                subtitle: Text("Age: ${student.age}"),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.green),
                      onPressed: () => openStudentDialog(index: index),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => controller.deleteStudent(index),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
