import 'package:flutter/material.dart';

import '../../../designs/styles.dart';
import '../../../designs/responsive.dart';

class FunctionsBlock extends StatelessWidget {
  const FunctionsBlock({super.key});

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
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FunctionButton(text: 'Для очищения', context: context),
            SizedBox(
                width: ResponsiveHelper.getResponsiveValue(
              context,
              mobile: 8.0,
              tablet: 12.0,
              desktop: 16.0,
              largeDesktop: 20.0,
            )),
            FunctionButton(text: 'Для увлажнения', context: context),
          ],
        ),
        SizedBox(
            height: ResponsiveHelper.getResponsiveValue(
          context,
          mobile: 8.0,
          tablet: 12.0,
          desktop: 16.0,
          largeDesktop: 20.0,
        )),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FunctionButton(text: 'Для питания', context: context),
            SizedBox(
                width: ResponsiveHelper.getResponsiveValue(
              context,
              mobile: 8.0,
              tablet: 12.0,
              desktop: 16.0,
              largeDesktop: 20.0,
            )),
            FunctionButton(text: 'Для омоложения', context: context),
          ],
        ),
      ],
    );
  }

  Widget _buildTabletLayout(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FunctionButton(text: 'Для очищения', context: context),
            SizedBox(
                width: ResponsiveHelper.getResponsiveValue(
              context,
              mobile: 8.0,
              tablet: 12.0,
              desktop: 16.0,
              largeDesktop: 20.0,
            )),
            FunctionButton(text: 'Для увлажнения', context: context),
          ],
        ),
        SizedBox(
            height: ResponsiveHelper.getResponsiveValue(
          context,
          mobile: 8.0,
          tablet: 12.0,
          desktop: 16.0,
          largeDesktop: 20.0,
        )),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FunctionButton(text: 'Для питания', context: context),
            SizedBox(
                width: ResponsiveHelper.getResponsiveValue(
              context,
              mobile: 8.0,
              tablet: 12.0,
              desktop: 16.0,
              largeDesktop: 20.0,
            )),
            FunctionButton(text: 'Для омоложения', context: context),
          ],
        ),
      ],
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return Center(
      child: Container(
        width: MediaQuery.of(context).size.width * 0.8,
        constraints: BoxConstraints(maxWidth: 800),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FunctionButton(text: 'Для очищения', context: context),
                SizedBox(
                    width: ResponsiveHelper.getResponsiveValue(
                  context,
                  mobile: 8.0,
                  tablet: 12.0,
                  desktop: 16.0,
                  largeDesktop: 20.0,
                )),
                FunctionButton(text: 'Для увлажнения', context: context),
              ],
            ),
            SizedBox(
                height: ResponsiveHelper.getResponsiveValue(
              context,
              mobile: 8.0,
              tablet: 12.0,
              desktop: 16.0,
              largeDesktop: 20.0,
            )),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FunctionButton(text: 'Для питания', context: context),
                SizedBox(
                    width: ResponsiveHelper.getResponsiveValue(
                  context,
                  mobile: 8.0,
                  tablet: 12.0,
                  desktop: 16.0,
                  largeDesktop: 20.0,
                )),
                FunctionButton(text: 'Для омоложения', context: context),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class FunctionButton extends StatelessWidget {
  final String text;
  final BuildContext context;

  const FunctionButton({super.key, required this.text, required this.context});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Container(
        width: ResponsiveHelper.getResponsiveValue(
          context,
          mobile: 170.0,
          tablet: 200.0,
          desktop: 220.0,
          largeDesktop: 240.0,
        ),
        height: ResponsiveHelper.getResponsiveValue(
          context,
          mobile: 60.0,
          tablet: 70.0,
          desktop: 80.0,
          largeDesktop: 90.0,
        ),
        decoration: BoxDecoration(
          borderRadius:
              BorderRadius.circular(ResponsiveHelper.getResponsiveValue(
            context,
            mobile: 9.0,
            tablet: 12.0,
            desktop: 15.0,
            largeDesktop: 18.0,
          )),
          border: Border.all(width: 1, color: Color(0x1A000000)),
        ),
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(
                horizontal: ResponsiveHelper.getResponsiveValue(
              context,
              mobile: 8.0,
              tablet: 12.0,
              desktop: 16.0,
              largeDesktop: 20.0,
            )),
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: ResponsiveTextStyles.functionsBlockTitleStyle(context),
            ),
          ),
        ),
      ),
    );
  }
}
