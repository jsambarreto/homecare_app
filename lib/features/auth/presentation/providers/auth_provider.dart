import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:homecare_app/core/database/app_database.dart';
import 'package:homecare_app/core/database/database_provider.dart';

final supabaseClientProvider = Provider<SupabaseClient>((ref) {
  return Supabase.instance.client;
});

final authStateProvider = StreamProvider<AuthState>((ref) {
  return ref.watch(supabaseClientProvider).auth.onAuthStateChange;
});

/// Retorna o UUID do usuário logado no Supabase (ou o ID local se offline/sem login)
final profissionalAtualIdProvider = Provider<String>((ref) {
  final user = ref.watch(supabaseClientProvider).auth.currentUser;
  return user?.id ?? kProfissionalLocalId;
});

final authControllerProvider = Provider<AuthController>((ref) {
  return AuthController(
    ref.watch(supabaseClientProvider),
    ref.watch(appDatabaseProvider),
  );
});

class AuthController {
  final SupabaseClient _supabase;
  final AppDatabase _db;

  AuthController(this._supabase, this._db);

  Future<void> entrar(String email, String password) async {
    final res = await _supabase.auth.signInWithPassword(
      email: email.trim(),
      password: password,
    );
    if (res.user != null) {
      await _garantirPerfilLocal(res.user!);
    }
  }

  Future<void> cadastrar({
    required String nomeCompleto,
    required String especialidade,
    required String email,
    required String password,
  }) async {
    final res = await _supabase.auth.signUp(
      email: email.trim(),
      password: password,
    );
    final user = res.user;
    if (user == null) throw Exception('Não foi possível criar a conta.');

    // 1. Cria o perfil no PostgreSQL (Supabase)
    await _supabase.from('profissionais').upsert({
      'id': user.id,
      'nome_completo': nomeCompleto.trim(),
      'email': email.trim(),
      'especialidade': especialidade.trim(),
    });

    // 2. Espelha no Drift local
    await _db
        .into(_db.profissionais)
        .insertOnConflictUpdate(
          ProfissionaisCompanion.insert(
            id: user.id,
            nomeCompleto: nomeCompleto.trim(),
            email: email.trim(),
            especialidade: especialidade.trim(),
            syncStatus: const Value('synced'),
          ),
        );
  }

  Future<void> sair() async {
    await _supabase.auth.signOut();
  }

  Future<void> _garantirPerfilLocal(User user) async {
    final data = await _supabase
        .from('profissionais')
        .select()
        .eq('id', user.id)
        .maybeSingle();

    if (data != null) {
      await _db
          .into(_db.profissionais)
          .insertOnConflictUpdate(
            ProfissionaisCompanion.insert(
              id: data['id'] as String,
              nomeCompleto: data['nome_completo'] as String,
              email: data['email'] as String,
              especialidade: data['especialidade'] as String,
              syncStatus: const Value('synced'),
            ),
          );
    }
  }
}
