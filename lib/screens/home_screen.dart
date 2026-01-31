import 'package:flutter/material.dart';
import '../models/task.dart';
import '../widgets/task_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Local list to store tasks while the app is running
  final List<Task> tasks = [];

  /// Opens a Modal Bottom Sheet to allow the user to input new task details.
  void _showAddTaskSheet() {
    // Controllers to capture text input from the user
    final titleController = TextEditingController();
    final descController = TextEditingController();
    TimeOfDay? pickedTime;
    bool reminderOn = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // Allows the sheet to expand when the keyboard appears
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => StatefulBuilder(
        // StatefulBuilder is used to update UI elements (like the Switch) inside the bottom sheet
        builder: (context, setModalState) => Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
            left: 20, right: 20, top: 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("New Task", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 15),
              // Input field for Task Title
              TextField(
                controller: titleController, 
                decoration: const InputDecoration(labelText: "Name", border: OutlineInputBorder())
              ),
              const SizedBox(height: 10),
              // Input field for Task Description
              TextField(
                controller: descController, 
                decoration: const InputDecoration(labelText: "Description", border: OutlineInputBorder())
              ),
              const SizedBox(height: 10),
              // Row for Time Selection and Reminder Toggle
              Row(
                children: [
                  TextButton.icon(
                    onPressed: () async {
                      // Opens the standard Flutter Time Picker
                      final t = await showTimePicker(context: context, initialTime: TimeOfDay.now());
                      if (t != null) setModalState(() => pickedTime = t);
                    },
                    icon: const Icon(Icons.access_time),
                    label: Text(pickedTime == null ? "Set Time" : pickedTime!.format(context)),
                  ),
                  const Spacer(),
                  const Text("Reminder"),
                  Switch(
                    value: reminderOn, 
                    onChanged: (v) => setModalState(() => reminderOn = v)
                  ),
                ],
              ),
              const SizedBox(height: 15),
              // Save Button to add the task to the list
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50), 
                  backgroundColor: Colors.indigo, 
                  foregroundColor: Colors.white
                ),
                onPressed: () {
                  if (titleController.text.isNotEmpty) {
                    setState(() {
                      tasks.add(Task(
                        title: titleController.text,
                        description: descController.text,
                        time: pickedTime,
                        isReminderEnabled: reminderOn,
                      ));
                    });
                    Navigator.pop(context); // Close the bottom sheet
                  }
                },
                child: const Text("Save Task"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("To-Do Countdown")),
      // Display a placeholder if the list is empty, otherwise show the ListView
      body: tasks.isEmpty
          ? const Center(child: Text("No tasks yet!"))
          : ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) => TaskItem(
                task: tasks[index],
                // Callback to refresh UI when a task is checked/unchecked
                onToggle: () => setState(() => tasks[index].isDone = !tasks[index].isDone),
                // Callback to refresh UI when a task is removed
                onDelete: () => setState(() => tasks.removeAt(index)),
              ),
            ),
      // Floating button to trigger the creation of a new task
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddTaskSheet,
        label: const Text("Create Task"),
        icon: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}