import 'package:flutter/material.dart';
import '../models/task.dart';
import '../widgets/task_item.dart';

class TaskListScreen extends StatefulWidget {
  // The list of tasks and the refresh callback are passed from the parent (MainNavigationWrapper)
  final List<Task> tasks;
  final VoidCallback onUpdate;

  const TaskListScreen({super.key, required this.tasks, required this.onUpdate});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  /// Displays a modal sheet to input data for creating a new task.
  void _showAddTaskSheet() {
    // Local controllers for the input fields
    final titleController = TextEditingController();
    final descController = TextEditingController();
    TimeOfDay? pickedTime;
    bool reminderOn = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // Ensures the sheet is accessible when the keyboard is open
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => StatefulBuilder(
        // StatefulBuilder allows the sheet to update its own UI (like the time label or switch)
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
              // Field for Task Title
              TextField(
                controller: titleController, 
                decoration: const InputDecoration(labelText: "Task Name", border: OutlineInputBorder())
              ),
              const SizedBox(height: 10),
              // Field for Task Description
              TextField(
                controller: descController, 
                decoration: const InputDecoration(labelText: "Description", border: OutlineInputBorder())
              ),
              const SizedBox(height: 10),
              // Row containing Time Picker and Reminder Toggle
              Row(
                children: [
                  TextButton.icon(
                    onPressed: () async {
                      // Trigger the system time picker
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
              // Save Button: Adds task to the list and triggers persistence/UI update
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50), 
                  backgroundColor: Colors.indigo, 
                  foregroundColor: Colors.white
                ),
                onPressed: () {
                  if (titleController.text.isNotEmpty) {
                    widget.tasks.add(Task(
                      title: titleController.text,
                      description: descController.text,
                      time: pickedTime,
                      isReminderEnabled: reminderOn,
                    ));
                    widget.onUpdate(); // Tell the parent to refresh UI and save to SharedPreferences
                    Navigator.pop(context); // Close the sheet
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
      // Conditional rendering: Show a message if list is empty, otherwise show the list
      body: widget.tasks.isEmpty
          ? const Center(child: Text("No tasks yet!"))
          : ListView.builder(
              itemCount: widget.tasks.length,
              itemBuilder: (context, index) => TaskItem(
                task: widget.tasks[index],
                // When toggled, update the task and notify the parent
                onToggle: () {
                  widget.tasks[index].isDone = !widget.tasks[index].isDone;
                  widget.onUpdate();
                },
                // When deleted, remove from the list and notify the parent
                onDelete: () {
                  widget.tasks.removeAt(index);
                  widget.onUpdate();
                },
              ),
            ),
      // Action button to start the "Add Task" flow
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddTaskSheet,
        label: const Text("Create Task"),
        icon: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}