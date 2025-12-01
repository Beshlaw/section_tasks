import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:learning/Screens/favourite_screen.dart';
import 'package:learning/Screens/home_screen.dart';
import 'package:learning/Screens/search_screen.dart';
// import 'package:learning/Screens/user_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  static const String routeName = '/Main_screen';

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  final List<Widget> _screens = [
    Homescreen(), FavouriteScreen(),
    //  UserScreen()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.5),
              spreadRadius: 2,
              blurRadius: 16,
              offset: Offset(0, 0),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16),
            child: GNav(
              haptic: true,
              gap: 4,
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              duration: Duration(milliseconds: 400),
              tabBackgroundColor: Colors.blue[100]!,
              activeColor: Colors.blueAccent,
              selectedIndex: _selectedIndex,
              onTabChange: (value) {
                setState(() {
                  _selectedIndex = value;
                });
              },
              tabs: [
                GButton(icon: CupertinoIcons.home, text: 'Home'),
                GButton(icon: CupertinoIcons.heart, text: 'Favorites'),
                // GButton(icon: CupertinoIcons.person, text: 'Profile'),
              ],
            ),
          ),
        ),
      ),
      drawer: Drawer(),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 2,
        leading: Builder(
          builder: (context) => InkWell(
            onTap: () => Scaffold.of(context).openDrawer(),
            child: Icon(Icons.menu_book),
          ),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.notifications)),
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, SearchScreen.routeName);
            },
            icon: Icon(Icons.search),
          ),
        ],
        centerTitle: true,
        title: Text(
          'FilmKu',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      body: _screens[_selectedIndex],
    );
  }
}
