import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'screens/task_list_screen.dart';
import 'screens/stats_screen.dart';
import 'models/task.dart';

void main() {
  // Entry point of the application
  runApp(const TodoCountdownApp());
}

/// The root widget of the application.
/// Sets the overall theme and the initial home screen.
class TodoCountdownApp extends StatelessWidget {
  const TodoCountdownApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'To-Do Countdown',
      theme: ThemeData(
        primaryColor: Colors.indigo,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      // The app starts at the navigation wrapper to handle persistence and switching screens
      home: const MainNavigationWrapper(),
    );
  }
}

/// A wrapper widget that manages the app state and bottom navigation.
/// This fulfills the V2 (Navigation) and V6 (State Management) requirements.
class MainNavigationWrapper extends StatefulWidget {
  const MainNavigationWrapper({super.key});

  @override
  State<MainNavigationWrapper> createState() => _MainNavigationWrapperState();
}

class _MainNavigationWrapperState extends State<MainNavigationWrapper> {
  int _selectedIndex = 0; // Tracks the current active tab
  List<Task> _allTasks = []; // The central data source (Lifting State Up)

  @override
  void initState() {
    super.initState();
    // V3: Load saved data from the device as soon as the app starts
    _loadTasks(); 
  }

  // --- PERSISTENCE LOGIC (V3 Requirement) ---

  /// Serializes the task list and saves it to local device storage.
  Future<void> _saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    // Convert list of Task objects to a JSON string using the custom toMap() method
    final String encodedData = json.encode(
      _allTasks.map((task) => task.toMap()).toList(),
    );
    await prefs.setString('saved_tasks', encodedData);
  }

  /// Retrieves and deserializes the task list from local device storage.
  Future<void> _loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final String? savedData = prefs.getString('saved_tasks');

    if (savedData != null) {
      final List<dynamic> decodedData = json.decode(savedData);
      setState(() {
        // Use the factory constructor from the Task model to reconstruct objects
        _allTasks = decodedData.map((item) => Task.fromMap(item)).toList();
      });
    }
  }

  /// A callback function passed to child screens.
  /// It triggers a UI refresh and saves data whenever a task is added, removed, or toggled.
  void _handleUpdate() {
    setState(() {});
    _saveTasks(); 
  }

  @override
  Widget build(BuildContext context) {
    // List of screens available in the bottom navigation
    final List<Widget> _screens = [
      TaskListScreen(tasks: _allTasks, onUpdate: _handleUpdate),
      StatsScreen(tasks: _allTasks),
    ];

    

    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.indigo,
        unselectedItemColor: Colors.grey,
        // Updates the index to switch between the Task List and Statistics view
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: 'Tasks'),
          BottomNavigationBarItem(icon: Icon(Icons.analytics), label: 'Stats'),
        ],
      ),
    );
  }
}