import 'package:flutter/material.dart';

import '../../../designs/styles.dart';

class SurveyBlock extends StatelessWidget {
  const SurveyBlock({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Transform.rotate(
          angle: 3.14,
          child: Image.asset(
            'assets/images/background.png',
            opacity: const AlwaysStoppedAnimation(.4),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            spacing: 25,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Моя схема домашнего ухода',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontFamily: 'Raleway-Bold',
                ),
              ),
              SizedBox(
                height: 115,
                child: ListView(
                  physics: const ClampingScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  children: [
                    _productCard(
                      image: 'assets/images/surveyImages/demakiyazh.png',
                      title: 'Демакияж',
                    ),
                    _productCard(
                      image: 'assets/images/surveyImages/cleansing.png',
                      title: 'Очищение',
                    ),
                    _productCard(
                      image: 'assets/images/surveyImages/serum.png',
                      title: 'Сыворотка',
                    ),
                    _productCard(
                      image: 'assets/images/surveyImages/cream.png',
                      title: 'Дневной крем',
                    ),
                    _productCard(
                      image: 'assets/images/surveyImages/cleansing.png',
                      title: 'Очищение',
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Ответье на 10 вопросов, \nи мы подберем нужный уход',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 13,
                      fontFamily: 'Raleway-Medium',
                    ),
                  ),
                  InkWell(
                    onTap: () {},
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 23,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2B2B2B),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: const Color(0xFF2B2B2B)),
                      ),
                      child: Text(
                        'Пройти тест',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontFamily: 'Raleway-SemiBold',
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
    );
  }

  Widget _productCard({required String image, required String title}) {
    return Container(
      padding: EdgeInsets.only(right: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 3,
        children: [
          InkWell(
            onTap: () {},
            child: Container(
              height: 75,
              width: 80,
              decoration: BoxDecoration(
                color: Color(0xFFF4F4F4),
                borderRadius: BorderRadius.circular(6),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Image.asset(image, fit: BoxFit.cover),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(title, style: surveyTitleStyle),
        ],
      ),
    );
  }
}
