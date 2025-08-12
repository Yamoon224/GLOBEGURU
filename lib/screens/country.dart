import 'package:flutter/material.dart';

class Country extends StatelessWidget {
  Country({super.key});

  final Map<String, String> lawSummaries = {
    'Dress Code': 'Indecent public dress is prohibited at cultural sites.',
    'Noise Regulations': 'Excessive noise in residential areas may result in fines.',
    'Littering': 'Fines are imposed for littering in public places.',
    'Alcohol Consumption': 'Drinking alcohol in public spaces is restricted in many areas.'
  };


  @override
  Widget build(BuildContext context) {
    final String country = ModalRoute.of(context)!.settings.arguments as String;

    return Scaffold(
      appBar: AppBar(title: Text(country)),
      body: ListView(
        children: lawSummaries.entries.map((entry) {
          return ListTile(
            title: Text(entry.key),
            subtitle: Text(entry.value),
            onTap: () => Navigator.pushNamed(context, '/law', arguments: {'title': entry.key, 'description': entry.value}),
          );
        }).toList(),
      ),
    );
  }
}