import 'package:block_provider/constants/colors.dart';
import 'package:flutter/material.dart';


class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white,),

          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Admin Profile",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
      ),
      body:
      Center(child: Text('Admin Profile Here')),

      // BlocBuilder<TaskCubit, List<Task>>(
      //   builder: (context, taskList) {
      //     if (taskList.isEmpty) {
      //       return const Center(child: Text("No tasks added yet"));
      //     }
      //
      //     return ListView.builder(
      //       itemCount: taskList.length,
      //       itemBuilder: (context, index) {
      //         final task = taskList[index];
      //         return TaskItem(
      //           task: task,
      //           onToggle: () {
      //
      //             context.read<TaskCubit>().toggleTask(index);
      //           },
      //           onDelete: () {
      //             context.read<TaskCubit>().deleteTask(index);
      //           },
      //         );
      //       },
      //     );
      //   },
      // ),
    );
  }
}

