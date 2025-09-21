import 'package:bloc/bloc.dart';
import '../models/task.dart';

import 'package:shared_preferences/shared_preferences.dart';


class TaskCubit extends Cubit<List<Task>> {
  TaskCubit() : super([]) {
    loadTasks();
  }

  Future<void> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? tasksJson = prefs.getStringList('tasks');
    if (tasksJson != null) {
      final tasks = tasksJson.map((e) => Task.fromJson(e)).toList();
      emit(tasks);
    }
  }

  Future<void> saveTasks(List<Task> tasks) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> tasksJson = tasks.map((e) => e.toJson()).toList();
    await prefs.setStringList('tasks', tasksJson);
  }

  // void createTask(String title, String description) {
  //   emit([...state, Task(title: title, description: description)]);
  //   emit(updatedTasks);
  //   saveTasks(updatedTasks);
  // }

  void createTask(String title, String description) {
    final updatedTasks = [...state, Task(title: title, description: description)];
    emit(updatedTasks);
    saveTasks(updatedTasks);
  }

  void toggleTask(int index) {
    final tasks = [...state];
    tasks[index].isDone = !tasks[index].isDone;
    emit(tasks);
    saveTasks(tasks);
  }

  void deleteTask(int index) {
    final tasks = [...state];
    tasks.removeAt(index);
    emit(tasks);
    saveTasks(tasks);
  }
}
