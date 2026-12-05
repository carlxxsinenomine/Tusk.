import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:tusky/features/add_task/presentation/screens/add_task_screen.dart';
import 'package:tusky/features/home/presentation/screens/home_screen.dart';
import 'package:tusky/features/view_task/presentation/screens/view_task_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: HomeScreen.path,
    routes: [
      GoRoute(
        path: HomeScreen.path,
        name: 'home',
        builder: (context, state) => const HomeScreen(),
        routes: [
          GoRoute(
            path: AddTaskScreen.path,
            name: 'add_task',
            builder: (context, state) => const AddTaskScreen(),
          ),
          GoRoute(
            path: "${ViewTaskScreen.path}/:taskID",
            name: 'view_task',
            builder: (context, state) =>
                ViewTaskScreen(taskID: state.pathParameters['taskID']!),
          ),
        ],
      ),
    ],
  );
});
