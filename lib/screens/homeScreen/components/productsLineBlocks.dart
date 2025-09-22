import 'package:flutter/material.dart';

import '../../../designs/styles.dart';
import '../../../designs/responsive.dart';
import '../../../models/products.dart';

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
    return ResponsiveLayout(
      mobile: _buildMobileLayout(context),
      tablet: _buildTabletLayout(context),
      desktop: _buildDesktopLayout(context),
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Column(
      spacing: 20,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: ResponsiveTextStyles.headStyle(context),
            ),
            Container(
              height: 4,
              width: 118,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(1),
                gradient: LinearGradient(
                  colors: [gradientColorFirst, gradientColorSecond],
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
              for (var product in products)
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: _productCard(
                    context: context,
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

  Widget _buildTabletLayout(BuildContext context) {
    return Column(
      spacing: ResponsiveHelper.getResponsiveValue(
        context,
        mobile: 20.0,
        tablet: 24.0,
        desktop: 28.0,
        largeDesktop: 32.0,
      ),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: ResponsiveTextStyles.headStyle(context),
            ),
            Container(
              height: ResponsiveHelper.getResponsiveValue(
                context,
                mobile: 4.0,
                tablet: 5.0,
                desktop: 6.0,
                largeDesktop: 7.0,
              ),
              width: ResponsiveHelper.getResponsiveValue(
                context,
                mobile: 118.0,
                tablet: 140.0,
                desktop: 160.0,
                largeDesktop: 180.0,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(1),
                gradient: LinearGradient(
                  colors: [gradientColorFirst, gradientColorSecond],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
            ),
          ],
        ),
        SizedBox(
          height: ResponsiveHelper.getResponsiveValue(
            context,
            mobile: 300.0,
            tablet: 350.0,
            desktop: 400.0,
            largeDesktop: 450.0,
          ),
          child: ListView(
            physics: const ClampingScrollPhysics(),
            scrollDirection: Axis.horizontal,
            children: [
              for (var product in products)
                Padding(
                  padding: EdgeInsets.only(right: ResponsiveHelper.getResponsiveValue(
                    context,
                    mobile: 12.0,
                    tablet: 16.0,
                    desktop: 20.0,
                    largeDesktop: 24.0,
                  )),
                  child: _productCard(
                    context: context,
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

  Widget _buildDesktopLayout(BuildContext context) {
    return Column(
      spacing: ResponsiveHelper.getResponsiveValue(
        context,
        mobile: 20.0,
        tablet: 24.0,
        desktop: 28.0,
        largeDesktop: 32.0,
      ),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: ResponsiveTextStyles.headStyle(context),
            ),
            Container(
              height: ResponsiveHelper.getResponsiveValue(
                context,
                mobile: 4.0,
                tablet: 5.0,
                desktop: 6.0,
                largeDesktop: 7.0,
              ),
              width: ResponsiveHelper.getResponsiveValue(
                context,
                mobile: 118.0,
                tablet: 140.0,
                desktop: 160.0,
                largeDesktop: 180.0,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(1),
                gradient: LinearGradient(
                  colors: [gradientColorFirst, gradientColorSecond],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
            ),
          ],
        ),
        SizedBox(
          height: ResponsiveHelper.getResponsiveValue(
            context,
            mobile: 300.0,
            tablet: 350.0,
            desktop: 400.0,
            largeDesktop: 450.0,
          ),
          child: ListView(
            physics: const ClampingScrollPhysics(),
            scrollDirection: Axis.horizontal,
            children: [
              for (var product in products)
                Padding(
                  padding: EdgeInsets.only(right: ResponsiveHelper.getResponsiveValue(
                    context,
                    mobile: 12.0,
                    tablet: 16.0,
                    desktop: 20.0,
                    largeDesktop: 24.0,
                  )),
                  child: _productCard(
                    context: context,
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
    required BuildContext context,
    required String image,
    required String title,
    required String description,
    required String price,
    String oldPrice = '',
  }) {
    final cardHeight = ResponsiveHelper.getResponsiveValue(
      context,
      mobile: 187.0,
      tablet: 220.0,
      desktop: 250.0,
      largeDesktop: 280.0,
    );
    
    final cardWidth = ResponsiveHelper.getResponsiveValue(
      context,
      mobile: 161.0,
      tablet: 180.0,
      desktop: 200.0,
      largeDesktop: 220.0,
    );

    return InkWell(
      onTap: () {},
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 3,
        children: [
          Container(
            height: cardHeight,
            width: cardWidth,
            decoration: BoxDecoration(
              color: Color(0xFFF4F4F4),
              borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveValue(
                context,
                mobile: 15.0,
                tablet: 18.0,
                desktop: 20.0,
                largeDesktop: 22.0,
              )),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveValue(
                context,
                mobile: 12.0,
                tablet: 14.0,
                desktop: 16.0,
                largeDesktop: 18.0,
              )),
              child: Image.asset(
                image,
                fit: BoxFit.cover,
                filterQuality: FilterQuality.high,
              ),
            ),
          ),
          SizedBox(height: ResponsiveHelper.getResponsiveValue(
            context,
            mobile: 8.0,
            tablet: 10.0,
            desktop: 12.0,
            largeDesktop: 14.0,
          )),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: ResponsiveTextStyles.productCardLineTitleStyle(context)),
              SizedBox(height: ResponsiveHelper.getResponsiveValue(
                context,
                mobile: 2.0,
                tablet: 3.0,
                desktop: 4.0,
                largeDesktop: 5.0,
              )),
              Text(description, style: ResponsiveTextStyles.productCardLineDescriptionStyle(context)),
              SizedBox(height: ResponsiveHelper.getResponsiveValue(
                context,
                mobile: 8.0,
                tablet: 10.0,
                desktop: 12.0,
                largeDesktop: 14.0,
              )),
              Row(
                spacing: ResponsiveHelper.getResponsiveValue(
                  context,
                  mobile: 8.0,
                  tablet: 10.0,
                  desktop: 12.0,
                  largeDesktop: 14.0,
                ),
                children: [
                  Text('$price ₽', style: ResponsiveTextStyles.productCardLinePriceStyle(context)),
                  oldPrice.isNotEmpty
                      ? Text('$oldPrice ₽', style: ResponsiveTextStyles.productCardLineOldPriceStyle(context))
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
