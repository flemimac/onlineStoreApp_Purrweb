// ignore_for_file: sort_child_properties_last

import 'package:flutter/material.dart';

import '../data/product_data.dart';

import '../designs/svg.dart';
import 'components/components.dart';

class HomePageScreen extends StatefulWidget {
  const HomePageScreen({super.key});

  @override
  State<HomePageScreen> createState() => _HomePageScreenState();
}

class _HomePageScreenState extends State<HomePageScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: ListView(
          physics: const ClampingScrollPhysics(),
          children: [
            MainCarouselBlock(),
            SizedBox(height: 25),
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: CategoryBlock(),
            ),
            SizedBox(height: 25),
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: ProductsLineBlocks(
                title: 'Новинки',
                gradientColorFirst: Color(0xFFE4FEF9),
                gradientColorSecond: Color(0xFF66F6DC),
                products: ProductsData.newProducts,
              ),
            ),
            SizedBox(height: 25),
            SurveyBlock(),
            SizedBox(height: 25),
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: ProductsLineBlocks(
                title: 'Акции',
                gradientColorFirst: Color(0xFFFFC0E1),
                gradientColorSecond: Color(0xFFF02980),
                products: ProductsData.saleProducts,
              ),
            ),
            SizedBox(height: 25),
            FunctionsBlock(),
            SizedBox(height: 25),
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: ProductsLineBlocks(
                title: 'Хиты',
                gradientColorFirst: Color(0xFFF86614),
                gradientColorSecond: Color(0xFFFCBC5C),
                products: ProductsData.hitsProducts,
              ),
            ),
            SizedBox(height: 25),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: Color(0xFF000000),
          unselectedItemColor: Color(0xFF70757F),
          items: <BottomNavigationBarItem>[
            BottomNavigationBarItem(icon: houseIcon, label: 'Главная'),
            BottomNavigationBarItem(
              icon: magnifyingGlassIcon,
              label: 'Каталог',
            ),
            BottomNavigationBarItem(
              icon: shoppingCartSimpleIcon,
              label: 'Корзина',
            ),
            BottomNavigationBarItem(icon: userIcon, label: 'Профиль'),
          ],
        ),
      ),
    );
  }
}
