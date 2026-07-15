// TODO Implement this library.
import 'package:careerpilot_frontend/core/widgets/home_menu_card.dart';
import 'package:careerpilot_frontend/features/auth/domain/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class RecruiterHomeScreen extends StatelessWidget {
  const RecruiterHomeScreen({super.key});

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
              "Welcome Recruiter 👋",
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 25),

            HomeMenuCard(
              icon: Icons.add_box,
              title: "Post Job",
              subtitle: "Create a new job posting",
              onTap: () {},
            ),

            HomeMenuCard(
              icon: Icons.work_history,
              title: "My Jobs",
              subtitle: "View and edit your jobs",
              onTap: () {},
            ),

            HomeMenuCard(
              icon: Icons.people,
              title: "Manage Applications",
              subtitle: "Review student applications",
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
