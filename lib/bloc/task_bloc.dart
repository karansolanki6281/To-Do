import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import '../Data/task_model.dart';
import 'task_event.dart';
import 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final Box<Task> taskBox;

  TaskBloc(this.taskBox) : super(TaskState(taskBox.values.toList())) {
    on<LoadTasks>((event, emit) {
      emit(TaskState(taskBox.values.toList()));
    });

    on<AddTask>((event, emit) async {
      final task = Task(
        title: event.title,
        description: event.description,
        dueDate: event.dueDate,
        priority: event.priority,
        category: event.category,
      );
      await taskBox.add(task);
      emit(TaskState(taskBox.values.toList()));
    });

    on<UpdateTask>((event, emit) async {
      final task = taskBox.getAt(event.index);
      if (task != null) {
        if (event.title != null) task.title = event.title!;
        if (event.description != null) task.description = event.description!;
        if (event.dueDate != null) task.dueDate = event.dueDate!;
        if (event.priority != null) task.priority = event.priority!;
        if (event.category != null) task.category = event.category!;
        if (event.isCompleted != null) task.isCompleted = event.isCompleted!;
        await task.save();
      }
      emit(TaskState(taskBox.values.toList()));
    });

    on<ToggleTask>((event, emit) async {
      final task = taskBox.getAt(event.index);
      if (task != null) {
        task.isCompleted = !task.isCompleted;
        await task.save();
      }
      emit(TaskState(taskBox.values.toList()));
    });

    on<DeleteTask>((event, emit) async {
      await taskBox.deleteAt(event.index);
      emit(TaskState(taskBox.values.toList()));
    });
  }
}
