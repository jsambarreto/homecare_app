import 'dart:typed_data';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:homecare_app/core/database/app_database.dart';
import 'package:homecare_app/core/database/database_provider.dart';
import 'package:homecare_app/core/storage/assinatura_storage_service.dart';
import 'package:homecare_app/features/auth/presentation/providers/auth_provider.dart';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:homecare_app/core/utils/rede_utils.dart';

class ResultadoUploadAssinatura {
  final bool enviadaNuvem;
  final bool semInternet;
  final String? erroUpload;

  const ResultadoUploadAssinatura({
    required this.enviadaNuvem,
    this.semInternet = false,
    this.erroUpload,
  });
}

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
    storage: ref.watch(assinaturaStorageServiceProvider),
  );
});

class ProntuarioController {
  final AppDatabase db;
  final String profId;
  final AssinaturaStorageService? storage;
  static const _uuid = Uuid();

  ProntuarioController({required this.db, required this.profId, this.storage});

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

  Future<ResultadoUploadAssinatura> adicionarEvolucao({
    required String pacienteId,
    required String descricaoClinica,
    bool finalizar = false,
    Uint8List? assinaturaPacienteBytes,
  }) async {
    final evolucaoId = _uuid.v4();
    String? storagePath;
    var enviada = false;
    var semInternet = false;
    String? erroUpload;

    if (assinaturaPacienteBytes != null &&
        assinaturaPacienteBytes.isNotEmpty &&
        storage != null) {
      final ts = DateTime.now().millisecondsSinceEpoch;
      storagePath = '$profId/evolucoes/${evolucaoId}_$ts.png';
      await storage!.salvarLocal(storagePath, assinaturaPacienteBytes);

      if (storage!.supabase.auth.currentUser != null) {
        if (!await temConexaoRede()) {
          semInternet = true;
        } else {
          try {
            await storage!.enviarRemoto(storagePath, assinaturaPacienteBytes);
            enviada = true;
          } catch (e) {
            if (isErroDeRede(e)) {
              semInternet = true;
            } else {
              erroUpload = e.toString();
              debugPrint('Erro ao enviar assinatura da evolução: $e');
            }
          }
        }
      }
    }

    await db
        .into(db.evolucoes)
        .insert(
          EvolucoesCompanion.insert(
            id: evolucaoId,
            profissionalId: profId,
            pacienteId: pacienteId,
            descricaoClinica: descricaoClinica.trim(),
            assinaturaPacienteUrl: Value(storagePath),
            finalizado: Value(finalizar),
            syncStatus: const Value('pending'),
          ),
        );

    return ResultadoUploadAssinatura(
      enviadaNuvem: enviada,
      semInternet: semInternet,
      erroUpload: erroUpload,
    );
  }

  Future<ResultadoUploadAssinatura> salvarAssinaturaPaciente({
    required String evolucaoId,
    required Uint8List pngBytes,
  }) async {
    final ev =
        await (db.select(db.evolucoes)..where(
              (e) =>
                  e.id.equals(evolucaoId) &
                  e.profissionalId.equals(profId) &
                  e.deletedAt.isNull(),
            ))
            .getSingleOrNull();

    if (ev == null) {
      throw Exception('Evolução não encontrada.');
    }
    if (ev.finalizado) {
      throw Exception('Evoluções finalizadas são imutáveis.');
    }

    final service = storage;
    if (service == null) {
      throw Exception('Serviço de armazenamento de assinaturas indisponível.');
    }

    final pathAntigo = ev.assinaturaPacienteUrl;
    final agora = DateTime.now();
    final novoPath =
        '$profId/evolucoes/${evolucaoId}_${agora.millisecondsSinceEpoch}.png';

    await service.salvarLocal(novoPath, pngBytes);

    await (db.update(db.evolucoes)..where(
          (e) => e.id.equals(evolucaoId) & e.profissionalId.equals(profId),
        ))
        .write(
          EvolucoesCompanion(
            assinaturaPacienteUrl: Value(novoPath),
            updatedAt: Value(agora),
            syncStatus: const Value('pending'),
          ),
        );

    var enviada = false;
    var semInternet = false;
    String? erroUpload;

    if (service.supabase.auth.currentUser != null) {
      if (!await temConexaoRede()) {
        semInternet = true;
      } else {
        try {
          await service.enviarRemoto(novoPath, pngBytes);
          enviada = true;
          if (pathAntigo != null && pathAntigo != novoPath) {
            await service.removerLocal(pathAntigo);
            await service.removerRemotoSilencioso(pathAntigo);
          }
        } catch (e) {
          if (isErroDeRede(e)) {
            semInternet = true;
          } else {
            erroUpload = e.toString();
            debugPrint('Erro ao enviar assinatura do paciente: $e');
          }
        }
      }
    }

    return ResultadoUploadAssinatura(
      enviadaNuvem: enviada,
      semInternet: semInternet,
      erroUpload: erroUpload,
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
