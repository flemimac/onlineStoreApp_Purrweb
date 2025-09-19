import 'package:flutter/material.dart';

import '../../designs/styles.dart';
import '../../models/products.dart';

class ProductsLineBlocks extends StatelessWidget {
  const ProductsLineBlocks({
    super.key,
    required this.title,
    required this.gradientColorFirst,
    required this.gradientColorSecond,
    required this.products,
  });

  final String title;
  final Color gradientColorFirst;
  final Color gradientColorSecond;
  final List<Product> products;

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
                gradient: LinearGradient(
                  // colors: [Color(0xFFE4FEF9), Color(0xFF66F6DC)],
                  colors: [gradientColorFirst, gradientColorSecond],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
            ),
          ],
        ),
        SizedBox(
          height: 310,
          child: ListView(
            physics: const ClampingScrollPhysics(),
            scrollDirection: Axis.horizontal,
            children: [
              for (var product in products)
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: _productCard(
                    image: product.image,
                    title: product.title,
                    description: product.description,
                    price: product.price,
                    oldPrice: product.oldPrice,
                  ),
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
    String oldPrice = '',
  }) {
    return InkWell(
      onTap: () {},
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
              Text(description, style: productCardLineDescriptionStyle),
              SizedBox(height: 8),
              Row(
                spacing: 8,
                children: [
                  Text('$price ₽', style: productCardLinePriceStyle),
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
