import 'package:flutter/material.dart';

class DetailsScreen extends StatelessWidget {
  final String data;
  const DetailsScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text('Welcome to Details Screen with data: $data'),
      ),
    );
  }
}