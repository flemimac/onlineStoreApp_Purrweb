import 'package:flutter/material.dart';

import 'catalogScreen/catalogPage_screen.dart';
import 'homeScreen/homePage_screen.dart';

import 'typeSkinScreen.dart';
import 'toolsScreen.dart';

import '../widgets/custom_bottom_navigation_bar.dart';
import '../designs/responsive.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  Widget _currentScreen = HomePageScreen();

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
      if (index == 0) _currentScreen = HomePageScreen();
      if (index == 1) {
        _currentScreen = CatalogPageScreen(
          onTypeSkinPressed: _showTypeSkinScreen,
        );
      }
      if (index == 2) {
        _currentScreen = Container(
          color: Colors.white,
          child: Center(child: Text('Корзина')),
        );
      }
      if (index == 3) {
        _currentScreen = Container(
          color: Colors.white,
          child: Center(child: Text('Профиль')),
        );
      }
    });
  }

  void _showTypeSkinScreen() {
    setState(() {
      _currentScreen = TypeSkinScreen(
        onBackPressed: () {
          setState(() {
            _currentScreen = CatalogPageScreen(
              onTypeSkinPressed: _showTypeSkinScreen,
            );
          });
        },
        onToolsPressed: _showToolsScreen,
      );
    });
  }

  void _showToolsScreen() {
    setState(() {
      _currentScreen = ToolsScreen(
        onBackPressed: () {
          setState(() {
            _currentScreen = TypeSkinScreen(
              onBackPressed: () {
                setState(() {
                  _currentScreen = CatalogPageScreen(
                    onTypeSkinPressed: _showTypeSkinScreen,
                  );
                });
              },
              onToolsPressed: _showToolsScreen,
            );
          });
        },
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobile: _buildMobileLayout(context),
      tablet: _buildTabletLayout(context),
      desktop: _buildDesktopLayout(context),
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(child: _currentScreen),
      bottomNavigationBar: CustomBottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }

  Widget _buildTabletLayout(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(child: _currentScreen),
      bottomNavigationBar: CustomBottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(child: _currentScreen),
      bottomNavigationBar: CustomBottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}
