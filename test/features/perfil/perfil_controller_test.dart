import 'package:flutter_test/flutter_test.dart';
import 'package:homecare_app/features/perfil/presentation/providers/perfil_provider.dart';

void main() {
  test('registroFormatado combina conselhoTipo e conselhoNumero', () {
    const prof = DadosProfissional(
      id: '1',
      nomeCompleto: 'Dra. Carla',
      email: 'carla@teste.com',
      especialidade: 'Fisioterapia',
      conselhoTipo: ' CREFITO-7 ',
      conselhoNumero: ' 123456-F ',
    );

    expect(prof.registroFormatado, 'CREFITO-7 123456-F');
  });

  test('registroFormatado retorna null quando ambos são vazios ou nulos', () {
    const prof = DadosProfissional(
      id: '1',
      nomeCompleto: 'Dra. Carla',
      email: 'carla@teste.com',
      especialidade: 'Fisioterapia',
      conselhoTipo: '   ',
      conselhoNumero: null,
    );

    expect(prof.registroFormatado, isNull);
  });
}
