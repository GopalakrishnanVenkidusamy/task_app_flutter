import 'package:flutter/material.dart';
import 'package:task_app_flutter/bloc/user_details/bloc.dart';
import 'package:bloc/bloc.dart';
import 'screens/login.dart';
import 'screens/register.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => User_detailsBloc(),
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const RegisterScreen(),
      ),
    );
  }
}

