import '../models/task.dart';
import 'i_todo_repository.dart';

class TodoRepository implements ITodoRepository {
  final List<Task> _tasks = [];

  @override
  Future<List<Task>> getTasks() async {
    return List.unmodifiable(_tasks);
  }

  @override
  Future<void> addTask(Task task) async {
    if (_tasks.any((t) => t.title.toLowerCase() == task.title.toLowerCase())) {
      throw Exception('Task already exists');
    }
    _tasks.add(task);
  }

  @override
  Future<void> removeTask(String id) async {
    _tasks.removeWhere((t) => t.id == id);
  }
}
