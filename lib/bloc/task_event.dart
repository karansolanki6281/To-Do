import 'package:equatable/equatable.dart';
import '../Data/task_model.dart';

abstract class TaskEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadTasks extends TaskEvent {}

class AddTask extends TaskEvent {
  final String title;
  final String? description;
  final DateTime? dueDate;
  final Priority priority;
  final Category category;

  AddTask({
    required this.title,
    this.description,
    this.dueDate,
    this.priority = Priority.medium,
    this.category = Category.personal,
  });

  @override
  List<Object?> get props => [title, description, dueDate, priority, category];
}

class ToggleTask extends TaskEvent {
  final int index;
  ToggleTask(this.index);
}

class DeleteTask extends TaskEvent {
  final int index;
  DeleteTask(this.index);
}

class UpdateTask extends TaskEvent {
  final int index;
  final String? title;
  final String? description;
  final DateTime? dueDate;
  final Priority? priority;
  final Category? category;
  final bool? isCompleted;

  UpdateTask({
    required this.index,
    this.title,
    this.description,
    this.dueDate,
    this.priority,
    this.category,
    this.isCompleted,
  });

  @override
  List<Object?> get props => [index, title, description, dueDate, priority, category, isCompleted];
}
