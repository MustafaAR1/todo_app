import '../models/task.dart';

abstract class ITodoRepository {
  Future<List<Task>> getTasks();
  Future<void> addTask(Task task);
  Future<void> removeTask(String id);
}
