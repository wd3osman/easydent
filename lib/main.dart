import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';

void main() {
  runApp(const EasyDentApp());
}

class EasyDentApp extends StatelessWidget {
  const EasyDentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'EasyDent',
      theme: AppTheme.lightTheme,
      home: Scaffold(
        body: Center(
         child: Column(
  mainAxisSize: MainAxisSize.min,
  children: [
    Image.asset(
      'assets/images/logotransparent.png',
      width: 150,
    ),

    const SizedBox(height: 20),

    const Text(
      'EasyDent',
    ),
  ],
),
        ),
      ),
       
    );
  }
}