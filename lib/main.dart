import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'core/api/api_client.dart';

import 'features/auth/data/auth_repository.dart';
import 'features/auth/domain/auth_bloc.dart';
import 'features/auth/presentation/login_screen.dart';
import 'features/auth/presentation/register_screen.dart';

import 'features/jobs/data/job_repository.dart';
import 'features/jobs/domain/job_bloc.dart';
import 'features/jobs/presentation/jobs_screen.dart';

import 'features/student/presentation/student_home_screen.dart';
import 'features/recruiter/presentation/recruiter_home_screen.dart';

void main() {
  final apiClient = ApiClient();

  final authRepository = AuthRepository(apiClient);
  final jobRepository = JobRepository(apiClient);

  runApp(MyApp(authRepository: authRepository, jobRepository: jobRepository));
}

class MyApp extends StatelessWidget {
  final AuthRepository authRepository;
  final JobRepository jobRepository;

  const MyApp({
    super.key,
    required this.authRepository,
    required this.jobRepository,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthBloc(authRepository)),

        BlocProvider(create: (_) => JobBloc(jobRepository)),
      ],

      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,

        title: 'CareerPilot AI',

        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
        ),

        routerConfig: _router,
      ),
    );
  }
}

final GoRouter _router = GoRouter(
  initialLocation: '/login',

  routes: [
    GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),

    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterScreen(),
    ),

    GoRoute(
      path: '/student/home',
      builder: (context, state) => const StudentHomeScreen(),
    ),

    GoRoute(
      path: '/recruiter/home',
      builder: (context, state) => const RecruiterHomeScreen(),
    ),

    GoRoute(path: '/jobs', builder: (context, state) => const JobsScreen()),
  ],
);
