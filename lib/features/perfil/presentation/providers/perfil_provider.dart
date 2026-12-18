import 'dart:typed_data';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:homecare_app/core/database/app_database.dart';
import 'package:homecare_app/core/database/database_provider.dart';
import 'package:homecare_app/core/storage/assinatura_storage_service.dart';
import 'package:homecare_app/features/auth/presentation/providers/auth_provider.dart';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:homecare_app/core/utils/rede_utils.dart';

class DadosProfissional {
  final String id;
  final String nomeCompleto;
  final String email;
  final String especialidade;
  final String? conselhoTipo;
  final String? conselhoNumero;
  final String? cpf;
  final String? enderecoCompleto;
  final String? assinaturaUrl;

  const DadosProfissional({
    required this.id,
    required this.nomeCompleto,
    required this.email,
    required this.especialidade,
    this.conselhoTipo,
    this.conselhoNumero,
    this.cpf,
    this.enderecoCompleto,
    this.assinaturaUrl,
  });

  /// Ex: "CREFITO-7 123456-F" ou null se ambos estiverem vazios
  String? get registroFormatado {
    final partes = [
      if (conselhoTipo != null && conselhoTipo!.trim().isNotEmpty)
        conselhoTipo!.trim(),
      if (conselhoNumero != null && conselhoNumero!.trim().isNotEmpty)
        conselhoNumero!.trim(),
    ];
    return partes.isEmpty ? null : partes.join(' ');
  }
}

class ResultadoSalvarPerfil {
  final bool sincronizado;
  final bool semInternet;
  final String? erroSync;

  const ResultadoSalvarPerfil({
    required this.sincronizado,
    this.semInternet = false,
    this.erroSync,
  });
}

final perfilProfissionalProvider = StreamProvider<DadosProfissional?>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final profId = ref.watch(profissionalAtualIdProvider);

  final query = db.select(db.profissionais)..where((t) => t.id.equals(profId));

  return query.watchSingleOrNull().map((row) {
    if (row == null) return null;
    return DadosProfissional(
      id: row.id,
      nomeCompleto: row.nomeCompleto,
      email: row.email,
      especialidade: row.especialidade,
      conselhoTipo: row.conselhoTipo,
      conselhoNumero: row.conselhoNumero,
      cpf: row.cpf,
      enderecoCompleto: row.enderecoCompleto,
      assinaturaUrl: row.assinaturaUrl,
    );
  });
});

final perfilControllerProvider = Provider<PerfilController>((ref) {
  return PerfilController(
    db: ref.watch(appDatabaseProvider),
    supabase: ref.watch(supabaseClientProvider),
    profId: ref.watch(profissionalAtualIdProvider),
    storage: ref.watch(assinaturaStorageServiceProvider),
  );
});

class PerfilController {
  final AppDatabase db;
  final SupabaseClient supabase;
  final String profId;
  final AssinaturaStorageService? storage;

  PerfilController({
    required this.db,
    required this.supabase,
    required this.profId,
    this.storage,
  });

  String? _limpar(String? v) {
    final t = v?.trim();
    return (t == null || t.isEmpty) ? null : t;
  }

  String _resolverEmail(User? user, Profissionai? existente) {
    final emailUser = user?.email?.trim();
    final emailLocal = existente?.email.trim();
    if (emailUser != null && emailUser.isNotEmpty) return emailUser;
    if (emailLocal != null && emailLocal.isNotEmpty) return emailLocal;
    return '$profId@local.homecare';
  }

  Future<ResultadoSalvarPerfil> salvarPerfil({
    required String nomeCompleto,
    required String especialidade,
    String? conselhoTipo,
    String? conselhoNumero,
    String? cpf,
    String? enderecoCompleto,
  }) async {
    final user = supabase.auth.currentUser;
    final existente = await (db.select(
      db.profissionais,
    )..where((t) => t.id.equals(profId))).getSingleOrNull();

    final email = _resolverEmail(user, existente);
    final nomeFinal = nomeCompleto.trim();
    final espFinal = especialidade.trim();
    final tipoFinal = _limpar(conselhoTipo);
    final numeroFinal = _limpar(conselhoNumero);
    final cpfFinal = _limpar(cpf);
    final enderecoFinal = _limpar(enderecoCompleto);
    final agora = DateTime.now();

    // Preserva assinaturaUrl/logoUrl usando Value.absent() no companion
    await db
        .into(db.profissionais)
        .insertOnConflictUpdate(
          ProfissionaisCompanion.insert(
            id: profId,
            nomeCompleto: nomeFinal,
            email: email,
            especialidade: espFinal,
            conselhoTipo: Value(tipoFinal),
            conselhoNumero: Value(numeroFinal),
            cpf: Value(cpfFinal),
            enderecoCompleto: Value(enderecoFinal),
            updatedAt: Value(agora),
            syncStatus: const Value('pending'),
          ),
        );

    if (user == null) {
      return const ResultadoSalvarPerfil(sincronizado: false);
    }

    if (!await temConexaoRede()) {
      return const ResultadoSalvarPerfil(
        sincronizado: false,
        semInternet: true,
      );
    }

    try {
      await supabase.from('profissionais').upsert({
        'id': profId,
        'nome_completo': nomeFinal,
        'email': email,
        'especialidade': espFinal,
        'conselho_tipo': tipoFinal,
        'conselho_numero': numeroFinal,
        'cpf': cpfFinal,
        'endereco_completo': enderecoFinal,
        'updated_at': agora.toUtc().toIso8601String(),
      }, onConflict: 'id');

      await (db.update(db.profissionais)..where((t) => t.id.equals(profId)))
          .write(const ProfissionaisCompanion(syncStatus: Value('synced')));

      return const ResultadoSalvarPerfil(sincronizado: true);
    } catch (e) {
      if (isErroDeRede(e)) {
        return const ResultadoSalvarPerfil(
          sincronizado: false,
          semInternet: true,
        );
      }
      debugPrint('Erro ao sincronizar perfil: $e');
      return ResultadoSalvarPerfil(sincronizado: false, erroSync: e.toString());
    }
  }

