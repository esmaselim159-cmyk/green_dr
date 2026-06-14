import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'search_screen.dart';
import 'profile_screen.dart';
import 'my_plants_screen.dart';
import 'result_screen.dart'; // ← غيّرنا DetailsScreen لـ ResultScreen

class MainWrapper extends StatefulWidget {
  const MainWrapper({super.key});

  // ← static method للانتقال للـ Result من أي مكان
  static void navigateToResult(BuildContext context) {
    final state = context.findAncestorStateOfType<_MainWrapperState>();
    state?.jumpToResult();
  }

  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  int _currentIndex = 0;

  /*
   * Explicit Viewport State Modifier.
   * Forces mutation of the active viewport pointer down to the index tracking
   * the deep-diagnostic payload module.
   */
  void jumpToResult() {
    setState(() => _currentIndex = 4);
  }

  final List<String> _titles = [
    'Home', 'Search', 'My Plants', 'Profile', 'Diagnosis Result',
  ];

  final List<Widget> _pages = [
    const HomeScreen(),
    const SearchScreen(),
    const MyPlantsScreen(),
    const ProfileScreen(),
    const ResultScreen(), // ← الآن Index 4 = ResultScreen ✓
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _titles[_currentIndex],
          style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      /*
       * Layered Multi-Page Composition Container.
       * Uses an IndexedStack layout to hold static reference states for child trees,
       * preventing structural lifecycle destruction when flipping viewports.
       */
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: theme.colorScheme.primary,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), activeIcon: Icon(Icons.search_rounded), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.yard_outlined), activeIcon: Icon(Icons.yard), label: 'My Plants'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person), label: 'Profile'),
          BottomNavigationBarItem(icon: Icon(Icons.analytics_outlined), activeIcon: Icon(Icons.analytics), label: 'Result'),
        ],
      ),
    );
  }
}