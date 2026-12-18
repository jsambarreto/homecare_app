import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:homecare_app/core/database/app_database.dart';
import 'package:homecare_app/core/database/database_provider.dart';
import 'package:homecare_app/features/auth/presentation/providers/auth_provider.dart';

class DadosProfissional {
  final String id;
  final String nomeCompleto;
  final String email;
  final String especialidade;
  final String? conselhoTipo;
  final String? conselhoNumero;
  final String? cpf;
  final String? enderecoCompleto;

  const DadosProfissional({
    required this.id,
    required this.nomeCompleto,
    required this.email,
    required this.especialidade,
    this.conselhoTipo,
    this.conselhoNumero,
    this.cpf,
    this.enderecoCompleto,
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
  final String? erroSync;

  const ResultadoSalvarPerfil({required this.sincronizado, this.erroSync});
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
    );
  });
});

final perfilControllerProvider = Provider<PerfilController>((ref) {
  return PerfilController(
    db: ref.watch(appDatabaseProvider),
    supabase: ref.watch(supabaseClientProvider),
    profId: ref.watch(profissionalAtualIdProvider),
  );
});

class PerfilController {
  final AppDatabase db;
  final SupabaseClient supabase;
  final String profId;

  PerfilController({
    required this.db,
    required this.supabase,
    required this.profId,
  });

  String? _limpar(String? v) {
    final t = v?.trim();
    return (t == null || t.isEmpty) ? null : t;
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

    final emailUser = user?.email?.trim();
    final emailLocal = existente?.email.trim();
    final email = (emailUser != null && emailUser.isNotEmpty)
        ? emailUser
        : (emailLocal != null && emailLocal.isNotEmpty)
        ? emailLocal
        : '$profId@local.homecare';

    final nomeFinal = nomeCompleto.trim();
    final espFinal = especialidade.trim();
    final tipoFinal = _limpar(conselhoTipo);
    final numeroFinal = _limpar(conselhoNumero);
    final cpfFinal = _limpar(cpf);
    final enderecoFinal = _limpar(enderecoCompleto);
    final agora = DateTime.now();

    // 1. Salva localmente no Drift (preserva assinaturaUrl/logoUrl via Value.absent)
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

    // 2. Envia para o Supabase se autenticado
    if (user == null) {
      return const ResultadoSalvarPerfil(sincronizado: false);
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
      // Mantém 'pending' localmente e expõe o motivo para a UI
      return ResultadoSalvarPerfil(sincronizado: false, erroSync: e.toString());
    }
  }
}
