import 'dart:async';
import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskItem extends StatefulWidget {
  final Task task;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  const TaskItem({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  State<TaskItem> createState() => _TaskItemState();
}

class _TaskItemState extends State<TaskItem> {
  // --- State Variables ---
  Timer? _timer;          // Holds the periodic timer instance
  String _timeLeft = "";  // Formatted string to display remaining time

  @override
  void initState() {
    super.initState();
    // Initialize the countdown as soon as the widget enters the tree
    _startCountdown();
  }

  @override
  void dispose() {
    // --- Lifecycle Management ---
    // CRITICAL: Cancel the timer when the widget is destroyed.
    // This prevents memory leaks and saves battery/CPU.
    _timer?.cancel(); 
    super.dispose();
  }

  /// Sets up a periodic timer that triggers every second.
  void _startCountdown() {
    _updateTime(); // Run once immediately
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) => _updateTime());
  }

  /// Calculates the difference between the current time and the target deadline.
  void _updateTime() {
    if (widget.task.time == null) return;

    final now = DateTime.now();
    final taskTime = widget.task.time!;
    
    // Create a DateTime object for today using the task's specific hour and minute
    DateTime target = DateTime(now.year, now.month, now.day, taskTime.hour, taskTime.minute);

    // Logic for tasks set for the next day:
    // If the target time has already passed today, we calculate for the same time tomorrow.
    if (target.isBefore(now)) {
      target = target.add(const Duration(days: 1));
    }

    final diff = target.difference(now);

    // Only call setState if the widget is still in the tree (mounted)
    if (mounted) {
      setState(() {
        // Format the duration into a digital clock format: HH:MM:SS
        String h = diff.inHours.toString().padLeft(2, '0');
        String m = (diff.inMinutes % 60).toString().padLeft(2, '0');
        String s = (diff.inSeconds % 60).toString().padLeft(2, '0');
        _timeLeft = "$h:$m:$s";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      child: ListTile(
        // Checkbox to mark task completion status
        leading: Checkbox(
          value: widget.task.isDone,
          onChanged: (_) => widget.onToggle(),
        ),
        // Title with conditional styling (strikethrough when done)
        title: Text(
          widget.task.title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            decoration: widget.task.isDone ? TextDecoration.lineThrough : null,
          ),
        ),
        // Subtitle containing description and the live countdown
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.task.description.isNotEmpty) Text(widget.task.description),
            const SizedBox(height: 4),
            if (widget.task.time != null)
              Row(
                children: [
                  const Icon(Icons.timer_outlined, size: 14, color: Colors.redAccent),
                  const SizedBox(width: 4),
                  // Displays the live countdown calculated by the Timer
                  Text(
                    _timeLeft,
                    style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 10),
                  // Visual indicator if the user enabled a reminder
                  if (widget.task.isReminderEnabled)
                    const Icon(Icons.notifications_active, size: 14, color: Colors.orange),
                ],
              ),
          ],
        ),
        // Action to remove the task
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline),
          onPressed: widget.onDelete,
        ),
      ),
    );
  }
}