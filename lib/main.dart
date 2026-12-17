import 'package:dio_a_json/bloc/api_bloc.dart';
import 'package:dio_a_json/screens/user_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio_a_json/service/api_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (context)=>ApiBloc(ApiService()),child: 
    MaterialApp(
     debugShowCheckedModeBanner: false,
     home: UserScreen(),
    ),);
  }
}
