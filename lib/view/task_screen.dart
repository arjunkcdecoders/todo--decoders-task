import 'package:flutter/material.dart';
import 'package:sample_project/view/widgets/task_card.dart';
import 'add_new_task_screen.dart';

class TaskScreen extends StatelessWidget {
  const TaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text(
          'Tasks',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.exit_to_app, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'All Tasks',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView(
                children: [
                  TaskCard(
                    title: "Design Homepage",
                    description: "Create a modern and vibrant UI layout for the homepage.",
                    duration: "4 Hrs",
                    onDelete: () {},
                    onEdit: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AddNewTaskScreen(isUpdate: true),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  TaskCard(
                    title: "Implement API integration",
                    description: "Connect the frontend with the backend REST APIs.",
                    duration: "8 Hrs",
                    onDelete: () {},
                    onEdit: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AddNewTaskScreen(isUpdate: true),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AddNewTaskScreen(isUpdate: false),
            ),
          );
        },
        backgroundColor: const Color(0xFF8F73F8),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
