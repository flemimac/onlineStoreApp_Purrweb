import 'package:flutter/material.dart';

import '../../designs/svg.dart';

class CatalogPageScreen extends StatelessWidget {
  final VoidCallback onTypeSkinPressed;

  const CatalogPageScreen({super.key, required this.onTypeSkinPressed});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(vertical: 13),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: Color(0x33000000),
                            width: 1,
                          ),
                        ),
                      ),
                      child: Row(
                        children: [
                          magnifyingGlassIcon,
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: 'Поиск',
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.zero,
                                isDense: true,
                              ),
                              style: TextStyle(
                                fontSize: 18,
                                fontFamily: 'Raleway-Medium',
                                letterSpacing: 1.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 30),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buttonBlock(title: 'Назначение', onTap: () {}),
                        _buttonBlock(title: 'Тип средства', onTap: () {}),
                        _buttonBlock(
                          title: 'Тип кожи',
                          onTap: onTypeSkinPressed,
                        ),
                        _buttonBlock(title: 'Линия косметики', onTap: () {}),
                        _buttonBlock(title: 'Наборы', onTap: () {}),
                        _buttonBlock(title: 'Акции', onTap: () {}),
                        _buttonBlock(
                          title: 'Консультация \nс косметологом',
                          onTap: () {},
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
              Stack(
                children: [
                  Transform.rotate(
                    angle: 3.14,
                    child: Image.asset(
                      'assets/images/background.png',
                      opacity: const AlwaysStoppedAnimation(.4),
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(25),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Составим схему идеального \nдомашнего ухода',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontFamily: 'Raleway-Bold',
                          ),
                        ),
                        const SizedBox(height: 25),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '10 вопросов о вашей коже',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 13,
                                fontFamily: 'Raleway-Medium',
                              ),
                            ),
                            const SizedBox(height: 16),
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
                                  border: Border.all(
                                    color: const Color(0xFF2B2B2B),
                                  ),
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
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buttonBlock({required String title, required VoidCallback onTap}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 30),
      child: InkWell(
        onTap: onTap,
        child: Text(
          title,
          style: TextStyle(
            fontFamily: 'Raleway-SemiBold',
            fontSize: 20,
            letterSpacing: 1,
          ),
        ),
      ),
    );
  }
}
