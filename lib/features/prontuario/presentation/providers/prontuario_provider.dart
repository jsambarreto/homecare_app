import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:homecare_app/core/database/app_database.dart';
import 'package:homecare_app/core/database/database_provider.dart';
import 'package:homecare_app/features/auth/presentation/providers/auth_provider.dart';

final pacientePorIdProvider = StreamProvider.family<Paciente?, String>((
  ref,
  pacienteId,
) {
  final db = ref.watch(appDatabaseProvider);
  final profId = ref.watch(profissionalAtualIdProvider);
  return (db.select(db.pacientes)..where(
        (p) =>
            p.id.equals(pacienteId) &
            p.profissionalId.equals(profId) &
            p.deletedAt.isNull(),
      ))
      .watchSingleOrNull();
});

final anamnesesDoPacienteProvider =
    StreamProvider.family<List<Anamnese>, String>((ref, pacienteId) {
      final db = ref.watch(appDatabaseProvider);
      final profId = ref.watch(profissionalAtualIdProvider);
      return (db.select(db.anamneses)
            ..where(
              (a) =>
                  a.pacienteId.equals(pacienteId) &
                  a.profissionalId.equals(profId) &
                  a.deletedAt.isNull(),
            )
            ..orderBy([(a) => OrderingTerm.desc(a.dataAvaliacao)]))
          .watch();
    });

final evolucoesDoPacienteProvider =
    StreamProvider.family<List<Evolucoe>, String>((ref, pacienteId) {
      final db = ref.watch(appDatabaseProvider);
      final profId = ref.watch(profissionalAtualIdProvider);
      return (db.select(db.evolucoes)
            ..where(
              (e) =>
                  e.pacienteId.equals(pacienteId) &
                  e.profissionalId.equals(profId) &
                  e.deletedAt.isNull(),
            )
            ..orderBy([(e) => OrderingTerm.desc(e.dataAtendimento)]))
          .watch();
    });

final prontuarioControllerProvider = Provider<ProntuarioController>((ref) {
  return ProntuarioController(
    db: ref.watch(appDatabaseProvider),
    profId: ref.watch(profissionalAtualIdProvider),
  );
});

class ProntuarioController {
  final AppDatabase db;
  final String profId;
  static const _uuid = Uuid();

  ProntuarioController({required this.db, required this.profId});

  Future<void> salvarAnamnese({
    required String pacienteId,
    required String queixaPrincipal,
    String? diagnosticoClinico,
    String? comorbidadesAlergias,
  }) async {
    await db
        .into(db.anamneses)
        .insert(
          AnamnesesCompanion.insert(
            id: _uuid.v4(),
            profissionalId: profId,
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
    await db
        .into(db.evolucoes)
        .insert(
          EvolucoesCompanion.insert(
            id: _uuid.v4(),
            profissionalId: profId,
            pacienteId: pacienteId,
            descricaoClinica: descricaoClinica.trim(),
            finalizado: Value(finalizar),
          ),
        );
  }

  Future<void> finalizarEvolucao(String evolucaoId) async {
    await (db.update(db.evolucoes)..where(
          (e) =>
              e.id.equals(evolucaoId) &
              e.profissionalId.equals(profId) &
              e.deletedAt.isNull(),
        ))
        .write(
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
