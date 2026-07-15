// TODO Implement this library.
import 'package:careerpilot_frontend/core/widgets/home_menu_card.dart';
import 'package:careerpilot_frontend/features/auth/domain/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class StudentHomeScreen extends StatelessWidget {
  const StudentHomeScreen({super.key});
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("CareerPilot AI"),
        actions: [
          IconButton(
            onPressed: () {
              context.read<AuthBloc>().add(AuthLogoutRequested());
              context.go('/login');
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Welcome Student 👋",
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 25),

            HomeMenuCard(
              icon: Icons.work,
              title: "Browse Jobs",
              subtitle: "View available jobs",
              onTap: () {
                context.push('/jobs');
              },
            ),

            HomeMenuCard(
              icon: Icons.assignment,
              title: "My Applications",
              subtitle: "Track your job applications",
              onTap: () {},
            ),

            HomeMenuCard(
              icon: Icons.description,
              title: "AI Resume Analyzer",
              subtitle: "Upload and analyze your resume",
              onTap: () {},
            ),

            HomeMenuCard(
              icon: Icons.question_answer,
              title: "Interview Questions",
              subtitle: "Generate AI interview questions",
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
