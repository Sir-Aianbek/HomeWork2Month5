import 'package:flutter/material.dart';
import 'package:news_app/core/di/service_locator.dart';
import 'package:news_app/features/news/presentation/news_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await setupServiceLocator();

  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NewsPage(),
    ),
  );
}