
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'utilities/constants.dart';
import 'screens/search_screen.dart';
import 'screens/favorites_screen.dart';
void main() {
  runApp(const MyApp());
}

// ROOT APPLICATION
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Savour',

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: kSeedColor,
        ),
         appBarTheme: const AppBarTheme(  // APP BAR STYLE FOR ALL SCREENS------------------
          backgroundColor: kAppBarColor, 
          foregroundColor: Colors.white, // title, back arrow and icons in white
          centerTitle: true, // title in the middle
          elevation: 0,
        ),
      ),

      home: const MainScreen(),
    );
  }
}

// MAIN SCREEN: holds the 3 tabs and the bottom navigation bar
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0; // which tab is selected: 0 = Home, 1 = Search, 2 = Favorites

  // the screen for each tab, in the same order as the tabs
  final List<Widget> screens = const [
    HomeScreen(),
    SearchScreen(title: 'Savour'),
    FavoritesScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex], // show the screen of the selected tab

      // BOTTOM NAVIGATION BAR
      bottomNavigationBar: BottomNavigationBar( // New concept: tabs at the bottom
        currentIndex: currentIndex, // highlights the selected tab
        onTap: (index) {
          setState(() {
            currentIndex = index; // switch tab, same idea as the Dice game
          });
        },
        backgroundColor: kCardColor,
        selectedItemColor: kPrimaryColor,
        unselectedItemColor: kSecondaryTextColor,

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favorites'),
        ],
      ),
    );
  }
}

