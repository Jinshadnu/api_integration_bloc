import 'package:api_integration_bloc/repository/user_repository.dart';
import 'package:api_integration_bloc/view/user_screen.dart';
import 'package:api_integration_bloc/viewmodel/user_bloc.dart';
import 'package:flutter/material.dart';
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
      create: (context) => UserBloc(UserRepository()),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter BLoC MVVM',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: UserScreen(),
      ),
    );
  }
}

