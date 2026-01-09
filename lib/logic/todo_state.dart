import '../models/task.dart';

abstract class TodoState {}

class TodoInitial extends TodoState {}

class TodoLoading extends TodoState {}

class TodoLoaded extends TodoState {
  final List<Task> tasks;
  TodoLoaded(this.tasks);
}

class TodoError extends TodoState {
  final String message;
  TodoError(this.message);
}

class TodoActionSuccess extends TodoState {
  final String message;
  TodoActionSuccess(this.message);
}
