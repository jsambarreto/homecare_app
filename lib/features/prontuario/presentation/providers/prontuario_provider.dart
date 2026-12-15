import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/database/database_provider.dart';

final pacientePorIdProvider = StreamProvider.family<Paciente?, String>((
  ref,
  pacienteId,
) {
  final db = ref.watch(appDatabaseProvider);
  return (db.select(
    db.pacientes,
  )..where((p) => p.id.equals(pacienteId))).watchSingleOrNull();
});

final anamnesesDoPacienteProvider =
    StreamProvider.family<List<Anamnese>, String>((ref, pacienteId) {
      final db = ref.watch(appDatabaseProvider);
      return (db.select(db.anamneses)
            ..where(
              (a) => a.pacienteId.equals(pacienteId) & a.deletedAt.isNull(),
            )
            ..orderBy([(a) => OrderingTerm.desc(a.dataAvaliacao)]))
          .watch();
    });

final evolucoesDoPacienteProvider =
    StreamProvider.family<List<Evolucoe>, String>((ref, pacienteId) {
      final db = ref.watch(appDatabaseProvider);
      return (db.select(db.evolucoes)
            ..where(
              (e) => e.pacienteId.equals(pacienteId) & e.deletedAt.isNull(),
            )
            ..orderBy([(e) => OrderingTerm.desc(e.dataAtendimento)]))
          .watch();
    });

final prontuarioControllerProvider = Provider<ProntuarioController>((ref) {
  return ProntuarioController(ref.watch(appDatabaseProvider));
});

class ProntuarioController {
  final AppDatabase _db;
  static const _uuid = Uuid();

  ProntuarioController(this._db);

  Future<void> salvarAnamnese({
    required String pacienteId,
    required String queixaPrincipal,
    String? diagnosticoClinico,
    String? comorbidadesAlergias,
  }) async {
    await _db
        .into(_db.anamneses)
        .insert(
          AnamnesesCompanion.insert(
            id: _uuid.v4(),
            profissionalId: kProfissionalLocalId,
            pacienteId: pacienteId,
            queixaPrincipal: queixaPrincipal.trim(),
            diagnosticoClinico: Value(_nullIfEmpty(diagnosticoClinico)),
            comorbidadesAlergias: Value(_nullIfEmpty(comorbidadesAlergias)),
          ),
        );
  }

  Future<void> adicionarEvolucao({
    required String pacienteId,
    required String descricaoClinica,
    bool finalizar = false,
  }) async {
    await _db
        .into(_db.evolucoes)
        .insert(
          EvolucoesCompanion.insert(
            id: _uuid.v4(),
            profissionalId: kProfissionalLocalId,
            pacienteId: pacienteId,
            descricaoClinica: descricaoClinica.trim(),
            finalizado: Value(finalizar),
          ),
        );
  }

  Future<void> finalizarEvolucao(String evolucaoId) async {
    await (_db.update(
      _db.evolucoes,
    )..where((e) => e.id.equals(evolucaoId))).write(
      EvolucoesCompanion(
        finalizado: const Value(true),
        updatedAt: Value(DateTime.now()),
        syncStatus: const Value('pending'),
      ),
    );
  }

  String? _nullIfEmpty(String? text) {
    final trimmed = text?.trim();
    return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
  }
}
