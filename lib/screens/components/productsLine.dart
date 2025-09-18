import 'package:flutter/material.dart';

import '../../designs/styles.dart';

class ProductsLine extends StatelessWidget {
  const ProductsLine({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 20,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontFamily: 'Raleway-SemiBold',
              ),
            ),
            Container(
              height: 4,
              width: 118,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(1),
                gradient: const LinearGradient(
                  colors: [Color(0xFFE4FEF9), Color(0xFF66F6DC)],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
            ),
          ],
        ),
        SizedBox(
          height: 300,
          child: ListView(
            physics: const ClampingScrollPhysics(),

            scrollDirection: Axis.horizontal,
            children: [
              _productCard(
                image: 'assets/images/serum2.png',
                title: 'Сыворотка',
                description: 'Unstress Total \nSerenity Serum',
                price: '10 195',
              ),
              _productCard(
                image: 'assets/images/tonic.png',
                title: 'Тоник',
                description: 'Unstress Revitalizing \nToner',
                price: '3095',
              ),
              _productCard(
                image: 'assets/images/tonic.png',
                title: 'Тоник',
                description: 'Unstress Revitalizing \nToner',
                price: '3095',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _productCard({
    required String image,
    required String title,
    required String description,
    required String price,
  }) {
    return Container(
      padding: EdgeInsets.only(right: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 3,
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
              Text(description, style: categoryTitleStyle),
              SizedBox(height: 8),
              Text('$price ₽', style: categoryTitleStyle),
            ],
          ),
        ],
      ),
    );
  }
}
