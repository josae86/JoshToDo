import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskItem extends StatelessWidget {
  final Task task;
  final bool isExpanded;
  final VoidCallback onToggleExpand;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  const TaskItem({
    required this.task,
    required this.isExpanded,
    required this.onToggleExpand,
    required this.onToggle,
    required this.onDelete,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Checkbox + title
              Expanded(
                child: Row(
                  children: [
                    Checkbox(
                      value: task.isDone,
                      onChanged: (_) => onToggle(),
                    ),
                    Expanded(
                      child: Text(
                        task.title,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          decoration: task.isDone
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Expand/collapse arrow
              IconButton(
                icon: Icon(isExpanded
                    ? Icons.keyboard_arrow_up
                    : Icons.keyboard_arrow_down),
                onPressed: onToggleExpand,
              ),

              // Delete button
              IconButton(
                icon: const Icon(Icons.delete, color: Colors.redAccent),
                onPressed: onDelete,
              ),
            ],
          ),

          // Description area
          if (isExpanded && task.description.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                task.description,
                style: const TextStyle(fontSize: 14, color: Colors.black54),
              ),
            ),
        ],
      ),
    );
  }
}
