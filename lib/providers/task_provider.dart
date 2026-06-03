import 'package:flutter/foundation.dart';
import '../models/task_model.dart';
import '../services/storage_service.dart';
import '../services/notification_service.dart';

class TaskProvider extends ChangeNotifier {
  List<Task> _tasks = [];

  List<Task> get tasks => _tasks;

  List<Task> get todayTasks {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return _tasks
        .where((t) =>
    DateTime(t.dueDateTime.year, t.dueDateTime.month,
        t.dueDateTime.day) ==
        today)
        .toList()
      ..sort((a, b) => a.dueDateTime.compareTo(b.dueDateTime));
  }

  List<Task> get completedToday {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return _tasks
        .where((t) =>
    t.isCompleted &&
        t.completedAt != null &&
        DateTime(t.completedAt!.year, t.completedAt!.month,
            t.completedAt!.day) ==
            today)
        .toList();
  }

  List<Task> get previousDaysTasks {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return _tasks
        .where((t) =>
    DateTime(t.dueDateTime.year, t.dueDateTime.month,
        t.dueDateTime.day).isBefore(today))
        .toList()
      ..sort((a, b) => b.dueDateTime.compareTo(a.dueDateTime));
  }

  double get todayProgressPercentage {
    if (todayTasks.isEmpty) return 0;
    final completed = todayTasks.where((t) => t.isCompleted).length;
    return completed / todayTasks.length;
  }

  int get todayProgressCount {
    return todayTasks.where((t) => t.isCompleted).length;
  }

  int get todayTotalCount {
    return todayTasks.length;
  }

  Future<void> loadTasks() async {
    _tasks = await StorageService.getTasks();
    notifyListeners();
  }

  Future<void> addTask(Task task) async {
    _tasks.add(task);
    await StorageService.saveTasks(_tasks);

    // Schedule notification
    final settings = await StorageService.isNotificationEnabled();
    if (settings) {
      await NotificationService.scheduleNotification(
        id: task.id.hashCode,
        title: 'Task Reminder',
        body: task.title,
        scheduledTime: task.dueDateTime,
      );
    }

    notifyListeners();
  }

  Future<void> updateTask(Task updatedTask) async {
    final index = _tasks.indexWhere((t) => t.id == updatedTask.id);
    if (index != -1) {
      _tasks[index] = updatedTask;
      await StorageService.saveTasks(_tasks);

      // Update notification
      await NotificationService.cancelNotification(updatedTask.id.hashCode);
      final settings = await StorageService.isNotificationEnabled();
      if (settings && !updatedTask.isCompleted) {
        await NotificationService.scheduleNotification(
          id: updatedTask.id.hashCode,
          title: 'Task Reminder',
          body: updatedTask.title,
          scheduledTime: updatedTask.dueDateTime,
        );
      }

      notifyListeners();
    }
  }

  Future<void> toggleTaskCompletion(String taskId) async {
    final index = _tasks.indexWhere((t) => t.id == taskId);
    if (index != -1) {
      final task = _tasks[index];
      _tasks[index] = task.copyWith(
        isCompleted: !task.isCompleted,
        completedAt: !task.isCompleted ? DateTime.now() : null,
      );
      await StorageService.saveTasks(_tasks);

      // Cancel notification if completed
      if (_tasks[index].isCompleted) {
        await NotificationService.cancelNotification(taskId.hashCode);
      }

      notifyListeners();
    }
  }

  Future<void> deleteTask(String taskId) async {
    _tasks.removeWhere((t) => t.id == taskId);
    await StorageService.saveTasks(_tasks);
    await NotificationService.cancelNotification(taskId.hashCode);
    notifyListeners();
  }

  Future<void> clearAllTasks() async {
    for (final task in _tasks) {
      await NotificationService.cancelNotification(task.id.hashCode);
    }
    _tasks.clear();
    await StorageService.saveTasks(_tasks);
    notifyListeners();
  }
}
