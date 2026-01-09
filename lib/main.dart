import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'logic/todo_cubit.dart';
import 'repositories/todo_repository.dart';
import 'ui/todo_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (context) => TodoRepository(),
      child: BlocProvider(
        create: (context) =>
            TodoCubit(context.read<TodoRepository>())..loadTasks(),
        child: MaterialApp(
          title: 'To-Do App',
          theme: ThemeData(primarySwatch: Colors.indigo, useMaterial3: true),
          debugShowCheckedModeBanner: false,
          home: const TodoPage(),
        ),
      ),
    );
  }
}
