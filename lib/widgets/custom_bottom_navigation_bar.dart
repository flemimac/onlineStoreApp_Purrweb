import 'package:flutter/material.dart';
import '../designs/svg.dart';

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
}
