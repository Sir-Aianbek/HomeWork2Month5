import 'package:flutter/material.dart';
import 'package:news_app/core/di/service_locator.dart';
import 'package:news_app/core/service/storage/shared_preferences_service.dart';

import '../home/home_page.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({
    super.key,
  });

  Future<void> _login(BuildContext context) async {
    final storage = getIt<SharedPreferencesService>();

    await storage.saveBool(
      'is_authorized',
      true,
    );

    if (!context.mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const HomePage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Авторизация'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () => _login(context),
          child: const Text(
            'Войти',
          ),
        ),
      ),
    );
  }
}