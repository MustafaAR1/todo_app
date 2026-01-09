import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/task.dart';
import '../repositories/i_todo_repository.dart';
import 'todo_state.dart';

class TodoCubit extends Cubit<TodoState> {
  final ITodoRepository _repository;

  TodoCubit(this._repository) : super(TodoInitial());

  Future<void> loadTasks() async {
    emit(TodoLoading());
    try {
      final tasks = await _repository.getTasks();
      emit(TodoLoaded(tasks));
    } catch (e) {
      emit(TodoError(e.toString()));
    }
  }

  Future<void> addTask(String title) async {
    if (title.trim().isEmpty) return;

    final task = Task(
      id: DateTime.now().toIso8601String(),
      title: title.trim(),
    );
    try {
      await _repository.addTask(task);
      final tasks = await _repository.getTasks();
      emit(TodoActionSuccess('Task added successfully'));
      emit(TodoLoaded(tasks));
    } catch (e) {
      emit(TodoError(e.toString()));
      final tasks = await _repository.getTasks();
      emit(TodoLoaded(tasks));
    }
  }

  Future<void> removeTask(String id) async {
    try {
      await _repository.removeTask(id);
      final tasks = await _repository.getTasks();
      emit(TodoActionSuccess('Task removed successfully'));
      emit(TodoLoaded(tasks));
    } catch (e) {
      emit(TodoError(e.toString()));
      final tasks = await _repository.getTasks();
      emit(TodoLoaded(tasks));
    }
  }
}
