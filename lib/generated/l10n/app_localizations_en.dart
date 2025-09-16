// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Todo App';

  @override
  String get myTasks => 'My Tasks';

  @override
  String get newTask => 'New Task';

  @override
  String get addTask => 'Add Task';

  @override
  String get editTask => 'Edit Task';

  @override
  String get title => 'Title';

  @override
  String get titleRequired => 'Title is required';

  @override
  String get titleMaxLength => 'Title must be at most 100 characters';

  @override
  String get description => 'Description';

  @override
  String get descriptionHint => 'Enter a detailed description (optional)';

  @override
  String get descriptionMaxLength =>
      'Description must be at most 500 characters';

  @override
  String get priority => 'Priority';

  @override
  String get priorityLow => 'Low';

  @override
  String get priorityMedium => 'Medium';

  @override
  String get priorityHigh => 'High';

  @override
  String get priorityCritical => 'Critical';

  @override
  String get dueDate => 'Due Date';

  @override
  String get selectDate => 'Select date (optional)';

  @override
  String get cancel => 'Cancel';

  @override
  String get create => 'Create';

  @override
  String get update => 'Update';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get markCompleted => 'Mark Completed';

  @override
  String get markPending => 'Mark Pending';

  @override
  String get confirmDelete => 'Confirm Deletion';

  @override
  String confirmDeleteMessage(String taskTitle) {
    return 'Do you really want to delete the task \"$taskTitle\"?';
  }

  @override
  String get taskAddedSuccess => 'TaskEntity added successfully';

  @override
  String get taskUpdatedSuccess => 'TaskEntity updated successfully';

  @override
  String get taskDeletedSuccess => 'TaskEntity removed successfully';

  @override
  String get taskMarkedCompleted => 'TaskEntity marked as completed';

  @override
  String get taskMarkedPending => 'TaskEntity marked as pending';

  @override
  String get searchTasks => 'Search tasks...';

  @override
  String get sortByPriority => 'Sort by Priority';

  @override
  String get sortByDate => 'Sort by Date';

  @override
  String get clearFilters => 'Clear Filters';

  @override
  String get all => 'All';

  @override
  String get pending => 'Pending';

  @override
  String get completed => 'Completed';

  @override
  String get today => 'Today';

  @override
  String get overdue => 'Overdue';

  @override
  String get noTasksFound => 'No tasks found';

  @override
  String get noTasksYet => 'No tasks yet';

  @override
  String get noTasksFoundDescription =>
      'We couldn\'t find any tasks that match the applied filters. Try adjusting the filters or clearing all.';

  @override
  String get noTasksYetDescription =>
      'Start by creating your first task! Tap the \"New Task\" button to begin organizing your activities.';

  @override
  String get tip => 'Tip: Use the + button to create your first task';

  @override
  String createdOn(String date) {
    return 'Created on $date';
  }

  @override
  String dueOn(String date) {
    return 'Due on $date';
  }

  @override
  String completedOn(String date) {
    return 'Completed on $date';
  }

  @override
  String get overdueTask => 'Overdue Task';

  @override
  String get dueToday => 'Due Today';

  @override
  String get taskInformation => 'TaskEntity Information';

  @override
  String get status => 'Status';

  @override
  String get errorLoadingTasks => 'Error loading tasks';

  @override
  String get tryAgain => 'Try Again';
}
