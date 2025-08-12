import 'package:flutter/material.dart';

class Law extends StatelessWidget {
  const Law({super.key});

  @override
  Widget build(BuildContext context) {
    final Map<String, String> law = ModalRoute.of(context)!.settings.arguments as Map<String, String>;

    return Scaffold(
      appBar: AppBar(title: Text(law['title']!)),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Text(law['description']!, style: TextStyle(fontSize: 16)),
      ),
    );
  }
}