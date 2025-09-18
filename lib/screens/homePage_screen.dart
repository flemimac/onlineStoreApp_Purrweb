// ignore_for_file: sort_child_properties_last

import 'package:flutter/material.dart';

import 'components/category.dart';
import 'components/pageCard.dart';
import 'components/productsLine.dart';
import 'components/survey.dart';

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
        body: ListView(
          physics: const ClampingScrollPhysics(),
          children: [
            PageCard(),
            SizedBox(height: 25),
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: Category(),
            ),
            SizedBox(height: 25),
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: ProductsLine(title: 'Новинки'),
            ),
            SizedBox(height: 25),
            Survey(),
          ],
        ),
      ),
    );
  }
}
