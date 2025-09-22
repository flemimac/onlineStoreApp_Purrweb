import 'package:flutter/material.dart';

import '../../../designs/styles.dart';
import '../../../designs/responsive.dart';

class MainCarouselBlock extends StatelessWidget {
  const MainCarouselBlock({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobile: _buildMobileCarousel(context),
      tablet: _buildTabletCarousel(context),
      desktop: _buildDesktopCarousel(context),
    );
  }

  Widget _buildMobileCarousel(BuildContext context) {
    return SizedBox(
      height: 360,
      child: PageView(
        scrollDirection: Axis.horizontal,
        physics: const PageScrollPhysics(),
        children: [
          _productCard(
            context: context,
            imagePath: 'assets/images/mainCarouselImages/serum.png',
            title: 'Скидка - 15%',
            description: 'Сыворотка \nHA EYE & NECK SERUM',
            textButton: 'Перейти к акции',
          ),
          _productCard(
            context: context,
            imagePath: 'assets/images/mainCarouselImages/care.png',
            title: '5 средств',
            description: 'Для ухода за сухой \nкожей зимой',
            textButton: 'К разделу',
          ),
          _productCard(
            context: context,
            imagePath: 'assets/images/mainCarouselImages/care2.png',
            title: 'Мужской уход',
            description: 'Для чувствительной \nи проблемной кожи',
            textButton: 'К разделу',
          ),
        ],
      ),
    );
  }

  Widget _buildTabletCarousel(BuildContext context) {
    return SizedBox(
      height: ResponsiveHelper.getResponsiveValue(
        context,
        mobile: 360.0,
        tablet: 420.0,
        desktop: 480.0,
        largeDesktop: 540.0,
      ),
      child: PageView(
        scrollDirection: Axis.horizontal,
        physics: const PageScrollPhysics(),
        children: [
          _productCard(
            context: context,
            imagePath: 'assets/images/mainCarouselImages/serum.png',
            title: 'Скидка - 15%',
            description: 'Сыворотка \nHA EYE & NECK SERUM',
            textButton: 'Перейти к акции',
          ),
          _productCard(
            context: context,
            imagePath: 'assets/images/mainCarouselImages/care.png',
            title: '5 средств',
            description: 'Для ухода за сухой \nкожей зимой',
            textButton: 'К разделу',
          ),
          _productCard(
            context: context,
            imagePath: 'assets/images/mainCarouselImages/care2.png',
            title: 'Мужской уход',
            description: 'Для чувствительной \nи проблемной кожи',
            textButton: 'К разделу',
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopCarousel(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final carouselWidth =
        ResponsiveHelper.isDesktop(context) ? screenWidth * 0.8 : screenWidth;

    return Center(
      child: SizedBox(
        width: carouselWidth,
        height: ResponsiveHelper.getResponsiveValue(
          context,
          mobile: 360.0,
          tablet: 420.0,
          desktop: 480.0,
          largeDesktop: 540.0,
        ),
        child: PageView(
          scrollDirection: Axis.horizontal,
          physics: const PageScrollPhysics(),
          children: [
            _productCard(
              context: context,
              imagePath: 'assets/images/mainCarouselImages/serum.png',
              title: 'Скидка - 15%',
              description: 'Сыворотка \nHA EYE & NECK SERUM',
              textButton: 'Перейти к акции',
            ),
            _productCard(
              context: context,
              imagePath: 'assets/images/mainCarouselImages/care.png',
              title: '5 средств',
              description: 'Для ухода за сухой \nкожей зимой',
              textButton: 'К разделу',
            ),
            _productCard(
              context: context,
              imagePath: 'assets/images/mainCarouselImages/care2.png',
              title: 'Мужской уход',
              description: 'Для чувствительной \nи проблемной кожи',
              textButton: 'К разделу',
            ),
          ],
        ),
      ),
    );
  }

  Widget _productCard({
    required BuildContext context,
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
          padding: EdgeInsets.all(ResponsiveHelper.getResponsiveValue(
            context,
            mobile: 20.0,
            tablet: 24.0,
            desktop: 32.0,
            largeDesktop: 40.0,
          )),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(title,
                  style:
                      ResponsiveTextStyles.productCardDiscountStyle(context)),
              SizedBox(
                  height: ResponsiveHelper.getResponsiveValue(
                context,
                mobile: 8.0,
                tablet: 12.0,
                desktop: 16.0,
                largeDesktop: 20.0,
              )),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(description,
                        style: ResponsiveTextStyles.productCardDescriptionStyle(
                            context)),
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
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                            ResponsiveHelper.getResponsiveValue(
                          context,
                          mobile: 3.0,
                          tablet: 4.0,
                          desktop: 6.0,
                          largeDesktop: 8.0,
                        )),
                        border: Border.all(width: 1, color: Colors.white),
                      ),
                      child: Padding(
                        padding:
                            EdgeInsets.all(ResponsiveHelper.getResponsiveValue(
                          context,
                          mobile: 10.0,
                          tablet: 12.0,
                          desktop: 16.0,
                          largeDesktop: 20.0,
                        )),
                        child: Text(textButton,
                            style: ResponsiveTextStyles.productCardButtonStyle(
                                context)),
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
