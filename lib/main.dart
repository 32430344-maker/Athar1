
import 'package:flutter/material.dart';
import 'home.dart';
import 'style.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Athar Thrift',
      theme: ThemeData(
        scaffoldBackgroundColor: backgroundColor,
        appBarTheme: const AppBarThemeData(
          centerTitle: true,
          backgroundColor: backgroundColor,
          foregroundColor: mainColor,
          elevation: 0,
          scrolledUnderElevation: 0,
          titleTextStyle: TextStyle(color: mainColor, fontSize: 20, fontWeight: FontWeight.w600),
        ),
      ),
      home: const Home(),
    );
  }
}










/*
import 'package:flutter/material.dart';
import 'home.dart';
import 'style.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Athar Thrift',
      home: Home(),
    );
  }
}*/