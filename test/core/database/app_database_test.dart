import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:homecare_app/core/database/app_database.dart';
import 'package:homecare_app/core/database/database_provider.dart';

import '../../helpers/test_database.dart';

void main() {
  late AppDatabase db;

  setUp(() async {
    db = await criarBancoTeste();
  });

  tearDown(() async {
    await db.close();
  });

  test(
    'PRAGMA foreign_keys impede inserir paciente sem profissional',
    () async {
      await expectLater(
        db
            .into(db.pacientes)
            .insert(
              PacientesCompanion.insert(
                id: 'pac-orfao',
                profissionalId: 'prof-inexistente',
                nomeCompleto: 'Paciente Inválido',
                enderecoCompleto: 'Rua X, 1',
              ),
            ),
        throwsA(predicate<Object>((e) => e.toString().contains('FOREIGN KEY'))),
      );
    },
  );

  test('PRAGMA foreign_keys impede inserir agendamento sem paciente', () async {
    await expectLater(
      db
          .into(db.agendamentos)
          .insert(
            AgendamentosCompanion.insert(
              id: 'ag-orfao',
              profissionalId: kProfissionalLocalId,
              pacienteId: 'pac-inexistente',
              dataHoraInicio: DateTime(2026, 12, 20, 9, 0),
              dataHoraFim: DateTime(2026, 12, 20, 10, 0),
            ),
          ),
      throwsA(predicate<Object>((e) => e.toString().contains('FOREIGN KEY'))),
    );
  });

  test(
    'watchPacientesAtivos filtra ativos, não deletados e ordena por nome',
    () async {
      await db
          .into(db.profissionais)
          .insert(
            ProfissionaisCompanion.insert(
              id: 'outro-prof',
              nomeCompleto: 'Outro Profissional',
              email: 'outro@homecare.app',
              especialidade: 'Enfermagem',
            ),
          );

      await db
          .into(db.pacientes)
          .insert(
            PacientesCompanion.insert(
              id: 'p-bruno',
              profissionalId: kProfissionalLocalId,
              nomeCompleto: 'Bruno Souza',
              enderecoCompleto: 'Rua B, 2',
            ),
          );
      await db
          .into(db.pacientes)
          .insert(
            PacientesCompanion.insert(
              id: 'p-ana',
              profissionalId: kProfissionalLocalId,
              nomeCompleto: 'Ana Lima',
              enderecoCompleto: 'Rua A, 1',
            ),
          );
      await db
          .into(db.pacientes)
          .insert(
            PacientesCompanion.insert(
              id: 'p-inativo',
              profissionalId: kProfissionalLocalId,
              nomeCompleto: 'Carlos Inativo',
              enderecoCompleto: 'Rua C, 3',
              status: const Value('inativo'),
            ),
          );
      await db
          .into(db.pacientes)
          .insert(
            PacientesCompanion.insert(
              id: 'p-deletado',
              profissionalId: kProfissionalLocalId,
              nomeCompleto: 'Daniela Deletada',
              enderecoCompleto: 'Rua D, 4',
              deletedAt: Value(DateTime(2026, 12, 1)),
            ),
          );
      await db
          .into(db.pacientes)
          .insert(
            PacientesCompanion.insert(
              id: 'p-outro',
              profissionalId: 'outro-prof',
              nomeCompleto: 'Eduarda Outro',
              enderecoCompleto: 'Rua E, 5',
            ),
          );

      final ativos = await db.watchPacientesAtivos(kProfissionalLocalId).first;
      expect(ativos.map((p) => p.nomeCompleto).toList(), [
        'Ana Lima',
        'Bruno Souza',
      ]);
    },
  );

  test(
    'getPacientesPendentesSync e marcarPacienteSincronizado atualizam fila',
    () async {
      final pacId = await inserirPacienteTeste(db);

      final pendentesAntes = await db.getPacientesPendentesSync();
      expect(pendentesAntes.map((p) => p.id).toList(), [pacId]);

      await db.marcarPacienteSincronizado(pacId);

      final pendentesDepois = await db.getPacientesPendentesSync();
      expect(pendentesDepois, isEmpty);
    },
  );
}
