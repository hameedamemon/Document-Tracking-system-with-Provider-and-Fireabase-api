import 'package:document_tracking_system1/Core/constants/colors.dart';
import 'package:document_tracking_system1/screens/role/admin/dashBoard.dart';
import 'package:document_tracking_system1/screens/role/admin/register.dart';

import 'package:flutter/material.dart';

import 'screens/role/admin/login_page.dart';
import 'screens/role/user/user_home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
      
        colorScheme: ColorScheme.fromSeed(seedColor:slightlyDarker),
        useMaterial3: true,
      ),
      home:DashboardPage()
    );
  }
}

