import 'package:flutter/material.dart';
import 'package:tusky/features/add_task/presentation/screens/add_task_screen.dart';
import 'package:tusky/features/home/presentation/screens/home_screen.dart';
import 'package:tusky/features/view_task/presentation/screens/view_task_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      initialRoute: HomeScreen.path,
      routes: {
        HomeScreen.path: (context) => HomeScreen(),
        AddTaskScreen.path: (context) => AddTaskScreen(),
        ViewTaskScreen.path:(context) => ViewTaskScreen()
      },
    );
  }
}
