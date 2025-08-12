import 'package:flutter/material.dart';

class Countries extends StatefulWidget {
  const Countries({super.key});

  @override
  _CountriesState createState() => _CountriesState();
}

class _CountriesState extends State<Countries> {
  int _selectedIndex = 1;
  String _searchTerm = '';

  final List<Map<String, String>> allCountries = [
    {'name': 'Saudi Arabia', 'continent': 'Gulf Region', 'flag': '🇸🇦'},
    {'name': 'United Arab Emirates', 'continent': 'Gulf Region', 'flag': '🇦🇪'},
    {'name': 'Qatar', 'continent': 'Gulf Region', 'flag': '🇶🇦'},
    {'name': 'Kuwait', 'continent': 'Gulf Region', 'flag': '🇰🇼'},
    {'name': 'Bahrain', 'continent': 'Gulf Region', 'flag': '🇧🇭'},
    {'name': 'Oman', 'continent': 'Gulf Region', 'flag': '🇴🇲'},
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    if (index == 0) {
      Navigator.pushNamed(context, '/home');
    } else if (index == 1) {
      Navigator.pushNamed(context, '/countries');
    } else if (index == 2) {
      Navigator.pushNamed(context, '/profile');
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredCountries = allCountries.where((country) {
      return country['name']!.toLowerCase().contains(_searchTerm.toLowerCase());
    }).toList();

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(Icons.search),
                  Icon(Icons.more_vert),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text('Countries',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                onChanged: (value) {
                  setState(() {
                    _searchTerm = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search countries',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  filled: true,
                  fillColor: Colors.grey[200],
                ),
              ),
            ),
            Expanded(
              child: ListView.separated(
                itemCount: filteredCountries.length,
                separatorBuilder: (context, index) => Divider(),
                itemBuilder: (context, index) {
                  final country = filteredCountries[index];
                  return ListTile(
                    leading: Text(
                      country['flag']!,
                      style: TextStyle(fontSize: 28),
                    ),
                    title: Text(country['name']!),
                    subtitle: Text(country['continent']!),
                    trailing: Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        '/country',
                        arguments: country['name'],
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.public),
            label: 'Countries',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        onTap: _onItemTapped,
      ),
    );
  }
}
