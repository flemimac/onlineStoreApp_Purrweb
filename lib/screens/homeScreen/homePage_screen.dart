// ignore_for_file: sort_child_properties_last

import 'package:flutter/material.dart';

import '../../data/product_data.dart';
import '../../designs/responsive.dart';

import 'components/components.dart';

class HomePageScreen extends StatefulWidget {
  const HomePageScreen({super.key});

  @override
  State<HomePageScreen> createState() => _HomePageScreenState();
}

class _HomePageScreenState extends State<HomePageScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: ResponsiveLayout(
          mobile: _buildMobileLayout(context),
          tablet: _buildTabletLayout(context),
          desktop: _buildDesktopLayout(context),
        ),
      ),
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return ListView(
      physics: const ClampingScrollPhysics(),
      children: [
        MainCarouselBlock(),
        SizedBox(height: 25),
        Padding(
          padding: const EdgeInsets.only(left: 16),
          child: CategoryBlock(),
        ),
        SizedBox(height: 25),
        Padding(
          padding: const EdgeInsets.only(left: 16),
          child: ProductsLineBlocks(
            title: 'Новинки',
            gradientColorFirst: Color(0xFFE4FEF9),
            gradientColorSecond: Color(0xFF66F6DC),
            products: ProductsData.newProducts,
          ),
        ),
        SizedBox(height: 25),
        SurveyBlock(),
        SizedBox(height: 25),
        Padding(
          padding: const EdgeInsets.only(left: 16),
          child: ProductsLineBlocks(
            title: 'Акции',
            gradientColorFirst: Color(0xFFFFC0E1),
            gradientColorSecond: Color(0xFFF02980),
            products: ProductsData.saleProducts,
          ),
        ),
        SizedBox(height: 25),
        FunctionsBlock(),
        SizedBox(height: 25),
        Padding(
          padding: const EdgeInsets.only(left: 16),
          child: ProductsLineBlocks(
            title: 'Хиты',
            gradientColorFirst: Color(0xFFF86614),
            gradientColorSecond: Color(0xFFFCBC5C),
            products: ProductsData.hitsProducts,
          ),
        ),
        SizedBox(height: 25),
      ],
    );
  }

  Widget _buildTabletLayout(BuildContext context) {
    final spacing = ResponsiveHelper.getResponsiveValue(
      context,
      mobile: 25.0,
      tablet: 32.0,
      desktop: 40.0,
      largeDesktop: 48.0,
    );
    
    return ListView(
      physics: const ClampingScrollPhysics(),
      children: [
        MainCarouselBlock(),
        SizedBox(height: spacing),
        Padding(
          padding: EdgeInsets.only(left: ResponsiveHelper.getResponsivePadding(context)),
          child: CategoryBlock(),
        ),
        SizedBox(height: spacing),
        Padding(
          padding: EdgeInsets.only(left: ResponsiveHelper.getResponsivePadding(context)),
          child: ProductsLineBlocks(
            title: 'Новинки',
            gradientColorFirst: Color(0xFFE4FEF9),
            gradientColorSecond: Color(0xFF66F6DC),
            products: ProductsData.newProducts,
          ),
        ),
        SizedBox(height: spacing),
        SurveyBlock(),
        SizedBox(height: spacing),
        Padding(
          padding: EdgeInsets.only(left: ResponsiveHelper.getResponsivePadding(context)),
          child: ProductsLineBlocks(
            title: 'Акции',
            gradientColorFirst: Color(0xFFFFC0E1),
            gradientColorSecond: Color(0xFFF02980),
            products: ProductsData.saleProducts,
          ),
        ),
        SizedBox(height: spacing),
        FunctionsBlock(),
        SizedBox(height: spacing),
        Padding(
          padding: EdgeInsets.only(left: ResponsiveHelper.getResponsivePadding(context)),
          child: ProductsLineBlocks(
            title: 'Хиты',
            gradientColorFirst: Color(0xFFF86614),
            gradientColorSecond: Color(0xFFFCBC5C),
            products: ProductsData.hitsProducts,
          ),
        ),
        SizedBox(height: spacing),
      ],
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    final spacing = ResponsiveHelper.getResponsiveValue(
      context,
      mobile: 25.0,
      tablet: 32.0,
      desktop: 40.0,
      largeDesktop: 48.0,
    );
    
    return Center(
      child: Container(
        width: MediaQuery.of(context).size.width * 0.9,
        constraints: BoxConstraints(maxWidth: 1200),
        child: ListView(
          physics: const ClampingScrollPhysics(),
          children: [
            MainCarouselBlock(),
            SizedBox(height: spacing),
            Padding(
              padding: EdgeInsets.only(left: ResponsiveHelper.getResponsivePadding(context)),
              child: CategoryBlock(),
            ),
            SizedBox(height: spacing),
            Padding(
              padding: EdgeInsets.only(left: ResponsiveHelper.getResponsivePadding(context)),
              child: ProductsLineBlocks(
                title: 'Новинки',
                gradientColorFirst: Color(0xFFE4FEF9),
                gradientColorSecond: Color(0xFF66F6DC),
                products: ProductsData.newProducts,
              ),
            ),
            SizedBox(height: spacing),
            SurveyBlock(),
            SizedBox(height: spacing),
            Padding(
              padding: EdgeInsets.only(left: ResponsiveHelper.getResponsivePadding(context)),
              child: ProductsLineBlocks(
                title: 'Акции',
                gradientColorFirst: Color(0xFFFFC0E1),
                gradientColorSecond: Color(0xFFF02980),
                products: ProductsData.saleProducts,
              ),
            ),
            SizedBox(height: spacing),
            FunctionsBlock(),
            SizedBox(height: spacing),
            Padding(
              padding: EdgeInsets.only(left: ResponsiveHelper.getResponsivePadding(context)),
              child: ProductsLineBlocks(
                title: 'Хиты',
                gradientColorFirst: Color(0xFFF86614),
                gradientColorSecond: Color(0xFFFCBC5C),
                products: ProductsData.hitsProducts,
              ),
            ),
            SizedBox(height: spacing),
          ],
        ),
      ),
    );
  }
}
