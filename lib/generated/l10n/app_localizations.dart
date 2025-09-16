import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('pt')
  ];

  /// The title of the application
  ///
  /// In en, this message translates to:
  /// **'Todo App'**
  String get appTitle;

  /// Title for the main tasks screen
  ///
  /// In en, this message translates to:
  /// **'My Tasks'**
  String get myTasks;

  /// Button text to create a new task
  ///
  /// In en, this message translates to:
  /// **'New Task'**
  String get newTask;

  /// Title for add task screen
  ///
  /// In en, this message translates to:
  /// **'Add Task'**
  String get addTask;

  /// Title for edit task screen
  ///
  /// In en, this message translates to:
  /// **'Edit Task'**
  String get editTask;

  /// Label for task title field
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title;

  /// Validation message for empty title
  ///
  /// In en, this message translates to:
  /// **'Title is required'**
  String get titleRequired;

  /// Validation message for title too long
  ///
  /// In en, this message translates to:
  /// **'Title must be at most 100 characters'**
  String get titleMaxLength;

  /// Label for task description field
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// Hint text for description field
  ///
  /// In en, this message translates to:
  /// **'Enter a detailed description (optional)'**
  String get descriptionHint;

  /// Validation message for description too long
  ///
  /// In en, this message translates to:
  /// **'Description must be at most 500 characters'**
  String get descriptionMaxLength;

  /// Label for priority selection
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get priority;

  /// Low priority option
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get priorityLow;

  /// Medium priority option
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get priorityMedium;

  /// High priority option
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get priorityHigh;

  /// Critical priority option
  ///
  /// In en, this message translates to:
  /// **'Critical'**
  String get priorityCritical;

  /// Label for due date selection
  ///
  /// In en, this message translates to:
  /// **'Due Date'**
  String get dueDate;

  /// Hint text for date selection
  ///
  /// In en, this message translates to:
  /// **'Select date (optional)'**
  String get selectDate;

  /// Cancel button text
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Create button text
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// Update button text
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// Delete button text
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// Edit button text
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// Mark task as completed
  ///
  /// In en, this message translates to:
  /// **'Mark Completed'**
  String get markCompleted;

  /// Mark task as pending
  ///
  /// In en, this message translates to:
  /// **'Mark Pending'**
  String get markPending;

  /// Title for delete confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Confirm Deletion'**
  String get confirmDelete;

  /// Message for delete confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Do you really want to delete the task \"{taskTitle}\"?'**
  String confirmDeleteMessage(String taskTitle);

  /// Success message when task is added
  ///
  /// In en, this message translates to:
  /// **'TaskEntity added successfully'**
  String get taskAddedSuccess;

  /// Success message when task is updated
  ///
  /// In en, this message translates to:
  /// **'TaskEntity updated successfully'**
  String get taskUpdatedSuccess;

  /// Success message when task is deleted
  ///
  /// In en, this message translates to:
  /// **'TaskEntity removed successfully'**
  String get taskDeletedSuccess;

  /// Success message when task is marked as completed
  ///
  /// In en, this message translates to:
  /// **'TaskEntity marked as completed'**
  String get taskMarkedCompleted;

  /// Success message when task is marked as pending
  ///
  /// In en, this message translates to:
  /// **'TaskEntity marked as pending'**
  String get taskMarkedPending;

  /// Hint text for search field
  ///
  /// In en, this message translates to:
  /// **'Search tasks...'**
  String get searchTasks;

  /// Menu option to sort by priority
  ///
  /// In en, this message translates to:
  /// **'Sort by Priority'**
  String get sortByPriority;

  /// Menu option to sort by date
  ///
  /// In en, this message translates to:
  /// **'Sort by Date'**
  String get sortByDate;

  /// Menu option to clear all filters
  ///
  /// In en, this message translates to:
  /// **'Clear Filters'**
  String get clearFilters;

  /// Filter option to show all tasks
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// Filter option to show pending tasks
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// Filter option to show completed tasks
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// Filter option to show tasks due today
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// Filter option to show overdue tasks
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get overdue;

  /// Message when no tasks match filters
  ///
  /// In en, this message translates to:
  /// **'No tasks found'**
  String get noTasksFound;

  /// Message when there are no tasks at all
  ///
  /// In en, this message translates to:
  /// **'No tasks yet'**
  String get noTasksYet;

  /// Description when no tasks match filters
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find any tasks that match the applied filters. Try adjusting the filters or clearing all.'**
  String get noTasksFoundDescription;

  /// Description when there are no tasks at all
  ///
  /// In en, this message translates to:
  /// **'Start by creating your first task! Tap the \"New Task\" button to begin organizing your activities.'**
  String get noTasksYetDescription;

  /// Tip message for empty state
  ///
  /// In en, this message translates to:
  /// **'Tip: Use the + button to create your first task'**
  String get tip;

  /// Text showing when task was created
  ///
  /// In en, this message translates to:
  /// **'Created on {date}'**
  String createdOn(String date);

  /// Text showing when task is due
  ///
  /// In en, this message translates to:
  /// **'Due on {date}'**
  String dueOn(String date);

  /// Text showing when task was completed
  ///
  /// In en, this message translates to:
  /// **'Completed on {date}'**
  String completedOn(String date);

  /// Label for overdue tasks
  ///
  /// In en, this message translates to:
  /// **'Overdue Task'**
  String get overdueTask;

  /// Label for tasks due today
  ///
  /// In en, this message translates to:
  /// **'Due Today'**
  String get dueToday;

  /// Title for task information section
  ///
  /// In en, this message translates to:
  /// **'TaskEntity Information'**
  String get taskInformation;

  /// Label for task status
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// Error message when tasks fail to load
  ///
  /// In en, this message translates to:
  /// **'Error loading tasks'**
  String get errorLoadingTasks;

  /// Button text to retry an operation
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get tryAgain;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
