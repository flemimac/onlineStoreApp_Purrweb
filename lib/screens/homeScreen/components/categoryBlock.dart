import 'package:flutter/material.dart';

import '../../../designs/styles.dart';
import '../../../designs/responsive.dart';

class CategoryBlock extends StatelessWidget {
  const CategoryBlock({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobile: _buildMobileCategories(context),
      tablet: _buildTabletCategories(context),
      desktop: _buildDesktopCategories(context),
    );
  }

  Widget _buildMobileCategories(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _categoryCard(
            context: context,
            image: 'assets/images/categoryImages/set.png',
            title: 'Наборы',
          ),
          _categoryCard(
            context: context,
            image: 'assets/images/categoryImages/forFace.png',
            title: 'Для лица',
          ),
          _categoryCard(
            context: context,
            image: 'assets/images/categoryImages/forEye.png',
            title: 'Для глаз',
          ),
          _categoryCard(
            context: context,
            image: 'assets/images/categoryImages/forBody.png',
            title: 'Для тела',
          ),
          _categoryCard(
            context: context,
            image: 'assets/images/categoryImages/wash.png',
            title: 'Умывание',
          ),
        ],
      ),
    );
  }

  Widget _buildTabletCategories(BuildContext context) {
    return SizedBox(
      height: ResponsiveHelper.getResponsiveValue(
        context,
        mobile: 100.0,
        tablet: 120.0,
        desktop: 140.0,
        largeDesktop: 160.0,
      ),
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _categoryCard(
            context: context,
            image: 'assets/images/categoryImages/set.png',
            title: 'Наборы',
          ),
          _categoryCard(
            context: context,
            image: 'assets/images/categoryImages/forFace.png',
            title: 'Для лица',
          ),
          _categoryCard(
            context: context,
            image: 'assets/images/categoryImages/forEye.png',
            title: 'Для глаз',
          ),
          _categoryCard(
            context: context,
            image: 'assets/images/categoryImages/forBody.png',
            title: 'Для тела',
          ),
          _categoryCard(
            context: context,
            image: 'assets/images/categoryImages/wash.png',
            title: 'Умывание',
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopCategories(BuildContext context) {
    return Center(
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.8,
        height: ResponsiveHelper.getResponsiveValue(
          context,
          mobile: 100.0,
          tablet: 120.0,
          desktop: 140.0,
          largeDesktop: 160.0,
        ),
        child: ResponsiveGrid(
          crossAxisCount: 5,
          spacing: ResponsiveHelper.getResponsiveValue(
            context,
            mobile: 8.0,
            tablet: 16.0,
            desktop: 24.0,
            largeDesktop: 32.0,
          ),
          runSpacing: ResponsiveHelper.getResponsiveValue(
            context,
            mobile: 8.0,
            tablet: 12.0,
            desktop: 16.0,
            largeDesktop: 20.0,
          ),
          children: [
            _categoryCard(
              context: context,
              image: 'assets/images/categoryImages/set.png',
              title: 'Наборы',
            ),
            _categoryCard(
              context: context,
              image: 'assets/images/categoryImages/forFace.png',
              title: 'Для лица',
            ),
            _categoryCard(
              context: context,
              image: 'assets/images/categoryImages/forEye.png',
              title: 'Для глаз',
            ),
            _categoryCard(
              context: context,
              image: 'assets/images/categoryImages/forBody.png',
              title: 'Для тела',
            ),
            _categoryCard(
              context: context,
              image: 'assets/images/categoryImages/wash.png',
              title: 'Умывание',
            ),
          ],
        ),
      ),
    );
  }

  Widget _categoryCard({required BuildContext context, required String image, required String title}) {
    final size = ResponsiveHelper.getResponsiveValue(
      context,
      mobile: 72.0,
      tablet: 84.0,
      desktop: 96.0,
      largeDesktop: 108.0,
    );
    
    return Container(
      margin: EdgeInsets.symmetric(horizontal: ResponsiveHelper.getResponsiveValue(
        context,
        mobile: 8.0,
        tablet: 12.0,
        desktop: 16.0,
        largeDesktop: 20.0,
      )),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: size,
            width: size,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveValue(
                context,
                mobile: 12.0,
                tablet: 14.0,
                desktop: 16.0,
                largeDesktop: 18.0,
              )),
              border: Border.all(color: Colors.grey[300]!, width: 1),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveValue(
                context,
                mobile: 12.0,
                tablet: 14.0,
                desktop: 16.0,
                largeDesktop: 18.0,
              )),
              child: Image.asset(image, fit: BoxFit.cover),
            ),
          ),
          SizedBox(height: ResponsiveHelper.getResponsiveValue(
            context,
            mobile: 8.0,
            tablet: 10.0,
            desktop: 12.0,
            largeDesktop: 14.0,
          )),
          Text(title, style: ResponsiveTextStyles.categoryTitleStyle(context)),
        ],
      ),
    );
  }
}
