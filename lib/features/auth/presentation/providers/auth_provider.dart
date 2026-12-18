import 'dart:typed_data';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:homecare_app/core/database/app_database.dart';
import 'package:homecare_app/core/database/database_provider.dart';
import 'package:homecare_app/core/storage/assinatura_storage_service.dart';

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

final assinaturaStorageServiceProvider = Provider<AssinaturaStorageService>((
  ref,
) {
  return AssinaturaStorageService(supabase: ref.watch(supabaseClientProvider));
});

final assinaturaBytesProvider = FutureProvider.family<Uint8List?, String?>((
  ref,
  storagePath,
) async {
  if (storagePath == null || storagePath.trim().isEmpty) return null;
  return ref.watch(assinaturaStorageServiceProvider).carregarBytes(storagePath);
});

final authControllerProvider = Provider<AuthController>((ref) {
  return AuthController(
    ref.watch(supabaseClientProvider),
    ref.watch(appDatabaseProvider),
    storage: ref.watch(assinaturaStorageServiceProvider),
  );
});

/// Fonte única de sincronização da tabela `profissionais` (usada no login e no SyncEngine)
Future<void> sincronizarPerfilProfissional({
  required AppDatabase db,
  required SupabaseClient supabase,
  required User user,
  AssinaturaStorageService? storage,
}) async {
  final profId = user.id;
  var local = await (db.select(
    db.profissionais,
  )..where((t) => t.id.equals(profId))).getSingleOrNull();

  if (local != null && local.syncStatus == 'pending') {
    await _pushProfissional(
      db: db,
      supabase: supabase,
      local: local,
      user: user,
      storage: storage,
    );
    local = local.copyWith(syncStatus: 'synced');
  }

  final remoto = await supabase
      .from('profissionais')
      .select()
      .eq('id', profId)
      .maybeSingle();

  if (remoto != null) {
    final remotoUpdatedAt = remoto['updated_at'] != null
        ? DateTime.tryParse(remoto['updated_at'].toString())?.toLocal()
        : null;

    final deveAplicar =
        local == null ||
        (remotoUpdatedAt != null &&
            remotoUpdatedAt.toUtc().isAfter(local.updatedAt.toUtc()));

    if (deveAplicar) {
      await db
          .into(db.profissionais)
          .insertOnConflictUpdate(
            ProfissionaisCompanion(
              id: Value(remoto['id'] as String),
              nomeCompleto: Value(remoto['nome_completo'] as String),
              email: Value(remoto['email'] as String),
              especialidade: Value(remoto['especialidade'] as String),
              conselhoTipo: Value(remoto['conselho_tipo'] as String?),
              conselhoNumero: Value(remoto['conselho_numero'] as String?),
              cpf: Value(remoto['cpf'] as String?),
              enderecoCompleto: Value(remoto['endereco_completo'] as String?),
              assinaturaUrl: remoto.containsKey('assinatura_url')
                  ? Value(remoto['assinatura_url'] as String?)
                  : const Value.absent(),
              logoUrl: remoto.containsKey('logo_url')
                  ? Value(remoto['logo_url'] as String?)
                  : const Value.absent(),
              updatedAt: Value(remotoUpdatedAt ?? DateTime.now()),
              deletedAt: Value(
                remoto['deleted_at'] != null
                    ? DateTime.tryParse(remoto['deleted_at'].toString())
                          ?.toLocal()
                    : null,
              ),
              syncStatus: const Value('synced'),
            ),
          );
    }
    return;
  }

  // Registro ainda ausente no Supabase (ex.: primeiro login pós-confirmação de e-mail)
  if (local != null) {
    await _pushProfissional(
      db: db,
      supabase: supabase,
      local: local,
      user: user,
      storage: storage,
    );
    return;
  }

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

  await supabase.from('profissionais').upsert({
    'id': profId,
    'nome_completo': nome,
    'email': email,
    'especialidade': esp,
    'updated_at': agora.toUtc().toIso8601String(),
  }, onConflict: 'id');

  await db
      .into(db.profissionais)
      .insertOnConflictUpdate(
        ProfissionaisCompanion(
          id: Value(profId),
          nomeCompleto: Value(nome),
          email: Value(email),
          especialidade: Value(esp),
          updatedAt: Value(agora),
          syncStatus: const Value('synced'),
        ),
      );
}

Future<void> _pushProfissional({
  required AppDatabase db,
  required SupabaseClient supabase,
  required Profissionai local,
  required User user,
  AssinaturaStorageService? storage,
}) async {
  final service = storage ?? AssinaturaStorageService(supabase: supabase);
  await service.garantirUploadLocal(local.assinaturaUrl);

  final payload = <String, dynamic>{
    'id': user.id,
    'nome_completo': local.nomeCompleto,
    'email': local.email.isNotEmpty ? local.email : (user.email ?? ''),
    'especialidade': local.especialidade,
    'conselho_tipo': local.conselhoTipo,
    'conselho_numero': local.conselhoNumero,
    'cpf': local.cpf,
    'endereco_completo': local.enderecoCompleto,
    'assinatura_url': local.assinaturaUrl,
    'updated_at': local.updatedAt.toUtc().toIso8601String(),
    'deleted_at': local.deletedAt?.toUtc().toIso8601String(),
  };

  if (local.logoUrl != null) {
    payload['logo_url'] = local.logoUrl;
  }

  await supabase.from('profissionais').upsert(payload, onConflict: 'id');

  await (db.update(db.profissionais)..where((t) => t.id.equals(local.id)))
      .write(const ProfissionaisCompanion(syncStatus: Value('synced')));
}

class AuthController {
  final SupabaseClient _supabase;
  final AppDatabase _db;
  final AssinaturaStorageService? _storage;

  AuthController(this._supabase, this._db, {AssinaturaStorageService? storage})
    : _storage = storage;

  Future<void> entrar(String email, String password) async {
    final res = await _supabase.auth.signInWithPassword(
      email: email.trim(),
      password: password,
    );
    if (res.user != null) {
      try {
        await sincronizarPerfilProfissional(
          db: _db,
          supabase: _supabase,
          user: res.user!,
          storage: _storage,
        );
      } catch (_) {
        // Caso falhe rede/RLS agora, o SyncEngine tentará novamente logo após o login.
      }
    }
  }

  /// Retorna `true` se já entrou autenticado e `false` se aguarda confirmação de e-mail.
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
}
