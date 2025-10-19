import 'package:flutter/material.dart';
import 'package:learn_football/features/favourite/presentation/views/favourite_view.dart';
import 'package:learn_football/features/home/presentation/views/homeview.dart';
import 'package:learn_football/features/search/presentation/views/search_view.dart';

class NormalBottom extends StatefulWidget {
  @override
  _NormalBottomState createState() => _NormalBottomState();
  
}

class _NormalBottomState extends State<NormalBottom> {
  int _currentIndix=0;
  List<Widget> _options=<Widget>[
    Homeview(),
    SearchView(),
    FavoritesView()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _options.elementAt(_currentIndix),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
           BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favorites'),
          // BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Profil'),
          // BottomNavigationBarItem(icon: Icon(Icons.message),label: 'Message'),
        ],
        currentIndex: _currentIndix,
        selectedItemColor: Colors.deepOrange,
        unselectedItemColor: Colors.blueGrey,
        onTap: changeIndex,
      ),
    );
  }
  void changeIndex(value)
  {
    setState(() {
      _currentIndix=value;
    });
  }
}
