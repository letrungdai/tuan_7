import 'package:flutter/material.dart';
import 'db_helper.dart';
import 'task_model.dart';

class TaskViewModel extends ChangeNotifier {
  List<Task> _tasks = [];
  List<Task> get tasks => _tasks;

  // Lấy dữ liệu từ DB và báo cho UI cập nhật
  Future<void> loadTasks() async {
    _tasks = await DatabaseHelper.instance.getTasks();
    notifyListeners();
  }

  // Thêm task và load lại danh sách
  Future<void> addTask(String title, String desc) async {
    await DatabaseHelper.instance.insertTask(
      Task(title: title, description: desc),
    );
    await loadTasks();
  }
}
