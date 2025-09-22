import 'package:flutter/material.dart';
import 'responsive.dart';

// Responsive text styles
class ResponsiveTextStyles {
  static TextStyle productCardTitleStyle(BuildContext context) => TextStyle(
    color: Colors.white,
    fontSize: ResponsiveHelper.getResponsiveValue(
      context,
      mobile: 16.0,
      tablet: 18.0,
      desktop: 20.0,
      largeDesktop: 22.0,
    ),
    letterSpacing: 1,
    fontFamily: 'VelaSans-Regular',
  );

  static TextStyle productCardDescriptionStyle(BuildContext context) => TextStyle(
    color: Colors.white,
    fontSize: ResponsiveHelper.getResponsiveValue(
      context,
      mobile: 16.0,
      tablet: 18.0,
      desktop: 20.0,
      largeDesktop: 22.0,
    ),
    letterSpacing: 1,
    fontFamily: 'VelaSans-Regular',
  );

  static TextStyle productCardDiscountStyle(BuildContext context) => TextStyle(
    color: Colors.white,
    fontSize: ResponsiveHelper.getResponsiveValue(
      context,
      mobile: 35.0,
      tablet: 40.0,
      desktop: 45.0,
      largeDesktop: 50.0,
    ),
    letterSpacing: 1,
    fontFamily: 'VelaSans-SemiBold',
  );

  static TextStyle productCardButtonStyle(BuildContext context) => TextStyle(
    color: Colors.white,
    fontSize: ResponsiveHelper.getResponsiveValue(
      context,
      mobile: 12.0,
      tablet: 14.0,
      desktop: 16.0,
      largeDesktop: 18.0,
    ),
    fontFamily: 'Raleway-SemiBold',
  );

  static TextStyle categoryTitleStyle(BuildContext context) => TextStyle(
    color: Colors.black,
    fontSize: ResponsiveHelper.getResponsiveValue(
      context,
      mobile: 12.0,
      tablet: 14.0,
      desktop: 16.0,
      largeDesktop: 18.0,
    ),
    fontFamily: 'Inter-Medium',
    letterSpacing: 1.5,
  );

  static TextStyle productCardLineTitleStyle(BuildContext context) => TextStyle(
    color: Colors.black,
    fontSize: ResponsiveHelper.getResponsiveValue(
      context,
      mobile: 12.0,
      tablet: 14.0,
      desktop: 16.0,
      largeDesktop: 18.0,
    ),
    fontFamily: 'Raleway-Medium',
    letterSpacing: 1,
  );

  static TextStyle productCardLineDescriptionStyle(BuildContext context) => TextStyle(
    color: Colors.black,
    fontSize: ResponsiveHelper.getResponsiveValue(
      context,
      mobile: 14.0,
      tablet: 16.0,
      desktop: 18.0,
      largeDesktop: 20.0,
    ),
    fontFamily: 'Raleway-SemiBold',
    letterSpacing: 1,
  );

  static TextStyle productCardLinePriceStyle(BuildContext context) => TextStyle(
    color: Colors.black,
    fontSize: ResponsiveHelper.getResponsiveValue(
      context,
      mobile: 16.0,
      tablet: 18.0,
      desktop: 20.0,
      largeDesktop: 22.0,
    ),
    fontFamily: 'Montserrat-SemiBold',
    letterSpacing: 1,
  );

  static TextStyle productCardLineOldPriceStyle(BuildContext context) => TextStyle(
    color: Color(0x33000000),
    fontSize: ResponsiveHelper.getResponsiveValue(
      context,
      mobile: 16.0,
      tablet: 18.0,
      desktop: 20.0,
      largeDesktop: 22.0,
    ),
    fontFamily: 'Montserrat-SemiBold',
    letterSpacing: 1,
    decoration: TextDecoration.lineThrough,
    decorationColor: Color(0x33000000),
    decorationThickness: 2,
  );

  static TextStyle surveyTitleStyle(BuildContext context) => TextStyle(
    color: Colors.black,
    fontSize: ResponsiveHelper.getResponsiveValue(
      context,
      mobile: 12.0,
      tablet: 14.0,
      desktop: 16.0,
      largeDesktop: 18.0,
    ),
    fontFamily: 'Raleway-SemiBold',
  );

  static TextStyle functionsBlockTitleStyle(BuildContext context) => TextStyle(
    color: Colors.black,
    fontFamily: 'Raleway-Medium',
    fontSize: ResponsiveHelper.getResponsiveValue(
      context,
      mobile: 14.0,
      tablet: 16.0,
      desktop: 18.0,
      largeDesktop: 20.0,
    ),
  );

  static TextStyle toolsTitleStyle(BuildContext context) => TextStyle(
    fontSize: ResponsiveHelper.getResponsiveValue(
      context,
      mobile: 24.0,
      tablet: 28.0,
      desktop: 32.0,
      largeDesktop: 36.0,
    ),
    fontFamily: 'Raleway-SemiBold',
    letterSpacing: 1,
  );

