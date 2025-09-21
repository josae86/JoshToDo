import 'package:block_provider/constants/colors.dart';
import 'package:block_provider/screens/all_tasks_screen.dart';
import 'package:block_provider/screens/my_day_screen.dart';
import 'package:block_provider/screens/profile_screen.dart';
import 'package:block_provider/screens/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/filter_cubit.dart';
import '../bloc/task_cubit.dart';
import '../widgets/task_item.dart';
import '../models/task.dart';
import 'create_task.dart';
import 'important_screen.dart';

class DashboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: themecolor,
      appBar: AppBar(
        title: const Text("Joshh To-Do", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: primaryColor,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(2, 18, 6, 2),
            child: Column(
              children: [
                // First Row of Grids
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildGrid(
                      context,
                      "assets/icons/add_task.jpeg",
                      "Add Task",
                      onTap: () {
                        Navigator.push(
                          context,

                          MaterialPageRoute(
                            builder:
                                (context) => CreateTask(
                                  onAdd: (String title, String description) {
                                    // Call your TaskCubit method that handles both title & description
                                    context.read<TaskCubit>().createTask(
                                      title,
                                      description,
                                    );
                                  },
                                ),
                          ),
                        );
                      },
                    ),
                    _buildGrid(
                      context,
                      "assets/icons/important.jpeg",
                      "Important Events",
                      onTap: () {
                        Navigator.push(
                          context,

                          MaterialPageRoute(
                            builder:
                                (context) => ImportantScreen(
                                  // onAdd: (String title, String description) {
                                  //   // Call your TaskCubit method that handles both title & description
                                  //   context.read<TaskCubit>().createTask(title, description);
                                  // },
                                ),
                          ),
                        );
                      },
                    ),
                    _buildGrid(
                      context,
                      "assets/icons/my_day_icon.jpeg",
                      "My Day",
                      onTap: () {
                        Navigator.push(
                          context,

                          MaterialPageRoute(
                            builder:
                                (context) => MyDayScreen(
                                  // onAdd: (String title, String description) {
                                  //   // Call your TaskCubit method that handles both title & description
                                  //   context.read<TaskCubit>().createTask(title, description);
                                  // },
                                ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                // Second Row of Grids
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildGrid(
                      context,
                      "assets/icons/tasks.jpeg",
                      "Tasks",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => AllTasksScreen(),
                          ),
                        );
                      },
                    ),
                    _buildGrid(
                      context,
                      "assets/icons/settings.jpeg",
                      "Settings",
                      onTap: () {
                        Navigator.push(
                          context,

                          MaterialPageRoute(
                            builder:
                                (context) => SettingsScreen(
                                  // onAdd: (String title, String description) {
                                  //   // Call your TaskCubit method that handles both title & description
                                  //   context.read<TaskCubit>().createTask(title, description);
                                  // },
                                ),
                          ),
                        );
                      },
                    ),
                    _buildGrid(
                      context,
                      "assets/icons/profile.jpeg",
                      "Profile",
                      onTap: () {
                        Navigator.push(
                          context,

                          MaterialPageRoute(
                            builder:
                                (context) => ProfileScreen(
                                  // onAdd: (String title, String description) {
                                  //   // Call your TaskCubit method that handles both title & description
                                  //   context.read<TaskCubit>().createTask(title, description);
                                  // },
                                ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGrid(
    BuildContext context,
    String imagePath,
    String label, {
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            height: 80,
            width: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(
                image: AssetImage(imagePath),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(label),
        ],
      ),
    );
  }

  void _openPlaceholder(BuildContext context, String title) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder:
            (_) => Scaffold(
              appBar: AppBar(title: Text(title)),
              body: Center(child: Text("This is $title")),
            ),
      ),
    );
  }
}

// class DashboardScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return
//     //   MultiBlocProvider(
//     //   providers: [
//     //     BlocProvider<TaskCubit>(create: (_) => TaskCubit()),
//     //     BlocProvider<FilterCubit>(create: (_) => FilterCubit()),
//     //   ],
//     //   child: Builder(builder: (context) {
//     //     return Scaffold(
//     //       backgroundColor: themecolor,
//     //       appBar: AppBar(title: const Text("Joshh To-Do", style: TextStyle(color: Colors.white),),
//     //         centerTitle: true,
//     //         backgroundColor: primaryColor,
//     //       ),
//     //       body: Column(
//     //         children: [
//     //           Padding(
//     //             padding: const EdgeInsets.fromLTRB(2, 18, 6, 2),
//     //             child: Column(
//     //               children: [
//     //                 // First Row of Grids
//     //                 Row(
//     //                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//     //                   children: [
//     //                     _buildGrid(context, "assets/icons/add_task.jpeg", "Add Tasks",
//     //                         onTap: () {
//     //                           Navigator.push(
//     //                             context,
//     //                             MaterialPageRoute(
//     //                                 builder: (_) => CreateTask(
//     //                                   onAdd: (String title ) {
//     //                                     context.read<TaskCubit>().createTask(title);
//     //                                   },
//     //                                 ),
//     //
//     //                             ),
//     //                           );
//     //                         }),
//     //                     _buildGrid(context, "assets/icons/important.jpeg", "Important",
//     //                         onTap: () {
//     //                           _openPlaceholder(context, "Grid 2 Page");
//     //                         }),
//     //                     _buildGrid(context, "assets/icons/my_day_icon.jpeg", "My Day",
//     //                         onTap: () {
//     //                           _openPlaceholder(context, "Grid 3 Page");
//     //                         }),
//     //                   ],
//     //                 ),
//     //                 const SizedBox(height: 28),
//     //                 // Second Row of Grids
//     //                 Row(
//     //                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//     //                   children: [
//     //                     _buildGrid(context, "assets/icons/tasks.jpeg", "Tasks",
//     //                         onTap: () {
//     //                           Navigator.push(
//     //                             context,
//     //                             MaterialPageRoute(builder: (_) => const TasksScreen()),
//     //                           );
//     //                         }),
//     //                     _buildGrid(context, "assets/icons/settings.jpeg", "Settings",
//     //                         onTap: () {
//     //                           _openPlaceholder(context, "Grid 5 Page");
//     //                         }),
//     //                     _buildGrid(context, "assets/icons/profile.jpeg", "Profile",
//     //                         onTap: () {
//     //                           _openPlaceholder(context, "Grid 6 Page");
//     //                         }),
//     //                   ],
//     //                 ),
//     //               ],
//     //             ),
//     //           ),
//     //
//     //           // Expanded(
//     //           //   child: BlocBuilder<TaskCubit, List<Task>>(
//     //           //     builder: (context, taskList) {
//     //           //       final filter = context.watch<FilterCubit>().state;
//     //           //
//     //           //       final filteredTasks = taskList.where((task) {
//     //           //         if (filter == Filter.completed) return task.isDone;
//     //           //         if (filter == Filter.pending) return !task.isDone;
//     //           //         return true;
//     //           //       }).toList();
//     //           //
//     //           //       if (filteredTasks.isEmpty) {
//     //           //         return const Center(child: Text("No tasks added yet"));
//     //           //       }
//     //           //
//     //           //       return ListView.builder(
//     //           //         itemCount: filteredTasks.length,
//     //           //         itemBuilder: (context, index) {
//     //           //           final task = filteredTasks[index];
//     //           //           return TaskItem(
//     //           //             task: task,
//     //           //             onToggle: () {
//     //           //               final realIndex = taskList.indexOf(task);
//     //           //               context.read<TaskCubit>().toggleTask(realIndex);
//     //           //             },
//     //           //             onDelete: () {
//     //           //               final realIndex = taskList.indexOf(task);
//     //           //               context.read<TaskCubit>().deleteTask(realIndex);
//     //           //             },
//     //           //           );
//     //           //         },
//     //           //       );
//     //           //     },
//     //           //   ),
//     //           // ),
//     //         ],
//     //       ),
//     //     );
//     //   }),
//     // )
//     ;
//   }
//
//   Widget _buildGrid(BuildContext context, String imagePath, String label,
//       {required VoidCallback onTap}) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Column(
//         children: [
//           Container(
//             height: 80,
//             width: 80,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(12),
//               image: DecorationImage(
//                 image: AssetImage(imagePath),
//                 fit: BoxFit.cover,
//               ),
//             ),
//           ),
//           const SizedBox(height: 4),
//           Text(label),
//         ],
//       ),
//     );
//   }
//
//   void _openPlaceholder(BuildContext context, String title) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => Scaffold(
//           appBar: AppBar(title: Text(title)),
//           body: Center(child: Text("This is $title")),
//         ),
//       ),
//     );
//   }
// }
