import 'package:flutter/material.dart';
import 'package:onlinestore_purrweb/screens/filterScreen.dart';

import '../designs/styles.dart';
import '../designs/svg.dart';

class ToolsScreen extends StatefulWidget {
  final VoidCallback onBackPressed;

  const ToolsScreen({super.key, required this.onBackPressed});

  @override
  State<ToolsScreen> createState() => _ToolsScreenState();
}

class _ToolsScreenState extends State<ToolsScreen> {
  int _selectedIndex = 0;
  final List<String> _buttonTitles = ['Очищение', 'Увлажнение', 'Регенерация'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(top: 30, left: 15, right: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                onTap: widget.onBackPressed,
                child: Icon(Icons.arrow_back_ios),
              ),
              SizedBox(height: 12),
              Text('Средства \nдля жирной кожи', style: toolsTitleStyle),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('28 продуктов', style: toolsDescriptionStyle),
                  InkWell(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => FilterScreen()),
                      );
                    },
                    child: filterIcon,
                  ),
                ],
              ),
              SizedBox(height: 16),
              SizedBox(
                height: 44,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    for (int i = 0; i < _buttonTitles.length; i++)
                      Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              _selectedIndex = i;
                            });
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: _selectedIndex == i
                                  ? Color(0xFF171717)
                                  : Color(0xFFF4F4F4),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: _selectedIndex == i
                                    ? Color(0xFF171717)
                                    : Color(0xFFF4F4F4),
                                width: 1,
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 10,
                                horizontal: 16,
                              ),
                              child: Center(
                                child: Text(
                                  _buttonTitles[i],
                                  style: TextStyle(
                                    color: _selectedIndex == i
                                        ? Colors.white
                                        : Colors.black,
                                    fontSize: 14,
                                    fontFamily: 'Raleway-Medium',
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              Expanded(
                child: GridView.extent(
                  maxCrossAxisExtent: 187,
                  childAspectRatio: 0.6,
                  mainAxisSpacing: 23,
                  crossAxisSpacing: 18,
                  children: [
                    _productCard(
                      image: 'assets/images/newImages/serum2.png',
                      title: 'Сыоротка',
                      description: 'Unstress Total \nSerenity Serum',
                      price: '10 195',
                    ),
                    _productCard(
                      image: 'assets/images/newImages/serum2.png',
                      title: 'Сыоротка',
                      description: 'Unstress Total \nSerenity Serum',
                      price: '10 195',
                    ),
                    _productCard(
                      image: 'assets/images/newImages/serum2.png',
                      title: 'Сыоротка',
                      description: 'Unstress Total \nSerenity Serum',
                      price: '10 195',
                    ),
                    _productCard(
                      image: 'assets/images/newImages/serum2.png',
                      title: 'Сыоротка',
                      description: 'Unstress Total \nSerenity Serum',
                      price: '10 195',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _productCard({
    required String image,
    required String title,
    required String description,
    required String price,
    String oldPrice = '',
  }) {
    return InkWell(
      onTap: () {},
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 187,
            width: 161,
            decoration: BoxDecoration(
              color: Color(0xFFF4F4F4),
              borderRadius: BorderRadius.circular(15),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(image),
            ),
          ),
          const SizedBox(height: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: productCardLineTitleStyle),
              SizedBox(height: 2),
              Text(description, style: productCardLineDescriptionStyle),
              SizedBox(height: 8),
              Row(
                children: [
                  Text('$price ₽', style: productCardLinePriceStyle),
                  SizedBox(width: 8),
                  oldPrice.isNotEmpty
                      ? Text('$oldPrice ₽', style: productCardLineOldPriceStyle)
                      : const SizedBox.shrink(),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