  static TextStyle toolsDescriptionStyle(BuildContext context) => TextStyle(
    fontFamily: 'Montserrat-Medium',
    fontSize: ResponsiveHelper.getResponsiveValue(
      context,
      mobile: 16.0,
      tablet: 18.0,
      desktop: 20.0,
      largeDesktop: 22.0,
    ),
    letterSpacing: 1,
  );

  static TextStyle filterTitleStyle(BuildContext context) => TextStyle(
    fontFamily: 'Raleway-SemiBold',
    fontSize: ResponsiveHelper.getResponsiveValue(
      context,
      mobile: 16.0,
      tablet: 18.0,
      desktop: 20.0,
      largeDesktop: 22.0,
    ),
    letterSpacing: 1,
  );

  static TextStyle filterDescriptionStyle(BuildContext context) => TextStyle(
    fontFamily: 'Raleway-Medium',
    fontSize: ResponsiveHelper.getResponsiveValue(
      context,
      mobile: 16.0,
      tablet: 18.0,
      desktop: 20.0,
      largeDesktop: 22.0,
    ),
    letterSpacing: 1,
    color: Color(0x80000000),
  );

  static TextStyle headStyle(BuildContext context) => TextStyle(
    fontFamily: 'Raleway-Bold',
    fontSize: ResponsiveHelper.getResponsiveValue(
      context,
      mobile: 20.0,
      tablet: 24.0,
      desktop: 28.0,
      largeDesktop: 32.0,
    ),
    letterSpacing: 1,
  );
}

// Legacy styles for backward compatibility
const TextStyle productCardTitleStyle = TextStyle(
  color: Colors.white,
  fontSize: 16,
  letterSpacing: 1,
  fontFamily: 'VelaSans-Regular',
);

const TextStyle productCardDescriptionStyle = TextStyle(
  color: Colors.white,
  fontSize: 16,
  letterSpacing: 1,
  fontFamily: 'VelaSans-Regular',
);

const TextStyle productCardDiscountStyle = TextStyle(
  color: Colors.white,
  fontSize: 35,
  letterSpacing: 1,
  fontFamily: 'VelaSans-SemiBold',
);

const TextStyle productCardButtonStyle = TextStyle(
  color: Colors.white,
  fontSize: 12,
  fontFamily: 'Raleway-SemiBold',
);

const TextStyle categoryTitleStyle = TextStyle(
  color: Colors.black,
  fontSize: 12,
  fontFamily: 'Inter-Medium',
  letterSpacing: 1.5,
);

const TextStyle productCardLineTitleStyle = TextStyle(
  color: Colors.black,
  fontSize: 12,
  fontFamily: 'Raleway-Medium',
  letterSpacing: 1,
);

const TextStyle productCardLineDescriptionStyle = TextStyle(
  color: Colors.black,
  fontSize: 14,
  fontFamily: 'Raleway-SemiBold',
  letterSpacing: 1,
);

const TextStyle productCardLinePriceStyle = TextStyle(
  color: Colors.black,
  fontSize: 16,
  fontFamily: 'Montserrat-SemiBold',
  letterSpacing: 1,
);

const TextStyle productCardLineOldPriceStyle = TextStyle(
  color: Color(0x33000000),
  fontSize: 16,
  fontFamily: 'Montserrat-SemiBold',
  letterSpacing: 1,
  decoration: TextDecoration.lineThrough,
  decorationColor: Color(0x33000000),
  decorationThickness: 2,
);

const TextStyle surveyTitleStyle = TextStyle(
  color: Colors.black,
  fontSize: 12,
  fontFamily: 'Raleway-SemiBold',
);

const TextStyle functionsBlockTitleStyle = TextStyle(
  color: Colors.black,
  fontFamily: 'Raleway-Medium',
  fontSize: 14,
);

const TextStyle toolsTitleStyle = TextStyle(
  fontSize: 24,
  fontFamily: 'Raleway-SemiBold',
  letterSpacing: 1,
);

const TextStyle toolsDescriptionStyle = TextStyle(
  fontFamily: 'Montserrat-Medium',
  fontSize: 16,
  letterSpacing: 1,
);

const TextStyle filterTitleStyle = TextStyle(
  fontFamily: 'Raleway-SemiBold',
  fontSize: 16,
  letterSpacing: 1,
);

const TextStyle filterDescriptionStyle = TextStyle(
  fontFamily: 'Raleway-Medium',
  fontSize: 16,
  letterSpacing: 1,
  color: Color(0x80000000),
);

const TextStyle headStyle = TextStyle(
  fontFamily: 'Raleway-Bold',
  fontSize: 20,
  letterSpacing: 1,
);
