import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_app/Utils/app_text.dart';
import 'package:task_app/controllers/task_Controller.dart';
import 'package:task_app/ui/screens/widgets/delete_dialog.dart';

class HomeScreen extends StatelessWidget {

  final TaskController controller = Get.put(TaskController());
  final TextEditingController textController = TextEditingController();

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.grey[100],

      // ================= HEADER =================
      body: Column(
        children: [

          Container(
            padding: const EdgeInsets.only(
                top: 60, left: 20, right: 20, bottom: 25),

            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.deepPurple,
                  Colors.purpleAccent,
                ],
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(35),
                bottomRight: Radius.circular(35),
              ),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [

                Text(
                  AppText.appName,
                  style: TextStyle(
                      fontSize: 26,
                      color: Colors.white,
                      fontWeight: FontWeight.bold),
                ),

                SizedBox(height: 6),

                Text(
                  "Organize your daily tasks 🚀",
                  style: TextStyle(color: Colors.white70),
                )
              ],
            ),
          ),

          // ================= TASK LIST =================

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(15),

              child: Obx(() => controller.tasks.isEmpty
                  ? const Center(
                      child: Text(
                        "No Tasks Yet 🎯\nTap + to add task",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 18),
                      ),
                    )

                  : ListView.builder(
                      itemCount: controller.tasks.length,
                      itemBuilder: (context, index) {

                        final task = controller.tasks[index];

                        return Container(
                          margin: const EdgeInsets.only(bottom: 16),

                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(25),
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                blurRadius: 12,
                                color: Colors.black.withOpacity(0.06),
                                offset: const Offset(0, 6),
                              )
                            ],
                          ),

                          child: ListTile(
                            contentPadding: const EdgeInsets.all(15),

                            leading: Checkbox(
                              value: task.isCompleted,
                              onChanged: (_) =>
                                  controller.toggleTask(index),
                            ),

                            title:Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [

    Text(
      task.title,
      style: TextStyle(
        fontSize: 18,
        decoration: task.isCompleted
            ? TextDecoration.lineThrough
            : null,
      ),
    ),

    const SizedBox(height: 5),

    Text(
      "${task.createdAt.day}/${task.createdAt.month}/${task.createdAt.year}  "
      "${task.createdAt.hour}:${task.createdAt.minute.toString().padLeft(2, '0')}",
      style: const TextStyle(
        fontSize: 13,
        color: Colors.black,
      ),
    ),
  ],
),
                             
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [

                                IconButton(
                                  icon: const Icon(Icons.edit,
                                      color: Colors.deepPurple),
                                  onPressed: () {

                                    textController.text = task.title;

                                    Get.defaultDialog(
                                      title: AppText.editTask,
                                      content: TextField(
                                        controller: textController,
                                        decoration: const InputDecoration(
                                          hintText: AppText.editName,
                                        ),
                                      ),
                                      confirm: ElevatedButton(
                                        onPressed: () {
                                          controller.editTask(
                                              index,
                                              textController.text);
                                          Get.back();
                                        },
                                        child: const Text(AppText.save),
                                      ),
                                    );
                                  },
                                ),

                                IconButton(
                                  icon: const Icon(Icons.delete,
                                      color: Colors.redAccent),
                                  onPressed: (){
                                
                                    DeleteDialog.show(
                                    onConfirm: () {
                                    controller.deleteTask(index);
                                    },
  );
                                  }
                                  
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    )),
            ),
          )
        ],
      ),

      // ================= FLOATING BUTTON =================

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.deepPurple,
        icon: const Icon(Icons.add, color: Colors.white,),
        label:  Text(AppText.addTask,style: const TextStyle(color: Colors.white),),

        onPressed: () {

          Get.defaultDialog(
            title: AppText.newTask,

            content: TextField(
              controller: textController,
              decoration: const InputDecoration(
                hintText: AppText.enterName,
              ),
            ),

            confirm: ElevatedButton(
              onPressed: () {
                controller.addTask(textController.text);
                textController.clear();
                Get.back();
              },
              child: const Text(AppText.add),
            ),
          );
        },
      ),
    );
  }
}