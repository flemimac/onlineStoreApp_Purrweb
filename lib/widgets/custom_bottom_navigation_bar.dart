import 'package:flutter/material.dart';
import '../designs/svg.dart';
import '../designs/responsive.dart';

class CustomBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobile: _buildMobileNavigation(context),
      tablet: _buildTabletNavigation(context),
      desktop: _buildDesktopNavigation(context),
    );
  }

  Widget _buildMobileNavigation(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Color(0x1A000000), width: 1)),
      ),
      child: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        enableFeedback: false,
        backgroundColor: Colors.white,
        selectedItemColor: Color(0xFF000000),
        unselectedItemColor: Color(0xFF70757F),
        currentIndex: currentIndex,
        onTap: onTap,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: houseIcon, label: 'Главная'),
          BottomNavigationBarItem(icon: magnifyingGlassIcon, label: 'Каталог'),
          BottomNavigationBarItem(
            icon: shoppingCartSimpleIcon,
            label: 'Корзина',
          ),
          BottomNavigationBarItem(icon: userIcon, label: 'Профиль'),
        ],
      ),
    );
  }

  Widget _buildTabletNavigation(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Color(0x1A000000), width: 1)),
      ),
      child: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        enableFeedback: false,
        backgroundColor: Colors.white,
        selectedItemColor: Color(0xFF000000),
        unselectedItemColor: Color(0xFF70757F),
        currentIndex: currentIndex,
        onTap: onTap,
        elevation: 0,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Transform.scale(
              scale: ResponsiveHelper.getResponsiveValue(
                context,
                mobile: 1.0,
                tablet: 1.2,
                desktop: 1.4,
                largeDesktop: 1.6,
              ),
              child: houseIcon,
            ),
            label: 'Главная',
          ),
          BottomNavigationBarItem(
            icon: Transform.scale(
              scale: ResponsiveHelper.getResponsiveValue(
                context,
                mobile: 1.0,
                tablet: 1.2,
                desktop: 1.4,
                largeDesktop: 1.6,
              ),
              child: magnifyingGlassIcon,
            ),
            label: 'Каталог',
          ),
          BottomNavigationBarItem(
            icon: Transform.scale(
              scale: ResponsiveHelper.getResponsiveValue(
                context,
                mobile: 1.0,
                tablet: 1.2,
                desktop: 1.4,
                largeDesktop: 1.6,
              ),
              child: shoppingCartSimpleIcon,
            ),
            label: 'Корзина',
          ),
          BottomNavigationBarItem(
            icon: Transform.scale(
              scale: ResponsiveHelper.getResponsiveValue(
                context,
                mobile: 1.0,
                tablet: 1.2,
                desktop: 1.4,
                largeDesktop: 1.6,
              ),
              child: userIcon,
            ),
            label: 'Профиль',
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopNavigation(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Color(0x1A000000), width: 1)),
      ),
      child: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        enableFeedback: false,
        backgroundColor: Colors.white,
        selectedItemColor: Color(0xFF000000),
        unselectedItemColor: Color(0xFF70757F),
        currentIndex: currentIndex,
        onTap: onTap,
        elevation: 0,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Transform.scale(
              scale: ResponsiveHelper.getResponsiveValue(
                context,
                mobile: 1.0,
                tablet: 1.2,
                desktop: 1.4,
                largeDesktop: 1.6,
              ),
              child: houseIcon,
            ),
            label: 'Главная',
          ),
          BottomNavigationBarItem(
            icon: Transform.scale(
              scale: ResponsiveHelper.getResponsiveValue(
                context,
                mobile: 1.0,
                tablet: 1.2,
                desktop: 1.4,
                largeDesktop: 1.6,
              ),
              child: magnifyingGlassIcon,
            ),
            label: 'Каталог',
          ),
          BottomNavigationBarItem(
            icon: Transform.scale(
              scale: ResponsiveHelper.getResponsiveValue(
                context,
                mobile: 1.0,
                tablet: 1.2,
                desktop: 1.4,
                largeDesktop: 1.6,
              ),
              child: shoppingCartSimpleIcon,
            ),
            label: 'Корзина',
          ),
          BottomNavigationBarItem(
            icon: Transform.scale(
              scale: ResponsiveHelper.getResponsiveValue(
                context,
                mobile: 1.0,
                tablet: 1.2,
                desktop: 1.4,
                largeDesktop: 1.6,
              ),
              child: userIcon,
            ),
            label: 'Профиль',
          ),
        ],
      ),
    );
  }
}
