import 'package:flutter/material.dart';

import '../../designs/styles.dart';

class PageCard extends StatelessWidget {
  const PageCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 360,
      child: PageView(
        scrollDirection: Axis.horizontal,
        physics: const PageScrollPhysics(),
        children: [
          _productCard(
            imagePath: 'assets/images/serum.png',
            title: 'Скидка - 15%',
            description: 'Сыворотка \nHA EYE & NECK SERUM',
            textButton: 'Перейти к акции',
          ),
          _productCard(
            imagePath: 'assets/images/care.png',
            title: '5 средств',
            description: 'Для ухода за сухой \nкожей зимой',
            textButton: 'К разделу',
          ),
          _productCard(
            imagePath: 'assets/images/care2.png',
            title: 'Мужской уход',
            description: 'Для чувствительной \nи проблемной кожи',
            textButton: 'К разделу',
          ),
        ],
      ),
    );
  }

  Widget _productCard({
    required String imagePath,
    required String title,
    required String description,
    required String textButton,
  }) {
    return Container(
      child: Stack(
        children: [
          Image.asset(
            imagePath,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.005),
                  Colors.black.withOpacity(0.35),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(title, style: productCardDiscountStyle),

                const SizedBox(height: 8),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(description, style: productCardDescriptionStyle),
                    InkWell(
                      onTap: () {},
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(3),
                          border: Border.all(width: 1, color: Colors.white),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Text(
                            textButton,
                            style: productCardButtonStyle,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
