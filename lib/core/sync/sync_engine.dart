import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:homecare_app/core/database/app_database.dart';
import 'package:homecare_app/core/database/database_provider.dart';
import 'package:homecare_app/features/auth/presentation/providers/auth_provider.dart';

final syncEmAndamentoProvider = StateProvider<bool>((ref) => false);

final syncEngineProvider = Provider<SyncEngine>((ref) {
  return SyncEngine(
    db: ref.watch(appDatabaseProvider),
    supabase: ref.watch(supabaseClientProvider),
  );
});

class SyncEngine {
  final AppDatabase db;
  final SupabaseClient supabase;

  SyncEngine({required this.db, required this.supabase});

  Future<bool> _temInternet() async {
    final result = await Connectivity().checkConnectivity();
    return !result.contains(ConnectivityResult.none);
  }

  /// Sincroniza todas as tabelas respeitando a ordem das chaves estrangeiras
  Future<void> sincronizarTudo() async {
    final user = supabase.auth.currentUser;
    if (user == null) throw Exception('Usuário não autenticado.');
    if (!await _temInternet()) throw Exception('Sem conexão com a internet.');

    final profId = user.id;

    // 0. Profissional primeiro (satisfaz FK das tabelas filhas com PRAGMA foreign_keys = ON)
    await _syncProfissional(user);

    // 1. Pacientes (base para todas as demais tabelas)
    await _syncPacientes(profId);

    // 2. Agendamentos (referenciado por evoluções e pagamentos)
    await _syncAgendamentos(profId);

    // 3. Módulo clínico e financeiro
    await _syncAnamneses(profId);
    await _syncEvolucoes(profId);
    await _syncPagamentos(profId);
  }

