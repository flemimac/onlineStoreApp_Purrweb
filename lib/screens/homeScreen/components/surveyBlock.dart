import 'package:flutter/material.dart';

import '../../../designs/styles.dart';
import '../../../designs/responsive.dart';

class SurveyBlock extends StatelessWidget {
  const SurveyBlock({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobile: _buildMobileLayout(context),
      tablet: _buildTabletLayout(context),
      desktop: _buildDesktopLayout(context),
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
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
                style: ResponsiveTextStyles.headStyle(context),
              ),
              SizedBox(
                height: 115,
                child: ListView(
                  physics: const ClampingScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  children: [
                    _productCard(
                      context: context,
                      image: 'assets/images/surveyImages/demakiyazh.png',
                      title: 'Демакияж',
                    ),
                    _productCard(
                      context: context,
                      image: 'assets/images/surveyImages/cleansing.png',
                      title: 'Очищение',
                    ),
                    _productCard(
                      context: context,
                      image: 'assets/images/surveyImages/serum.png',
                      title: 'Сыворотка',
                    ),
                    _productCard(
                      context: context,
                      image: 'assets/images/surveyImages/cream.png',
                      title: 'Дневной крем',
                    ),
                    _productCard(
                      context: context,
                      image: 'assets/images/surveyImages/cleansing.png',
                      title: 'Очищение',
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'Ответье на 10 вопросов, \nи мы подберем нужный уход',
                      style: ResponsiveTextStyles.functionsBlockTitleStyle(
                          context),
                    ),
                  ),
                  SizedBox(
                      width: ResponsiveHelper.getResponsiveValue(
                    context,
                    mobile: 8.0,
                    tablet: 12.0,
                    desktop: 16.0,
                    largeDesktop: 20.0,
                  )),
                  InkWell(
                    onTap: () {},
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        vertical: ResponsiveHelper.getResponsiveValue(
                          context,
                          mobile: 12.0,
                          tablet: 14.0,
                          desktop: 16.0,
                          largeDesktop: 18.0,
                        ),
                        horizontal: ResponsiveHelper.getResponsiveValue(
                          context,
                          mobile: 23.0,
                          tablet: 28.0,
                          desktop: 32.0,
                          largeDesktop: 36.0,
                        ),
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2B2B2B),
                        borderRadius: BorderRadius.circular(
                            ResponsiveHelper.getResponsiveValue(
                          context,
                          mobile: 6.0,
                          tablet: 8.0,
                          desktop: 10.0,
                          largeDesktop: 12.0,
                        )),
                        border: Border.all(color: const Color(0xFF2B2B2B)),
                      ),
                      child: Text(
                        'Пройти тест',
                        style:
                            ResponsiveTextStyles.productCardButtonStyle(context)
                                .copyWith(
                          color: Colors.white,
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

  Widget _buildTabletLayout(BuildContext context) {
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
          padding: EdgeInsets.all(ResponsiveHelper.getResponsiveValue(
            context,
            mobile: 25.0,
            tablet: 32.0,
            desktop: 40.0,
            largeDesktop: 48.0,
          )),
          child: Column(
            spacing: ResponsiveHelper.getResponsiveValue(
              context,
              mobile: 25.0,
              tablet: 32.0,
              desktop: 40.0,
              largeDesktop: 48.0,
            ),
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Моя схема домашнего ухода',
                style: ResponsiveTextStyles.headStyle(context),
              ),
              SizedBox(
                height: ResponsiveHelper.getResponsiveValue(
                  context,
                  mobile: 115.0,
                  tablet: 140.0,
                  desktop: 160.0,
                  largeDesktop: 180.0,
                ),
                child: ListView(
                  physics: const ClampingScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  children: [
                    _productCard(
                      context: context,
                      image: 'assets/images/surveyImages/demakiyazh.png',
                      title: 'Демакияж',
                    ),
                    _productCard(
                      context: context,
                      image: 'assets/images/surveyImages/cleansing.png',
                      title: 'Очищение',
                    ),
                    _productCard(
                      context: context,
                      image: 'assets/images/surveyImages/serum.png',
                      title: 'Сыворотка',
                    ),
                    _productCard(
                      context: context,
                      image: 'assets/images/surveyImages/cream.png',
                      title: 'Дневной крем',
                    ),
                    _productCard(
                      context: context,
                      image: 'assets/images/surveyImages/cleansing.png',
                      title: 'Очищение',
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'Ответье на 10 вопросов, \nи мы подберем нужный уход',
                      style: ResponsiveTextStyles.functionsBlockTitleStyle(
                          context),
                    ),
                  ),
                  SizedBox(
                      width: ResponsiveHelper.getResponsiveValue(
                    context,
                    mobile: 8.0,
                    tablet: 12.0,
                    desktop: 16.0,
                    largeDesktop: 20.0,
                  )),
                  InkWell(
                    onTap: () {},
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        vertical: ResponsiveHelper.getResponsiveValue(
                          context,
                          mobile: 12.0,
                          tablet: 14.0,
                          desktop: 16.0,
                          largeDesktop: 18.0,
                        ),
                        horizontal: ResponsiveHelper.getResponsiveValue(
                          context,
                          mobile: 23.0,
                          tablet: 28.0,
                          desktop: 32.0,
                          largeDesktop: 36.0,
                        ),
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2B2B2B),
                        borderRadius: BorderRadius.circular(
                            ResponsiveHelper.getResponsiveValue(
                          context,
                          mobile: 6.0,
                          tablet: 8.0,
                          desktop: 10.0,
                          largeDesktop: 12.0,
                        )),
                        border: Border.all(color: const Color(0xFF2B2B2B)),
                      ),
                      child: Text(
                        'Пройти тест',
                        style:
                            ResponsiveTextStyles.productCardButtonStyle(context)
                                .copyWith(
                          color: Colors.white,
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

  Widget _buildDesktopLayout(BuildContext context) {
    return Center(
      child: Container(
        width: MediaQuery.of(context).size.width * 0.8,
        constraints: BoxConstraints(maxWidth: 1000),
        child: Stack(
          children: [
            Transform.rotate(
              angle: 3.14,
              child: Image.asset(
                'assets/images/background.png',
                opacity: const AlwaysStoppedAnimation(.4),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(ResponsiveHelper.getResponsiveValue(
                context,
                mobile: 25.0,
                tablet: 32.0,
                desktop: 40.0,
                largeDesktop: 48.0,
              )),
              child: Column(
                spacing: ResponsiveHelper.getResponsiveValue(
                  context,
                  mobile: 25.0,
                  tablet: 32.0,
                  desktop: 40.0,
                  largeDesktop: 48.0,
                ),
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Моя схема домашнего ухода',
                    style: ResponsiveTextStyles.headStyle(context),
                  ),
                  SizedBox(
                    height: ResponsiveHelper.getResponsiveValue(
                      context,
                      mobile: 115.0,
                      tablet: 140.0,
                      desktop: 160.0,
                      largeDesktop: 180.0,
                    ),
                    child: ListView(
                      physics: const ClampingScrollPhysics(),
                      scrollDirection: Axis.horizontal,
                      children: [
                        _productCard(
                          context: context,
                          image: 'assets/images/surveyImages/demakiyazh.png',
                          title: 'Демакияж',
                        ),
                        _productCard(
                          context: context,
                          image: 'assets/images/surveyImages/cleansing.png',
                          title: 'Очищение',
                        ),
                        _productCard(
                          context: context,
                          image: 'assets/images/surveyImages/serum.png',
                          title: 'Сыворотка',
                        ),
                        _productCard(
                          context: context,
                          image: 'assets/images/surveyImages/cream.png',
                          title: 'Дневной крем',
                        ),
                        _productCard(
                          context: context,
                          image: 'assets/images/surveyImages/cleansing.png',
                          title: 'Очищение',
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          'Ответье на 10 вопросов, \nи мы подберем нужный уход',
                          style: ResponsiveTextStyles.functionsBlockTitleStyle(
                              context),
                        ),
                      ),
                      SizedBox(
                          width: ResponsiveHelper.getResponsiveValue(
                        context,
                        mobile: 8.0,
                        tablet: 12.0,
                        desktop: 16.0,
                        largeDesktop: 20.0,
                      )),
                      InkWell(
                        onTap: () {},
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            vertical: ResponsiveHelper.getResponsiveValue(
                              context,
                              mobile: 12.0,
                              tablet: 14.0,
                              desktop: 16.0,
                              largeDesktop: 18.0,
                            ),
                            horizontal: ResponsiveHelper.getResponsiveValue(
                              context,
                              mobile: 23.0,
                              tablet: 28.0,
                              desktop: 32.0,
                              largeDesktop: 36.0,
                            ),
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF2B2B2B),
                            borderRadius: BorderRadius.circular(
                                ResponsiveHelper.getResponsiveValue(
                              context,
                              mobile: 6.0,
                              tablet: 8.0,
                              desktop: 10.0,
                              largeDesktop: 12.0,
                            )),
                            border: Border.all(color: const Color(0xFF2B2B2B)),
                          ),
                          child: Text(
                            'Пройти тест',
                            style: ResponsiveTextStyles.productCardButtonStyle(
                                    context)
                                .copyWith(
                              color: Colors.white,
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
      ),
    );
  }

  Widget _productCard(
      {required BuildContext context,
      required String image,
      required String title}) {
    final cardSize = ResponsiveHelper.getResponsiveValue(
      context,
      mobile: 75.0,
      tablet: 90.0,
      desktop: 100.0,
      largeDesktop: 110.0,
    );

    return Container(
      padding: EdgeInsets.only(
          right: ResponsiveHelper.getResponsiveValue(
        context,
        mobile: 12.0,
        tablet: 16.0,
        desktop: 20.0,
        largeDesktop: 24.0,
      )),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 3,
        children: [
          InkWell(
            onTap: () {},
            child: Container(
              height: cardSize,
              width: cardSize + 5,
              decoration: BoxDecoration(
                color: Color(0xFFF4F4F4),
                borderRadius:
                    BorderRadius.circular(ResponsiveHelper.getResponsiveValue(
                  context,
                  mobile: 6.0,
                  tablet: 8.0,
                  desktop: 10.0,
                  largeDesktop: 12.0,
                )),
              ),
              child: ClipRRect(
                borderRadius:
                    BorderRadius.circular(ResponsiveHelper.getResponsiveValue(
                  context,
                  mobile: 6.0,
                  tablet: 8.0,
                  desktop: 10.0,
                  largeDesktop: 12.0,
                )),
                child: Image.asset(
                  image,
                  fit: BoxFit.cover,
                  filterQuality: FilterQuality.high,
                ),
              ),
            ),
          ),
          SizedBox(
              height: ResponsiveHelper.getResponsiveValue(
            context,
            mobile: 10.0,
            tablet: 12.0,
            desktop: 14.0,
            largeDesktop: 16.0,
          )),
          Text(title, style: ResponsiveTextStyles.surveyTitleStyle(context)),
        ],
      ),
    );
  }
}
