import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:homecare_app/core/utils/rede_utils.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  test('isErroDeRede retorna true para TimeoutException', () {
    expect(isErroDeRede(TimeoutException('tempo esgotado')), isTrue);
  });

  test(
    'isErroDeRede reconhece falhas típicas de socket, DNS e cliente HTTP',
    () {
      final errosRede = [
        Exception('SocketException: Failed host lookup'),
        Exception('Network is unreachable (errno = 101)'),
        Exception('Connection refused'),
        Exception('Connection closed before full header was received'),
        Exception('ClientException: XMLHttpRequest error'),
        Exception('OS Error: No address associated with hostname, errno = 7'),
      ];

      for (final erro in errosRede) {
        expect(isErroDeRede(erro), isTrue, reason: erro.toString());
      }
    },
  );

  test('isErroDeRede retorna false para PostgrestException mesmo com texto de rede', () {
    const erro = PostgrestException(message: 'Connection refused');
    expect(isErroDeRede(erro), isFalse);
  });

  test(
    'isErroDeRede retorna false para StorageException mesmo com texto de rede',
    () {
      const erro = StorageException('Failed host lookup');
      expect(isErroDeRede(erro), isFalse);
    },
  );

  test('isErroDeRede retorna false para erro genérico de aplicação', () {
    expect(isErroDeRede(Exception('Evolução não encontrada.')), isFalse);
  });
}
