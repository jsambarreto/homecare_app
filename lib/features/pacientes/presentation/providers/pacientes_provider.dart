import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:homecare_app/core/database/app_database.dart';
import 'package:homecare_app/core/database/database_provider.dart';
import 'package:homecare_app/features/auth/presentation/providers/auth_provider.dart';

final pacientesAtivosProvider = StreamProvider<List<Paciente>>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final profId = ref.watch(profissionalAtualIdProvider);

  final query = db.select(db.pacientes)
    ..where(
      (p) =>
          p.profissionalId.equals(profId) &
          p.deletedAt.isNull() &
          p.status.equals('ativo'),
    )
    ..orderBy([(p) => OrderingTerm.asc(p.nomeCompleto)]);

  return query.watch();
});

final pacientesControllerProvider = Provider<PacientesController>((ref) {
  return PacientesController(
    db: ref.watch(appDatabaseProvider),
    profId: ref.watch(profissionalAtualIdProvider),
  );
});

class PacientesController {
  final AppDatabase db;
  final String profId;
  static const _uuid = Uuid();

  PacientesController({required this.db, required this.profId});

  String? _limpar(String? valor) {
    final t = valor?.trim();
    return (t == null || t.isEmpty) ? null : t;
  }

  Future<void> criarPaciente({
    required String nomeCompleto,
    required String enderecoCompleto,
    String? cpf,
    String? telefone,
    String? responsavelNome,
    String? responsavelTelefone,
    String tipoAtendimento = 'particular',
    String? convenioNome,
    double valorPadraoSessao = 0.0,
  }) async {
    await db
        .into(db.pacientes)
        .insert(
          PacientesCompanion.insert(
            id: _uuid.v4(),
            profissionalId: profId,
            nomeCompleto: nomeCompleto.trim(),
            cpf: Value(_limpar(cpf)),
            telefone: Value(_limpar(telefone)),
            responsavelNome: Value(_limpar(responsavelNome)),
            responsavelTelefone: Value(_limpar(responsavelTelefone)),
            enderecoCompleto: enderecoCompleto.trim(),
            tipoAtendimento: Value(tipoAtendimento),
            convenioNome: Value(_limpar(convenioNome)),
            valorPadraoSessao: Value(valorPadraoSessao),
            syncStatus: const Value('pending'),
          ),
        );
  }

  Future<void> atualizarPaciente({
    required String id,
    required String nomeCompleto,
    required String enderecoCompleto,
    String? cpf,
    String? telefone,
    String? responsavelNome,
    String? responsavelTelefone,
    String tipoAtendimento = 'particular',
    String? convenioNome,
    double valorPadraoSessao = 0.0,
  }) async {
    await (db.update(db.pacientes)..where((p) => p.id.equals(id))).write(
      PacientesCompanion(
        nomeCompleto: Value(nomeCompleto.trim()),
        cpf: Value(_limpar(cpf)),
        telefone: Value(_limpar(telefone)),
        responsavelNome: Value(_limpar(responsavelNome)),
        responsavelTelefone: Value(_limpar(responsavelTelefone)),
        enderecoCompleto: Value(enderecoCompleto.trim()),
        tipoAtendimento: Value(tipoAtendimento),
        convenioNome: Value(_limpar(convenioNome)),
        valorPadraoSessao: Value(valorPadraoSessao),
        updatedAt: Value(DateTime.now()),
        syncStatus: const Value('pending'),
      ),
    );
  }

  Future<void> arquivarPaciente(String id) async {
    await (db.update(db.pacientes)..where((p) => p.id.equals(id))).write(
      PacientesCompanion(
        status: const Value('inativo'),
        updatedAt: Value(DateTime.now()),
        syncStatus: const Value('pending'),
      ),
    );
  }
}
