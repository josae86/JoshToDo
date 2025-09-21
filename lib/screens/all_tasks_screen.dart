import 'package:block_provider/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/task_cubit.dart';
import '../widgets/task_item.dart';
import '../models/task.dart';

class AllTasksScreen extends StatefulWidget {
  const AllTasksScreen({Key? key}) : super(key: key);

  @override
  State<AllTasksScreen> createState() => _AllTasksScreenState();
}

class _AllTasksScreenState extends State<AllTasksScreen> {
  int? expandedIndex; // Track which task is expanded

  void _showDeleteConfirmation(BuildContext context, int index) {
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          title: const Text("Confirm Delete"),
          content: const Text("Are you sure you want to delete this task?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
              ),
              onPressed: () {
                Navigator.pop(ctx); // close dialog
                context.read<TaskCubit>().deleteTask(index);

                // reset expanded index if deleted task was expanded
                if (expandedIndex == index) {
                  expandedIndex = null;
                }

                // Show full-width bottom sheet
                _showDeletedSuccessSheet();
              },
              child: const Text("Delete"),
            ),
          ],
        );
      },
    );
  }

  void _showDeletedSuccessSheet() {
    showModalBottomSheet(
      context: context,
      isDismissible: false,
      enableDrag: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) => Container(
        width: double.infinity, // full width
        height: MediaQuery.of(ctx).size.height * 0.35, // ~35% screen height
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 48),
            const SizedBox(height: 12),
            const Text(
              "Task deleted successfully!",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text("OK", style: TextStyle(color: Colors.white)),
                onPressed: () => Navigator.pop(ctx), // close bottom sheet
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "View All Tasks",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<TaskCubit, List<Task>>(
        builder: (context, taskList) {
          if (taskList.isEmpty) {
            return const Center(child: Text("No tasks added yet"));
          }

          return ListView.builder(
            itemCount: taskList.length,
            itemBuilder: (context, index) {
              final task = taskList[index];

              return TaskItem(
                task: task,
                isExpanded: expandedIndex == index,
                onToggleExpand: () {
                  setState(() {
                    expandedIndex = expandedIndex == index ? null : index;
                  });
                },
                onToggle: () {
                  context.read<TaskCubit>().toggleTask(index);
                },
                onDelete: () {
                  _showDeleteConfirmation(context, index);
                },
              );
            },
          );
        },
      ),
    );
  }
}
