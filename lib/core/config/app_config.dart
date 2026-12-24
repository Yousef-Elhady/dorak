import 'package:flutter_riverpod/flutter_riverpod.dart';

class AppConfig {
  const AppConfig({
    this.apiBaseUrl = const String.fromEnvironment(
      'API_BASE_URL',
      defaultValue: 'https://api.dorak.example.com',
    ),
  });

  final String apiBaseUrl;
}

final appConfigProvider = Provider<AppConfig>((ref) => const AppConfig());
