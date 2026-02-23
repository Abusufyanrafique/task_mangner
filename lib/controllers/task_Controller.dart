import 'dart:convert';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task_model.dart';

class TaskController extends GetxController {

  var tasks = <Task>[].obs;

  @override
  void onInit() {
    loadTasks();
    super.onInit();
  }

  // Load tasks from storage
  Future<void> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> storedTasks = prefs.getStringList("tasks") ?? [];

    tasks.value = storedTasks
        .map((task) => Task.fromJson(json.decode(task)))
        .toList();
  }

  // Save tasks to storage
  Future<void> saveTasks() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> storedTasks =
        tasks.map((task) => json.encode(task.toJson())).toList();

    await prefs.setStringList("tasks", storedTasks);
    print("Saved Data 👇");
  print(storedTasks);
  }

  // Add Task
  void addTask(String title) {
    if (title.trim().isEmpty) {
      // createdAt: DateTime.now();
      Get.snackbar("Error", "Task cannot be empty");
      return;
    }

    tasks.add(Task(title: title, isCompleted: false, createdAt: DateTime.now()));
    saveTasks();
  }

  // Delete Task
  void deleteTask(int index) {
    tasks.removeAt(index);
    saveTasks();
  }

  // Toggle Complete
  void toggleTask(int index) {
    tasks[index].isCompleted = !tasks[index].isCompleted;
    tasks.refresh();
    saveTasks();
  }

  // Edit Task
  void editTask(int index, String newTitle) {
    if (newTitle.trim().isEmpty) return;

    tasks[index].title = newTitle;
    tasks.refresh();
    saveTasks();
  }
}