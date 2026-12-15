import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/database/database_provider.dart';

final pacientesAtivosProvider = StreamProvider<List<Paciente>>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return db.watchPacientesAtivos(kProfissionalLocalId);
});

final pacientesControllerProvider = Provider<PacientesController>((ref) {
  return PacientesController(ref.watch(appDatabaseProvider));
});

class PacientesController {
  final AppDatabase _db;
  static const _uuid = Uuid();

  PacientesController(this._db);

  Future<void> adicionarPaciente({
    required String nomeCompleto,
    required String enderecoCompleto,
    String? telefone,
    double valorPadraoSessao = 0.0,
  }) async {
    await _db
        .into(_db.pacientes)
        .insert(
          PacientesCompanion.insert(
            id: _uuid.v4(),
            profissionalId: kProfissionalLocalId,
            nomeCompleto: nomeCompleto.trim(),
            enderecoCompleto: enderecoCompleto.trim(),
            telefone: Value(
              telefone?.trim().isEmpty == true ? null : telefone?.trim(),
            ),
            valorPadraoSessao: Value(valorPadraoSessao),
          ),
        );
  }
}
