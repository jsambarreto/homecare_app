import 'package:flutter_test/flutter_test.dart';
import 'package:homecare_app/core/database/app_database.dart';
import 'package:homecare_app/core/database/database_provider.dart';
import 'package:homecare_app/features/pacientes/presentation/providers/pacientes_provider.dart';

import '../../helpers/test_database.dart';

void main() {
  late AppDatabase db;
  late PacientesController controller;

  setUp(() async {
    db = await criarBancoTeste();
    controller = PacientesController(db: db, profId: kProfissionalLocalId);
  });

  tearDown(() async {
    await db.close();
  });

  test(
    'criarPaciente insere registro limpando espaços e campos vazios',
    () async {
      await controller.criarPaciente(
        nomeCompleto: '  João Pereira  ',
        enderecoCompleto: '  Av. Brasil, 500  ',
        cpf: ' 123.456.789-00 ',
        telefone: '   ',
        valorPadraoSessao: 180.0,
      );

      final lista = await db.select(db.pacientes).get();
      expect(lista, hasLength(1));

      final p = lista.first;
      expect(p.nomeCompleto, 'João Pereira');
      expect(p.enderecoCompleto, 'Av. Brasil, 500');
      expect(p.cpf, '123.456.789-00');
      expect(p.telefone, isNull);
      expect(p.valorPadraoSessao, 180.0);
      expect(p.status, 'ativo');
      expect(p.syncStatus, 'pending');
    },
  );

  test('atualizarPaciente altera dados e mantém syncStatus pending', () async {
    await controller.criarPaciente(
      nomeCompleto: 'Ana Costa',
      enderecoCompleto: 'Rua A, 10',
    );
    final criado = (await db.select(db.pacientes).get()).first;
    await db.marcarPacienteSincronizado(criado.id);

    await controller.atualizarPaciente(
      id: criado.id,
      nomeCompleto: 'Ana Costa Souza',
      enderecoCompleto: 'Rua B, 20',
      cpf: '999.888.777-66',
      tipoAtendimento: 'convenio',
      convenioNome: 'Unimed',
      valorPadraoSessao: 150.0,
    );

    final atualizado = (await db.select(db.pacientes).get()).first;
    expect(atualizado.nomeCompleto, 'Ana Costa Souza');
    expect(atualizado.cpf, '999.888.777-66');
    expect(atualizado.tipoAtendimento, 'convenio');
    expect(atualizado.convenioNome, 'Unimed');
    expect(atualizado.syncStatus, 'pending');
  });

  test('arquivarPaciente altera status para inativo', () async {
    await controller.criarPaciente(
      nomeCompleto: 'Carlos Lima',
      enderecoCompleto: 'Rua C, 30',
    );
    final criado = (await db.select(db.pacientes).get()).first;

    await controller.arquivarPaciente(criado.id);

    final arquivado = (await db.select(db.pacientes).get()).first;
    expect(arquivado.status, 'inativo');
    expect(arquivado.syncStatus, 'pending');
  });
}
