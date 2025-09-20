import 'package:flutter/material.dart';

import '../../../designs/styles.dart';

class MainCarouselBlock extends StatelessWidget {
  const MainCarouselBlock({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 360,
      child: PageView(
        scrollDirection: Axis.horizontal,
        physics: const PageScrollPhysics(),
        children: [
          _productCard(
            imagePath: 'assets/images/mainCarouselImages/serum.png',
            title: 'Скидка - 15%',
            description: 'Сыворотка \nHA EYE & NECK SERUM',
            textButton: 'Перейти к акции',
          ),
          _productCard(
            imagePath: 'assets/images/mainCarouselImages/care.png',
            title: '5 средств',
            description: 'Для ухода за сухой \nкожей зимой',
            textButton: 'К разделу',
          ),
          _productCard(
            imagePath: 'assets/images/mainCarouselImages/care2.png',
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
    return Stack(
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
              colors: [Color(0x01000000), Color(0x59000000)],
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
                        child: Text(textButton, style: productCardButtonStyle),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
