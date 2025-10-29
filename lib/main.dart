import 'package:flutter/material.dart';
import 'package:karak_news/views/views_news.dart';

void main() {
  runApp(const KarakNews());
}

class KarakNews extends StatelessWidget {
  const KarakNews({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(useMaterial3: false),
      debugShowCheckedModeBanner: false,
      home: const HomeView(),
    );
  }
}
