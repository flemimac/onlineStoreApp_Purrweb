import 'package:flutter/material.dart';

import '../../../designs/styles.dart';

class FunctionsBlock extends StatelessWidget {
  const FunctionsBlock({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FunctionButton(text: 'Для очищения'),
            const SizedBox(width: 8),
            FunctionButton(text: 'Для увлажнения'),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FunctionButton(text: 'Для питания'),
            const SizedBox(width: 8),
            FunctionButton(text: 'Для омоложения'),
          ],
        ),
      ],
    );
  }
}

class FunctionButton extends StatelessWidget {
  final String text;

  const FunctionButton({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Container(
        width: 170,
        height: 60,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(9),
          border: Border.all(width: 1, color: Color(0x1A000000)),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: functionsBlockTitleStyle,
            ),
          ),
        ),
      ),
    );
  }
}
