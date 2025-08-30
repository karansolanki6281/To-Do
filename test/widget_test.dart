// This is a basic Flutter widget test for the To-Do app.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:to_do/main.dart';
import 'package:to_do/Data/task_model.dart';

void main() {
  group('To-Do App Tests', () {
    late Box<Task> mockTaskBox;

    setUpAll(() async {
      // Initialize Hive for testing
      await Hive.initFlutter();
      Hive.registerAdapter(TaskAdapter());
      mockTaskBox = await Hive.openBox<Task>('test_tasks');
    });

    tearDownAll(() async {
      await mockTaskBox.close();
      await Hive.deleteBoxFromDisk('test_tasks');
    });

    testWidgets('App loads with empty task list', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(MyApp(taskBox: mockTaskBox));
      await tester.pump();

      // Verify that the app shows "No tasks yet" message
      expect(find.text('No tasks yet'), findsOneWidget);
      expect(find.text('Task Manager'), findsOneWidget);
    });

    testWidgets('Add task functionality', (WidgetTester tester) async {

      await tester.pumpWidget(MyApp(taskBox: mockTaskBox));
      await tester.pump();

      // Tap the add button
      await tester.tap(find.byIcon(Icons.add));
      await tester.pump();

      // Verify that the add task dialog appears
      expect(find.text('Add Task'), findsOneWidget);
      expect(find.text('Enter task name'), findsOneWidget);
    });
  });
}
