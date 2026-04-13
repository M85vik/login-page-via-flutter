import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'injection.dart';
import 'features/login/bloc/login_bloc.dart';
import 'features/login/presentation/login_screen.dart';

void main() {
  setup(); // 🔥 VERY IMPORTANT

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(
        create: (_) => getIt<LoginBloc>(),
        child: const LoginScreen(),
      ),
    );
  }
}