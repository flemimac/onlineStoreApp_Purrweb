import 'package:flutter/material.dart';

import '../designs/styles.dart';

class FilterScreen extends StatelessWidget {
  const FilterScreen({super.key});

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
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Icon(Icons.arrow_back_ios),
                    ),
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Text('Фильтры', style: headStyle),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              Column(
                spacing: 30,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Сортировка', style: filterTitleStyle),
                      _filterButton(text: 'По полуряности'),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Тип кожи', style: filterTitleStyle),
                      _filterButton(text: 'Жирная'),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Тип средства', style: filterTitleStyle),
                      _filterButton(text: 'Все'),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Проблема кожи', style: filterTitleStyle),
                      _filterButton(text: 'Не выбрано'),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Эффект средства', style: filterTitleStyle),
                      _filterButton(text: 'Увлажнение'),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Линия косметики', style: filterTitleStyle),
                      _filterButton(text: 'Все'),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _filterButton({required String text}) {
    return InkWell(
      onTap: () {},
      child: Text(text, style: filterDescriptionStyle),
    );
  }
}
