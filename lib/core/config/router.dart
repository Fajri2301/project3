import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:siguler/features/home/presentation/home_screen.dart';
import 'package:siguler/features/auth/presentation/login_screen.dart';
import 'package:siguler/features/auth/presentation/register_screen.dart';

final goRouter = GoRouter(
  initialLocation: '/login', // Start at login
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterScreen(),
    ),
  ],
);
