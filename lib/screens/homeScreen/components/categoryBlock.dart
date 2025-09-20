import 'package:flutter/material.dart';

import '../../../designs/styles.dart';

class CategoryBlock extends StatelessWidget {
  const CategoryBlock({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _categoryCard(
            image: 'assets/images/categoryImages/set.png',
            title: 'Наборы',
          ),
          _categoryCard(
            image: 'assets/images/categoryImages/forFace.png',
            title: 'Для лица',
          ),
          _categoryCard(
            image: 'assets/images/categoryImages/forEye.png',
            title: 'Для глаз',
          ),
          _categoryCard(
            image: 'assets/images/categoryImages/forBody.png',
            title: 'Для тела',
          ),
          _categoryCard(
            image: 'assets/images/categoryImages/wash.png',
            title: 'Умывание',
          ),
        ],
      ),
    );
  }

  Widget _categoryCard({required String image, required String title}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 72,
            width: 72,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[300]!, width: 1),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(image, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 8),
          Text(title, style: categoryTitleStyle),
        ],
      ),
    );
  }
}
