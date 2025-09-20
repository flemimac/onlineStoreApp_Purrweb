import 'package:flutter/material.dart';

class TypeSkinScreen extends StatelessWidget {
  final VoidCallback onBackPressed;
  final VoidCallback onToolsPressed;

  const TypeSkinScreen({
    super.key,
    required this.onBackPressed,
    required this.onToolsPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(top: 30, left: 15, right: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: InkWell(
                      onTap: onBackPressed,
                      child: Icon(Icons.arrow_back_ios),
                    ),
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      'По типу кожи',
                      style: TextStyle(
                        fontFamily: 'Raleway-Bold',
                        fontSize: 20,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buttonBlock(title: 'Жирная', onTap: onToolsPressed),
                  _buttonBlock(title: 'Комбинированная', onTap: () {}),
                  _buttonBlock(title: 'Нормальная', onTap: () {}),
                  _buttonBlock(title: 'Сухая', onTap: () {}),
                  _buttonBlock(title: 'Любой тип', onTap: () {}),
                ],
              ),
              const SizedBox(height: 30),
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
