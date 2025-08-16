import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart'; 
import 'package:sprint3_assignment2/core/routes/app_router.dart';  
import 'package:sprint3_assignment2/presentation/bloc/personal_form_page/user_bloc.dart';
import 'package:sprint3_assignment2/domain/repository/user_repository.dart'; 
import 'package:dio/dio.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final dio = Dio(
      BaseOptions(baseUrl: 'https://api-dev.afncorp.com:8030'),
    );

    final userRepository = UserRepository(dio: dio);
    return BlocProvider(
      create: (context) => UserBloc(userRepository: userRepository),
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'AFN App',
        theme: ThemeData(
          primaryColor: const Color.fromARGB(255, 13, 28, 167),
          iconTheme: const IconThemeData(
            color: Color.fromARGB(255, 13, 28, 167), 
          ),
          colorScheme: ColorScheme.fromSwatch().copyWith(
            primary: const Color.fromARGB(255, 13, 28, 167),
            secondary: const Color.fromARGB(255, 13, 28, 167),
          ),
        ),
        routerConfig: AppRouter.router,
      ),
    );
  }
}
