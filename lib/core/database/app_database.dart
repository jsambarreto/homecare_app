import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'tables/app_tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Profissionais,
    Pacientes,
    PacotesFinanceiros,
    Agendamentos,
    Anamneses,
    Evolucoes,
    AnexosClinicos,
    Pagamentos,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.addColumn(profissionais, profissionais.cpf);
        await m.addColumn(profissionais, profissionais.enderecoCompleto);
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'homecare_local_db');
  }

  // Exemplo 1: Stream reativo de pacientes ativos (atualiza a UI automaticamente)
  Stream<List<Paciente>> watchPacientesAtivos(String profissionalId) {
    return (select(pacientes)
          ..where(
            (p) =>
                p.profissionalId.equals(profissionalId) &
                p.deletedAt.isNull() &
                p.status.equals('ativo'),
          )
          ..orderBy([(p) => OrderingTerm.asc(p.nomeCompleto)]))
        .watch();
  }

  // Exemplo 2: Buscar registros pendentes de sincronização (Push para a nuvem)
  Future<List<Paciente>> getPacientesPendentesSync() {
    return (select(
      pacientes,
    )..where((p) => p.syncStatus.equals('pending'))).get();
  }

  // Exemplo 3: Marcar como sincronizado após confirmação do PostgreSQL
  Future<void> marcarPacienteSincronizado(String id) {
    return (update(pacientes)..where((p) => p.id.equals(id))).write(
      const PacientesCompanion(syncStatus: Value('synced')),
    );
  }
}
