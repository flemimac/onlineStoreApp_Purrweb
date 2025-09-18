// ignore_for_file: sort_child_properties_last

import 'package:flutter/material.dart';
import 'components/category.dart';
import 'components/pageCard.dart';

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
        body: Column(
          spacing: 25,
          children: [
            PageCard(),
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: Category(),
            ),
          ],
        ),
      ),
    );
  }
}
