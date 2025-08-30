import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:to_do/Data/task_model.dart';
import 'bloc/task_bloc.dart';
import 'bloc/task_event.dart';
import 'pages/home_page.dart';
import 'theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(TaskAdapter());
  final taskBox = await Hive.openBox<Task>('tasks');

  runApp(MyApp(taskBox: taskBox));
}

class MyApp extends StatefulWidget {
  final Box<Task> taskBox;
  const MyApp({super.key, required this.taskBox});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDark = false;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TaskBloc(widget.taskBox)..add(LoadTasks()),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Task Manager',
        theme: isDark ? AppTheme.dark : AppTheme.light,
        home: Builder(
          builder: (context) => Scaffold(
            body: HomePage(key: null),
            floatingActionButton: FloatingActionButton(
              heroTag: "theme_toggle",
              mini: true,
              backgroundColor: isDark ? Colors.orange[400] : Colors.grey[700],
              foregroundColor: isDark ? Colors.black87 : Colors.white,
              child: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
              onPressed: () {
                setState(() {
                  isDark = !isDark;
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      isDark ? '🌙 Dark mode enabled' : '☀️ Light mode enabled',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    duration: const Duration(seconds: 1),
                    behavior: SnackBarBehavior.floating,
                    backgroundColor: isDark ? Colors.grey[800] : Colors.blue[600],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
