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

/// Reage imediatamente a login/logout sem ficar preso no ID local
final profissionalAtualIdProvider = Provider<String>((ref) {
  final authState = ref.watch(authStateProvider);
  final user =
      authState.valueOrNull?.session?.user ??
      ref.watch(supabaseClientProvider).auth.currentUser;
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
      try {
        await _garantirPerfilLocal(res.user!);
      } catch (_) {
        // Caso haja falha de rede/RLS ao puxar o perfil agora,
        // o SyncEngine tentará novamente logo após o login.
      }
    }
  }

  /// Retorna `true` se o usuário já entrou autenticado (sem confirmação de e-mail pendente)
  /// e `false` se o Supabase aguardará confirmação de e-mail antes de criar a sessão.
  Future<bool> cadastrar({
    required String nomeCompleto,
    required String especialidade,
    required String email,
    required String password,
  }) async {
    final nome = nomeCompleto.trim();
    final esp = especialidade.trim();
    final emailLimpo = email.trim();

    final res = await _supabase.auth.signUp(
      email: emailLimpo,
      password: password,
      data: {'nome_completo': nome, 'especialidade': esp},
    );
    final user = res.user;
    if (user == null) throw Exception('Não foi possível criar a conta.');

    // Sem sessão ativa (confirmação de e-mail ligada), o upsert falharia por RLS.
    // No primeiro login após confirmar, _garantirPerfilLocal / SyncEngine criarão o registro.
    if (res.session == null) {
      return false;
    }

    final agora = DateTime.now();

    await _supabase.from('profissionais').upsert({
      'id': user.id,
      'nome_completo': nome,
      'email': emailLimpo,
      'especialidade': esp,
      'updated_at': agora.toUtc().toIso8601String(),
    }, onConflict: 'id');

    await _db
        .into(_db.profissionais)
        .insertOnConflictUpdate(
          ProfissionaisCompanion(
            id: Value(user.id),
            nomeCompleto: Value(nome),
            email: Value(emailLimpo),
            especialidade: Value(esp),
            updatedAt: Value(agora),
            syncStatus: const Value('synced'),
          ),
        );

    return true;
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

    final local = await (_db.select(
      _db.profissionais,
    )..where((t) => t.id.equals(user.id))).getSingleOrNull();

    if (data != null) {
      final remotoUpdatedAt = data['updated_at'] != null
          ? DateTime.tryParse(data['updated_at'].toString())?.toLocal()
          : null;

      if (local != null &&
          local.syncStatus == 'pending' &&
          (remotoUpdatedAt == null ||
              !remotoUpdatedAt.toUtc().isAfter(local.updatedAt.toUtc()))) {
        return;
      }

      await _db
          .into(_db.profissionais)
          .insertOnConflictUpdate(
            ProfissionaisCompanion(
              id: Value(data['id'] as String),
              nomeCompleto: Value(data['nome_completo'] as String),
              email: Value(data['email'] as String),
              especialidade: Value(data['especialidade'] as String),
              conselhoTipo: Value(data['conselho_tipo'] as String?),
              conselhoNumero: Value(data['conselho_numero'] as String?),
              cpf: Value(data['cpf'] as String?),
              enderecoCompleto: Value(data['endereco_completo'] as String?),
              assinaturaUrl: Value(data['assinatura_url'] as String?),
              logoUrl: Value(data['logo_url'] as String?),
              updatedAt: Value(remotoUpdatedAt ?? DateTime.now()),
              deletedAt: Value(
                data['deleted_at'] != null
                    ? DateTime.tryParse(data['deleted_at'].toString())
                          ?.toLocal()
                    : null,
              ),
              syncStatus: const Value('synced'),
            ),
          );
      return;
    }

    // Primeiro login após confirmação de e-mail (registro ainda não criado na tabela)
    if (local != null) return;

    final meta = user.userMetadata ?? const <String, dynamic>{};
    final email = user.email ?? '';
    final nomeMeta = (meta['nome_completo'] as String?)?.trim();
    final espMeta = (meta['especialidade'] as String?)?.trim();
    final nome = (nomeMeta != null && nomeMeta.isNotEmpty)
        ? nomeMeta
        : (email.contains('@') ? email.split('@').first : 'Profissional');
    final esp = (espMeta != null && espMeta.isNotEmpty)
        ? espMeta
        : 'Fisioterapia';
    final agora = DateTime.now();

    await _supabase.from('profissionais').upsert({
      'id': user.id,
      'nome_completo': nome,
      'email': email,
      'especialidade': esp,
      'updated_at': agora.toUtc().toIso8601String(),
    }, onConflict: 'id');

    await _db
        .into(_db.profissionais)
        .insertOnConflictUpdate(
          ProfissionaisCompanion(
            id: Value(user.id),
            nomeCompleto: Value(nome),
            email: Value(email),
            especialidade: Value(esp),
            updatedAt: Value(agora),
            syncStatus: const Value('synced'),
          ),
        );
  }
}
