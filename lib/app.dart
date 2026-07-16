import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "core/di/injection_container.dart";
import "core/router/main_navigator.dart";
import "core/theme/app_theme.dart";
import "features/auth/presentation/bloc/auth_bloc.dart";

class DailyBloomApp extends StatelessWidget {
  const DailyBloomApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<AuthBloc>()..add(AuthCheckRequested()),
      child: MaterialApp(
        title: "Daily Bloom",
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const MainNavigator(),
      ),
    );
  }
}