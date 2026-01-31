import 'package:flutter/material.dart';

/// A model class representing a single Task in the application.
class Task {
  // --- Properties ---
  String title;               // The name of the task
  String description;         // Additional details about the task
  bool isDone;                // Completion status
  TimeOfDay? time;            // The target time for the countdown
  bool isReminderEnabled;     // Toggle for notifications/reminders

  // --- Constructor ---
  // Standard constructor with default values for description and completion status.
  Task({
    required this.title,
    this.description = '',
    this.isDone = false,
    this.time,
    this.isReminderEnabled = false,
  });

  // --- Data Serialization (Persistence) ---

  /// Converts a Task object into a Map structure.
  /// This allows the task to be converted into a JSON string and saved 
  /// locally using SharedPreferences.
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'isDone': isDone,
      // TimeOfDay cannot be saved directly to JSON, so we store hour and minute separately.
      'hour': time?.hour,
      'minute': time?.minute,
      'isReminderEnabled': isReminderEnabled,
    };
  }

  /// A factory constructor to create a Task object from a Map.
  /// This is used to reconstruct the task list when loading data from local storage.
  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      title: map['title'],
      description: map['description'],
      isDone: map['isDone'],
      isReminderEnabled: map['isReminderEnabled'],
      // Reconstruct TimeOfDay from the stored hour and minute integers.
      time: map['hour'] != null 
          ? TimeOfDay(hour: map['hour'], minute: map['minute']) 
          : null,
    );
  }
}