import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:homecare_app/core/database/app_database.dart';
import 'package:homecare_app/core/database/database_provider.dart';
import 'package:homecare_app/features/auth/presentation/providers/auth_provider.dart';

/// Dados consolidados do profissional para exibição na UI e nos PDFs
class DadosProfissional {
  final String id;
  final String nomeCompleto;
  final String email;
  final String especialidade;
  final String? conselhoTipo;
  final String? conselhoNumero;

  const DadosProfissional({
    required this.id,
    required this.nomeCompleto,
    required this.email,
    required this.especialidade,
    this.conselhoTipo,
    this.conselhoNumero,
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

  Future<void> salvarPerfil({
    required String nomeCompleto,
    required String especialidade,
    String? conselhoTipo,
    String? conselhoNumero,
  }) async {
    final user = supabase.auth.currentUser;
    final email = user?.email ?? '';

    final tipo = conselhoTipo?.trim();
    final tipoFinal = (tipo == null || tipo.isEmpty) ? null : tipo;

    final numero = conselhoNumero?.trim();
    final numeroFinal = (numero == null || numero.isEmpty) ? null : numero;

    // 1. Salva localmente no Drift (offline-first)
    await db
        .into(db.profissionais)
        .insertOnConflictUpdate(
          ProfissionaisCompanion.insert(
            id: profId,
            nomeCompleto: nomeCompleto.trim(),
            email: email,
            especialidade: especialidade.trim(),
            conselhoTipo: Value(tipoFinal),
            conselhoNumero: Value(numeroFinal),
            updatedAt: Value(DateTime.now()),
            syncStatus: const Value('pending'),
          ),
        );

    // 2. Tenta atualizar imediatamente no Supabase se estiver logado e online
    if (user != null) {
      try {
        await supabase.from('profissionais').upsert({
          'id': profId,
          'nome_completo': nomeCompleto.trim(),
          'email': email,
          'especialidade': especialidade.trim(),
          'registro_tipo': tipoFinal,
          'registro_numero': numeroFinal,
          'updated_at': DateTime.now().toIso8601String(),
        }, onConflict: 'id');

        await (db.update(db.profissionais)..where((t) => t.id.equals(profId)))
            .write(const ProfissionaisCompanion(syncStatus: Value('synced')));
      } catch (_) {
        // Permanece 'pending' no Drift se estiver sem internet
      }
    }
  }
}