  // ---------------------------------------------------------------------------
  // 0. PROFISSIONAL
  // ---------------------------------------------------------------------------
  Future<void> _syncProfissional(User user) async {
    final profId = user.id;
    final local = await (db.select(
      db.profissionais,
    )..where((t) => t.id.equals(profId))).getSingleOrNull();

    if (local != null && local.syncStatus == 'pending') {
      await _pushProfissional(local, user);
    }

    final remoto = await supabase
        .from('profissionais')
        .select()
        .eq('id', profId)
        .maybeSingle();

    if (remoto != null) {
      final remotoUpdatedAt = _parseDateTimeLocal(remoto['updated_at']);
      final deveAplicar = _deveAplicarRemoto(
        localExists: local != null,
        localProfId: local?.id,
        profId: profId,
        localSyncStatus: local?.syncStatus,
        localUpdatedAt: local?.updatedAt,
        remotoUpdatedAt: remotoUpdatedAt,
      );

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
                assinaturaUrl: Value(remoto['assinatura_url'] as String?),
                logoUrl: Value(remoto['logo_url'] as String?),
                updatedAt: Value(remotoUpdatedAt ?? DateTime.now()),
                deletedAt: Value(_parseDateTimeLocal(remoto['deleted_at'])),
                syncStatus: const Value('synced'),
              ),
            );
      }
      return;
    }

    // Se o registro ainda não existe no Supabase (ex.: cadastro com confirmação de e-mail)
    if (local != null) {
      await _pushProfissional(local, user);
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

  Future<void> _pushProfissional(Profissionai local, User user) async {
    final payload = <String, dynamic>{
      'id': user.id,
      'nome_completo': local.nomeCompleto,
      'email': local.email.isNotEmpty ? local.email : (user.email ?? ''),
      'especialidade': local.especialidade,
      'conselho_tipo': local.conselhoTipo,
      'conselho_numero': local.conselhoNumero,
      'cpf': local.cpf,
      'endereco_completo': local.enderecoCompleto,
      'updated_at': local.updatedAt.toUtc().toIso8601String(),
      'deleted_at': local.deletedAt?.toUtc().toIso8601String(),
    };

    // Envia apenas se preenchido para evitar erro caso as colunas ainda não existam na nuvem
    if (local.assinaturaUrl != null) {
      payload['assinatura_url'] = local.assinaturaUrl;
    }
    if (local.logoUrl != null) {
      payload['logo_url'] = local.logoUrl;
    }

    await supabase.from('profissionais').upsert(payload, onConflict: 'id');

    await (db.update(db.profissionais)..where((t) => t.id.equals(local.id)))
        .write(const ProfissionaisCompanion(syncStatus: Value('synced')));
  }

  // ---------------------------------------------------------------------------
  // 1. PACIENTES
  // ---------------------------------------------------------------------------
  Future<void> _syncPacientes(String profId) async {
    final pendentes =
        await (db.select(db.pacientes)..where(
              (t) =>
                  t.syncStatus.equals('pending') &
                  (t.profissionalId.equals(profId) |
                      t.profissionalId.equals(kProfissionalLocalId)),
            ))
            .get();

    for (final p in pendentes) {
      await supabase.from('pacientes').upsert({
        'id': p.id,
        'profissional_id': profId,
        'nome_completo': p.nomeCompleto,
        'cpf': p.cpf,
        'data_nascimento': p.dataNascimento != null
            ? _formatDateOnly(p.dataNascimento!)
            : null,
        'telefone': p.telefone,
        'responsavel_nome': p.responsavelNome,
        'responsavel_telefone': p.responsavelTelefone,
        'endereco_completo': p.enderecoCompleto,
        'latitude': p.latitude,
        'longitude': p.longitude,
        'tipo_atendimento': p.tipoAtendimento,
        'convenio_nome': p.convenioNome,
        'valor_padrao_sessao': p.valorPadraoSessao,
        'status': p.status,
        'updated_at': p.updatedAt.toUtc().toIso8601String(),
        'deleted_at': p.deletedAt?.toUtc().toIso8601String(),
      }, onConflict: 'id');

      await (db.update(db.pacientes)..where((t) => t.id.equals(p.id))).write(
        PacientesCompanion(
          profissionalId: Value(profId),
          syncStatus: const Value('synced'),
        ),
      );
    }

    final remotos = await supabase
        .from('pacientes')
        .select()
        .eq('profissional_id', profId);

    final locaisPorId = {
      for (final item in await db.select(db.pacientes).get()) item.id: item,
    };

    for (final r in remotos) {
      final id = r['id'] as String;
      final local = locaisPorId[id];
      final remotoUpdatedAt = _parseDateTimeLocal(r['updated_at']);

      if (!_deveAplicarRemoto(
        localExists: local != null,
        localProfId: local?.profissionalId,
        profId: profId,
        localSyncStatus: local?.syncStatus,
        localUpdatedAt: local?.updatedAt,
        remotoUpdatedAt: remotoUpdatedAt,
      )) {
        continue;
      }

      await db
          .into(db.pacientes)
          .insertOnConflictUpdate(
            PacientesCompanion(
              id: Value(id),
              profissionalId: Value(r['profissional_id'] as String),
              nomeCompleto: Value(r['nome_completo'] as String),
              cpf: Value(r['cpf'] as String?),
              dataNascimento: Value(_parseDateOnly(r['data_nascimento'])),
              telefone: Value(r['telefone'] as String?),
              responsavelNome: Value(r['responsavel_nome'] as String?),
              responsavelTelefone: Value(r['responsavel_telefone'] as String?),
              enderecoCompleto: Value(r['endereco_completo'] as String),
              latitude: Value((r['latitude'] as num?)?.toDouble()),
              longitude: Value((r['longitude'] as num?)?.toDouble()),
              tipoAtendimento: Value(
                r['tipo_atendimento'] as String? ?? 'particular',
              ),
              convenioNome: Value(r['convenio_nome'] as String?),
              valorPadraoSessao: Value(
                (r['valor_padrao_sessao'] as num?)?.toDouble() ?? 0.0,
              ),
              status: Value(r['status'] as String? ?? 'ativo'),
              updatedAt: Value(remotoUpdatedAt ?? DateTime.now()),
              deletedAt: Value(_parseDateTimeLocal(r['deleted_at'])),
              syncStatus: const Value('synced'),
            ),
          );
    }
  }

  // ---------------------------------------------------------------------------
  // 2. AGENDAMENTOS
  // ---------------------------------------------------------------------------
  Future<void> _syncAgendamentos(String profId) async {
    final pendentes =
        await (db.select(db.agendamentos)..where(
              (t) =>
                  t.syncStatus.equals('pending') &
                  (t.profissionalId.equals(profId) |
                      t.profissionalId.equals(kProfissionalLocalId)),
            ))
            .get();

    for (final a in pendentes) {
      await supabase.from('agendamentos').upsert({
        'id': a.id,
        'profissional_id': profId,
        'paciente_id': a.pacienteId,
        'pacote_id': a.pacoteId,
        'data_hora_inicio': a.dataHoraInicio.toUtc().toIso8601String(),
        'data_hora_fim': a.dataHoraFim.toUtc().toIso8601String(),
        'status': a.status,
        'recorrencia_regra': a.recorrenciaRegra,
        'ordem_rota': a.ordemRota,
        'observacoes_agenda': a.observacoesAgenda,
        'updated_at': a.updatedAt.toUtc().toIso8601String(),
        'deleted_at': a.deletedAt?.toUtc().toIso8601String(),
      }, onConflict: 'id');

      await (db.update(db.agendamentos)..where((t) => t.id.equals(a.id))).write(
        AgendamentosCompanion(
          profissionalId: Value(profId),
          syncStatus: const Value('synced'),
        ),
      );
    }

    final remotos = await supabase
        .from('agendamentos')
        .select()
        .eq('profissional_id', profId);

    final locaisPorId = {
      for (final item in await db.select(db.agendamentos).get()) item.id: item,
    };

    for (final r in remotos) {
      final id = r['id'] as String;
      final local = locaisPorId[id];
      final remotoUpdatedAt = _parseDateTimeLocal(r['updated_at']);

      if (!_deveAplicarRemoto(
        localExists: local != null,
        localProfId: local?.profissionalId,
        profId: profId,
        localSyncStatus: local?.syncStatus,
        localUpdatedAt: local?.updatedAt,
        remotoUpdatedAt: remotoUpdatedAt,
      )) {
        continue;
      }

      await db
          .into(db.agendamentos)
          .insertOnConflictUpdate(
            AgendamentosCompanion(
              id: Value(id),
              profissionalId: Value(r['profissional_id'] as String),
              pacienteId: Value(r['paciente_id'] as String),
              pacoteId: Value(r['pacote_id'] as String?),
              dataHoraInicio: Value(
                DateTime.parse(r['data_hora_inicio'] as String).toLocal(),
              ),
              dataHoraFim: Value(
                DateTime.parse(r['data_hora_fim'] as String).toLocal(),
              ),
              status: Value(r['status'] as String? ?? 'agendado'),
              recorrenciaRegra: Value(r['recorrencia_regra'] as String?),
              ordemRota: Value(r['ordem_rota'] as int?),
              observacoesAgenda: Value(r['observacoes_agenda'] as String?),
              updatedAt: Value(remotoUpdatedAt ?? DateTime.now()),
              deletedAt: Value(_parseDateTimeLocal(r['deleted_at'])),
              syncStatus: const Value('synced'),
            ),
          );
    }
  }

  // ---------------------------------------------------------------------------
  // 3. ANAMNESES
  // ---------------------------------------------------------------------------
  Future<void> _syncAnamneses(String profId) async {
    final pendentes =
        await (db.select(db.anamneses)..where(
              (t) =>
                  t.syncStatus.equals('pending') &
                  (t.profissionalId.equals(profId) |
                      t.profissionalId.equals(kProfissionalLocalId)),
            ))
            .get();

    for (final a in pendentes) {
      await supabase.from('anamneses').upsert({
        'id': a.id,
        'profissional_id': profId,
        'paciente_id': a.pacienteId,
        'queixa_principal': a.queixaPrincipal,
        'diagnostico_clinico': a.diagnosticoClinico,
        'comorbidades_alergias': a.comorbidadesAlergias,
        'dados_especificos': _decodeJsonSafe(a.dadosEspecificosJson),
        'data_avaliacao': a.dataAvaliacao.toUtc().toIso8601String(),
        'updated_at': a.updatedAt.toUtc().toIso8601String(),
        'deleted_at': a.deletedAt?.toUtc().toIso8601String(),
      }, onConflict: 'id');

      await (db.update(db.anamneses)..where((t) => t.id.equals(a.id))).write(
        AnamnesesCompanion(
          profissionalId: Value(profId),
          syncStatus: const Value('synced'),
        ),
      );
    }

    final remotos = await supabase
        .from('anamneses')
        .select()
        .eq('profissional_id', profId);

    final locaisPorId = {
      for (final item in await db.select(db.anamneses).get()) item.id: item,
    };

    for (final r in remotos) {
      final id = r['id'] as String;
      final local = locaisPorId[id];
      final remotoUpdatedAt = _parseDateTimeLocal(r['updated_at']);

      if (!_deveAplicarRemoto(
        localExists: local != null,
        localProfId: local?.profissionalId,
        profId: profId,
        localSyncStatus: local?.syncStatus,
        localUpdatedAt: local?.updatedAt,
        remotoUpdatedAt: remotoUpdatedAt,
      )) {
        continue;
      }

      await db
          .into(db.anamneses)
          .insertOnConflictUpdate(
            AnamnesesCompanion(
              id: Value(id),
              profissionalId: Value(r['profissional_id'] as String),
              pacienteId: Value(r['paciente_id'] as String),
              queixaPrincipal: Value(r['queixa_principal'] as String),
              diagnosticoClinico: Value(r['diagnostico_clinico'] as String?),
              comorbidadesAlergias: Value(
                r['comorbidades_alergias'] as String?,
              ),
              dadosEspecificosJson: Value(
                jsonEncode(r['dados_especificos'] ?? {}),
              ),
              dataAvaliacao: Value(
                DateTime.parse(r['data_avaliacao'] as String).toLocal(),
              ),
              updatedAt: Value(remotoUpdatedAt ?? DateTime.now()),
              deletedAt: Value(_parseDateTimeLocal(r['deleted_at'])),
              syncStatus: const Value('synced'),
            ),
          );
    }
  }

  // ---------------------------------------------------------------------------
  // 4. EVOLUÇÕES CLÍNICAS
  // ---------------------------------------------------------------------------
  Future<void> _syncEvolucoes(String profId) async {
    final pendentes =
        await (db.select(db.evolucoes)..where(
              (t) =>
                  t.syncStatus.equals('pending') &
                  (t.profissionalId.equals(profId) |
                      t.profissionalId.equals(kProfissionalLocalId)),
            ))
            .get();

    for (final e in pendentes) {
      await supabase.from('evolucoes').upsert({
        'id': e.id,
        'profissional_id': profId,
        'paciente_id': e.pacienteId,
        'agendamento_id': e.agendamentoId,
        'evolucao_pai_id': e.evolucaoPaiId,
        'data_atendimento': e.dataAtendimento.toUtc().toIso8601String(),
        'descricao_clinica': e.descricaoClinica,
        'sinais_vitais': _decodeJsonSafe(e.sinaisVitaisJson),
        'assinatura_paciente_url': e.assinaturaPacienteUrl,
        'finalizado': e.finalizado,
        'updated_at': e.updatedAt.toUtc().toIso8601String(),
        'deleted_at': e.deletedAt?.toUtc().toIso8601String(),
      }, onConflict: 'id');

      await (db.update(db.evolucoes)..where((t) => t.id.equals(e.id))).write(
        EvolucoesCompanion(
          profissionalId: Value(profId),
          syncStatus: const Value('synced'),
        ),
      );
    }

    final remotos = await supabase
        .from('evolucoes')
        .select()
        .eq('profissional_id', profId);

    final locaisPorId = {
      for (final item in await db.select(db.evolucoes).get()) item.id: item,
    };

    for (final r in remotos) {
      final id = r['id'] as String;
      final local = locaisPorId[id];
      final remotoUpdatedAt = _parseDateTimeLocal(r['updated_at']);

      if (!_deveAplicarRemoto(
        localExists: local != null,
        localProfId: local?.profissionalId,
        profId: profId,
        localSyncStatus: local?.syncStatus,
        localUpdatedAt: local?.updatedAt,
        remotoUpdatedAt: remotoUpdatedAt,
      )) {
        continue;
      }

      await db
          .into(db.evolucoes)
          .insertOnConflictUpdate(
            EvolucoesCompanion(
              id: Value(id),
              profissionalId: Value(r['profissional_id'] as String),
              pacienteId: Value(r['paciente_id'] as String),
              agendamentoId: Value(r['agendamento_id'] as String?),
              evolucaoPaiId: Value(r['evolucao_pai_id'] as String?),
              dataAtendimento: Value(
                DateTime.parse(r['data_atendimento'] as String).toLocal(),
              ),
              descricaoClinica: Value(r['descricao_clinica'] as String),
              sinaisVitaisJson: Value(jsonEncode(r['sinais_vitais'] ?? {})),
              assinaturaPacienteUrl: Value(
                r['assinatura_paciente_url'] as String?,
              ),
              finalizado: Value(r['finalizado'] as bool? ?? false),
              updatedAt: Value(remotoUpdatedAt ?? DateTime.now()),
              deletedAt: Value(_parseDateTimeLocal(r['deleted_at'])),
              syncStatus: const Value('synced'),
            ),
          );
    }
  }

  // ---------------------------------------------------------------------------
  // 5. PAGAMENTOS
  // ---------------------------------------------------------------------------
  Future<void> _syncPagamentos(String profId) async {
    final pendentes =
        await (db.select(db.pagamentos)..where(
              (t) =>
                  t.syncStatus.equals('pending') &
                  (t.profissionalId.equals(profId) |
                      t.profissionalId.equals(kProfissionalLocalId)),
            ))
            .get();

    for (final p in pendentes) {
      await supabase.from('pagamentos').upsert({
        'id': p.id,
        'profissional_id': profId,
        'paciente_id': p.pacienteId,
        'agendamento_id': p.agendamentoId,
        'pacote_id': p.pacoteId,
        'valor': p.valor,
        'data_vencimento': _formatDateOnly(p.dataVencimento),
        'data_pagamento': p.dataPagamento != null
            ? _formatDateOnly(p.dataPagamento!)
            : null,
        'forma_pagamento': p.formaPagamento,
        'status': p.status,
        'recibo_gerado': p.reciboGerado,
        'updated_at': p.updatedAt.toUtc().toIso8601String(),
        'deleted_at': p.deletedAt?.toUtc().toIso8601String(),
      }, onConflict: 'id');

      await (db.update(db.pagamentos)..where((t) => t.id.equals(p.id))).write(
        PagamentosCompanion(
          profissionalId: Value(profId),
          syncStatus: const Value('synced'),
        ),
      );
    }

    final remotos = await supabase
        .from('pagamentos')
        .select()
        .eq('profissional_id', profId);

    final locaisPorId = {
      for (final item in await db.select(db.pagamentos).get()) item.id: item,
    };

    for (final r in remotos) {
      final id = r['id'] as String;
      final local = locaisPorId[id];
      final remotoUpdatedAt = _parseDateTimeLocal(r['updated_at']);

      if (!_deveAplicarRemoto(
        localExists: local != null,
        localProfId: local?.profissionalId,
        profId: profId,
        localSyncStatus: local?.syncStatus,
        localUpdatedAt: local?.updatedAt,
        remotoUpdatedAt: remotoUpdatedAt,
      )) {
        continue;
      }

      await db
          .into(db.pagamentos)
          .insertOnConflictUpdate(
            PagamentosCompanion(
              id: Value(id),
              profissionalId: Value(r['profissional_id'] as String),
              pacienteId: Value(r['paciente_id'] as String),
              agendamentoId: Value(r['agendamento_id'] as String?),
              pacoteId: Value(r['pacote_id'] as String?),
              valor: Value((r['valor'] as num).toDouble()),
              dataVencimento: Value(
                _parseDateOnly(r['data_vencimento']) ?? DateTime.now(),
              ),
              dataPagamento: Value(_parseDateOnly(r['data_pagamento'])),
              formaPagamento: Value(r['forma_pagamento'] as String?),
              status: Value(r['status'] as String? ?? 'pendente'),
              reciboGerado: Value(r['recibo_gerado'] as bool? ?? false),
              updatedAt: Value(remotoUpdatedAt ?? DateTime.now()),
              deletedAt: Value(_parseDateTimeLocal(r['deleted_at'])),
              syncStatus: const Value('synced'),
            ),
          );
    }
  }

  // ---------------------------------------------------------------------------
  // HELPERS
  // ---------------------------------------------------------------------------
  bool _deveAplicarRemoto({
    required bool localExists,
    required String? localProfId,
    required String profId,
    required String? localSyncStatus,
    required DateTime? localUpdatedAt,
    required DateTime? remotoUpdatedAt,
  }) {
    if (!localExists || localUpdatedAt == null) return true;
    if (localProfId != profId) return true;
    if (remotoUpdatedAt == null) return false;

    final localUtc = localUpdatedAt.toUtc();
    final remotoUtc = remotoUpdatedAt.toUtc();

    return remotoUtc.isAfter(localUtc);
  }

  String _formatDateOnly(DateTime d) {
    final y = d.year.toString().padLeft(4, '0');
    final m = d.month.toString().padLeft(2, '0');
    final day = d.day.toString().padLeft(2, '0');
    return '$y-$m-$day';
  }

  DateTime? _parseDateOnly(dynamic value) {
    if (value == null) return null;
    final datePart = value.toString().split('T').first;
    return DateTime.tryParse(datePart);
  }

  DateTime? _parseDateTimeLocal(dynamic value) {
    if (value == null) return null;
    return DateTime.tryParse(value.toString())?.toLocal();
  }

  Map<String, dynamic> _decodeJsonSafe(String raw) {
    try {
      final decoded = jsonDecode(raw);
      return decoded is Map<String, dynamic> ? decoded : {};
    } catch (_) {
      return {};
    }
  }
}