  Future<ResultadoSalvarPerfil> salvarAssinaturaProfissional(
    Uint8List pngBytes,
  ) async {
    final existente = await (db.select(
      db.profissionais,
    )..where((t) => t.id.equals(profId))).getSingleOrNull();
    if (existente == null) {
      throw Exception(
        'Salve os dados básicos do perfil antes de cadastrar a assinatura.',
      );
    }

    final service = storage ?? AssinaturaStorageService(supabase: supabase);
    final pathAntigo = existente.assinaturaUrl;
    final agora = DateTime.now();
    final novoPath =
        '$profId/profissional/assinatura_${agora.millisecondsSinceEpoch}.png';

    await service.salvarLocal(novoPath, pngBytes);

    await (db.update(
      db.profissionais,
    )..where((t) => t.id.equals(profId))).write(
      ProfissionaisCompanion(
        assinaturaUrl: Value(novoPath),
        updatedAt: Value(agora),
        syncStatus: const Value('pending'),
      ),
    );

    final user = supabase.auth.currentUser;
    if (user == null) {
      return const ResultadoSalvarPerfil(sincronizado: false);
    }

    if (!await temConexaoRede()) {
      return const ResultadoSalvarPerfil(
        sincronizado: false,
        semInternet: true,
      );
    }

    try {
      await service.enviarRemoto(novoPath, pngBytes);

      await supabase.from('profissionais').upsert({
        'id': profId,
        'nome_completo': existente.nomeCompleto,
        'email': _resolverEmail(user, existente),
        'especialidade': existente.especialidade,
        'conselho_tipo': existente.conselhoTipo,
        'conselho_numero': existente.conselhoNumero,
        'cpf': existente.cpf,
        'endereco_completo': existente.enderecoCompleto,
        'assinatura_url': novoPath,
        'updated_at': agora.toUtc().toIso8601String(),
      }, onConflict: 'id');

      await (db.update(db.profissionais)..where((t) => t.id.equals(profId)))
          .write(const ProfissionaisCompanion(syncStatus: Value('synced')));

      if (pathAntigo != null && pathAntigo != novoPath) {
        await service.removerLocal(pathAntigo);
        await service.removerRemotoSilencioso(pathAntigo);
      }

      return const ResultadoSalvarPerfil(sincronizado: true);
    } catch (e) {
      if (isErroDeRede(e)) {
        return const ResultadoSalvarPerfil(
          sincronizado: false,
          semInternet: true,
        );
      }
      debugPrint('Erro ao sincronizar assinatura do perfil: $e');
      return ResultadoSalvarPerfil(sincronizado: false, erroSync: e.toString());
    }
  }

  Future<ResultadoSalvarPerfil> removerAssinaturaProfissional() async {
    final existente = await (db.select(
      db.profissionais,
    )..where((t) => t.id.equals(profId))).getSingleOrNull();
    if (existente == null) {
      return const ResultadoSalvarPerfil(sincronizado: false);
    }

    final service = storage ?? AssinaturaStorageService(supabase: supabase);
    final pathAntigo = existente.assinaturaUrl;
    final agora = DateTime.now();

    await (db.update(
      db.profissionais,
    )..where((t) => t.id.equals(profId))).write(
      ProfissionaisCompanion(
        assinaturaUrl: const Value(null),
        updatedAt: Value(agora),
        syncStatus: const Value('pending'),
      ),
    );

    if (pathAntigo != null) {
      await service.removerLocal(pathAntigo);
    }

    final user = supabase.auth.currentUser;
    if (user == null) {
      return const ResultadoSalvarPerfil(sincronizado: false);
    }

    if (!await temConexaoRede()) {
      return const ResultadoSalvarPerfil(
        sincronizado: false,
        semInternet: true,
      );
    }

    try {
      await supabase.from('profissionais').upsert({
        'id': profId,
        'nome_completo': existente.nomeCompleto,
        'email': _resolverEmail(user, existente),
        'especialidade': existente.especialidade,
        'conselho_tipo': existente.conselhoTipo,
        'conselho_numero': existente.conselhoNumero,
        'cpf': existente.cpf,
        'endereco_completo': existente.enderecoCompleto,
        'assinatura_url': null,
        'updated_at': agora.toUtc().toIso8601String(),
      }, onConflict: 'id');

      await (db.update(db.profissionais)..where((t) => t.id.equals(profId)))
          .write(const ProfissionaisCompanion(syncStatus: Value('synced')));

      await service.removerRemotoSilencioso(pathAntigo);
      return const ResultadoSalvarPerfil(sincronizado: true);
    } catch (e) {
      if (isErroDeRede(e)) {
        return const ResultadoSalvarPerfil(
          sincronizado: false,
          semInternet: true,
        );
      }
      debugPrint('Erro ao remover assinatura do perfil: $e');
      return ResultadoSalvarPerfil(sincronizado: false, erroSync: e.toString());
    }
  }
}
