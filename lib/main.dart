import 'package:flutter/material.dart';
import 'package:globeguru/screens/countries.dart';
import 'package:globeguru/screens/country.dart';
import 'package:globeguru/screens/law.dart';
import 'package:globeguru/screens/welcome.dart';
import 'package:globeguru/screens/home.dart';
import 'package:globeguru/screens/profile.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Globe.Guru',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => Welcome(),
        '/home': (context) => Home(),
        '/profile': (context) => Profile(),
        '/countries': (context) => Countries(),
        '/country': (context) => Country(),
        '/law': (context) => Law(),
      },
    );
  }
}

