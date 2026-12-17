import 'package:flutter_test/flutter_test.dart';
import 'package:homecare_app/core/database/app_database.dart';
import 'package:homecare_app/features/prontuario/presentation/providers/prontuario_provider.dart';
import 'package:homecare_app/core/database/database_provider.dart';

import '../../helpers/test_database.dart';

void main() {
  late AppDatabase db;
  late ProntuarioController controller;
  late String pacienteId;

  setUp(() async {
    db = await criarBancoTeste();
    controller = ProntuarioController(db: db, profId: kProfissionalLocalId);
    pacienteId = await inserirPacienteTeste(db);
  });

  tearDown(() async {
    await db.close();
  });

  test(
    'salvarAnamnese grava queixa e converte campos vazios em null',
    () async {
      await controller.salvarAnamnese(
        pacienteId: pacienteId,
        queixaPrincipal: '  Lombalgia crônica  ',
        diagnosticoClinico: 'Hérnia de disco L4-L5',
        comorbidadesAlergias: '   ',
      );

      final lista = await db.select(db.anamneses).get();
      expect(lista, hasLength(1));
      expect(lista.first.queixaPrincipal, 'Lombalgia crônica');
      expect(lista.first.diagnosticoClinico, 'Hérnia de disco L4-L5');
      expect(lista.first.comorbidadesAlergias, isNull);
    },
  );

  test(
    'adicionarEvolucao e finalizarEvolucao controlam estado finalizado',
    () async {
      await controller.adicionarEvolucao(
        pacienteId: pacienteId,
        descricaoClinica:
            '  Paciente apresentou boa resposta aos exercícios.  ',
        finalizar: false,
      );

      final evolucao = (await db.select(db.evolucoes).get()).first;
      expect(
        evolucao.descricaoClinica,
        'Paciente apresentou boa resposta aos exercícios.',
      );
      expect(evolucao.finalizado, isFalse);

      await controller.finalizarEvolucao(evolucao.id);

      final finalizada = (await db.select(db.evolucoes).get()).first;
      expect(finalizada.finalizado, isTrue);
      expect(finalizada.syncStatus, 'pending');
    },
  );
}
