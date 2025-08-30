import 'package:hive/hive.dart';
import 'package:flutter/material.dart';

part 'task_model.g.dart';

enum Priority { low, medium, high }
enum Category { personal, work, shopping, health, education, other }

@HiveType(typeId: 0)
class Task extends HiveObject {
  @HiveField(0)
  String title;

  @HiveField(1)
  bool isCompleted;

  @HiveField(2)
  String? description;

  @HiveField(3)
  DateTime? dueDate;

  @HiveField(4)
  Priority priority;

  @HiveField(5)
  Category category;

  @HiveField(6)
  DateTime createdAt;

  Task({
    required this.title,
    this.isCompleted = false,
    this.description,
    this.dueDate,
    this.priority = Priority.medium,
    this.category = Category.personal,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  bool get isOverdue => dueDate != null && !isCompleted && DateTime.now().isAfter(dueDate!);
  
  bool get isDueToday => dueDate != null && 
      dueDate!.year == DateTime.now().year &&
      dueDate!.month == DateTime.now().month &&
      dueDate!.day == DateTime.now().day;

  String get priorityText {
    switch (priority) {
      case Priority.low:
        return 'Low';
      case Priority.medium:
        return 'Medium';
      case Priority.high:
        return 'High';
    }
  }

  String get categoryText {
    switch (category) {
      case Category.personal:
        return 'Personal';
      case Category.work:
        return 'Work';
      case Category.shopping:
        return 'Shopping';
      case Category.health:
        return 'Health';
      case Category.education:
        return 'Education';
      case Category.other:
        return 'Other';
    }
  }

  Color get priorityColor {
    switch (priority) {
      case Priority.low:
        return Colors.green;
      case Priority.medium:
        return Colors.orange;
      case Priority.high:
        return Colors.red;
    }
  }
}
