import 'package:flutter/material.dart';
import '../models/task.dart';

class StatsScreen extends StatelessWidget {
  // The list of tasks is passed from the parent to ensure data consistency
  final List<Task> tasks;
  
  const StatsScreen({super.key, required this.tasks});

  @override
  Widget build(BuildContext context) {
    // --- Data Logic ---
    // Calculate statistics based on the current state of the tasks list
    int total = tasks.length;
    
    // Filters the list to find only tasks where isDone is true
    int completed = tasks.where((t) => t.isDone).length;
    
    // The remaining tasks are calculated by subtraction
    int pending = total - completed;

    return Scaffold(
      appBar: AppBar(title: const Text("Statistics")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Decorative Icon representing analytics
            const Icon(Icons.insights, size: 80, color: Colors.indigo),
            const SizedBox(height: 20),
            
            // Total Tasks Counter
            Text(
              "$total", 
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.indigo)
            ),
            const Text("Total Tasks", style: TextStyle(fontSize: 18, color: Colors.grey)),
            
            const SizedBox(height: 30),
            
            // Horizontal row to show breakdown of Completed vs Pending
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStatItem("Completed", completed, Colors.green),
                _buildStatItem("Pending", pending, Colors.orange),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Helper method to build a standardized statistics column (Value + Label).
  /// This keeps the build method clean and reusable.
  Widget _buildStatItem(String label, int value, Color color) {
    return Column(
      children: [
        Text(
          "$value", 
          style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: color)
        ),
        Text(label, style: const TextStyle(fontSize: 16)),
      ],
    );
  }
}