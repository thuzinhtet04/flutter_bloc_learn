import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_learn/add_todo_list_page.dart';
import 'package:flutter_bloc_learn/cubit/todo_cubit.dart';
import 'package:flutter_bloc_learn/todo_list_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TodoCubit(),
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        initialRoute: '/',
        routes: {
          '/': (_) => const TodoListPage(),
          '/add-todo': (_) => const AddTodoPage(),
        },
      ),
    );
  }
}
