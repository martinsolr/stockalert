import 'package:flutter_test/flutter_test.dart';

import '../lib/services/api_service.dart';

void main() {
  group('ApiService.normalizeBaseUrl', () {
    test('normaliza espaços e barras finais', () {
      expect(
        ApiService.normalizeBaseUrl('  https://estoque.example.com/api/  '),
        'https://estoque.example.com/api',
      );
    });

    test('aceita endereço HTTP de rede local', () {
      expect(
        ApiService.normalizeBaseUrl('http://192.168.1.10:8080/api'),
        'http://192.168.1.10:8080/api',
      );
    });

    test('recusa esquema ou credenciais inválidos', () {
      expect(
        () => ApiService.normalizeBaseUrl('ftp://estoque.example.com/api'),
        throwsFormatException,
      );
      expect(
        () => ApiService.normalizeBaseUrl(
          'https://usuario:senha@estoque.example.com/api',
        ),
        throwsFormatException,
      );
    });
  });
}
