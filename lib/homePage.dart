import 'package:flutter/material.dart';
import 'package:tp3/item_home.dart';
import 'package:tp3/offre_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          OffrePage(), 
          ItemHome(),
          ItemHome(), 
          ItemHome(), 
          ItemHome(), 
          ItemHome(),
        ],
      ),
    );
  }
}