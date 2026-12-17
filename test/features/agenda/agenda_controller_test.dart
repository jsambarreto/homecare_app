import 'package:flutter_test/flutter_test.dart';
import 'package:homecare_app/core/database/app_database.dart';
import 'package:homecare_app/features/agenda/presentation/providers/agenda_provider.dart';
import 'package:homecare_app/core/database/database_provider.dart';

import '../../helpers/test_database.dart';

void main() {
  late AppDatabase db;
  late AgendaController controller;
  late String pacienteId;

  setUp(() async {
    db = await criarBancoTeste();
    controller = AgendaController(db: db, profId: kProfissionalLocalId);
    pacienteId = await inserirPacienteTeste(db);
  });

  tearDown(() async {
    await db.close();
  });

  test(
    'criarAgendamento calcula dataHoraFim e limpa observação vazia',
    () async {
      final inicio = DateTime(2026, 12, 20, 9, 0);

      await controller.criarAgendamento(
        pacienteId: pacienteId,
        dataHoraInicio: inicio,
        duracao: const Duration(minutes: 50),
        observacoes: '   ',
      );

      final lista = await db.select(db.agendamentos).get();
      expect(lista, hasLength(1));

      final ag = lista.first;
      expect(ag.pacienteId, pacienteId);
      expect(ag.dataHoraInicio, inicio);
      expect(ag.dataHoraFim, DateTime(2026, 12, 20, 9, 50));
      expect(ag.observacoesAgenda, isNull);
      expect(ag.status, 'agendado');
    },
  );

  test('atualizarStatus altera status e marca registro como pending', () async {
    await controller.criarAgendamento(
      pacienteId: pacienteId,
      dataHoraInicio: DateTime(2026, 12, 20, 14, 0),
      duracao: const Duration(hours: 1),
      observacoes: 'Levar aparelho TENS',
    );
    final ag = (await db.select(db.agendamentos).get()).first;

    await controller.atualizarStatus(ag.id, 'realizado');

    final atualizado = (await db.select(db.agendamentos).get()).first;
    expect(atualizado.status, 'realizado');
    expect(atualizado.observacoesAgenda, 'Levar aparelho TENS');
    expect(atualizado.syncStatus, 'pending');
  });
}
