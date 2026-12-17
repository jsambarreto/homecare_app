import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:homecare_app/core/database/app_database.dart';
import 'package:homecare_app/core/database/database_provider.dart';
import 'package:homecare_app/features/auth/presentation/providers/auth_provider.dart';

class AgendamentoComPaciente {
  final Agendamento agendamento;
  final Paciente paciente;

  AgendamentoComPaciente({required this.agendamento, required this.paciente});
}

// Data selecionada na tela de Agenda (padrão: hoje)
final dataSelecionadaProvider = StateProvider<DateTime>((ref) {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day);
});

// Stream reativo dos agendamentos do dia selecionado com dados do paciente
final agendamentosDoDiaProvider = StreamProvider<List<AgendamentoComPaciente>>((
  ref,
) {
  final db = ref.watch(appDatabaseProvider);
  final profId = ref.watch(profissionalAtualIdProvider);
  final data = ref.watch(dataSelecionadaProvider);

  final inicioDia = DateTime(data.year, data.month, data.day, 0, 0, 0);
  final fimDia = DateTime(data.year, data.month, data.day, 23, 59, 59);

  final query =
      db.select(db.agendamentos).join([
          innerJoin(
            db.pacientes,
            db.pacientes.id.equalsExp(db.agendamentos.pacienteId),
          ),
        ])
        ..where(
          db.agendamentos.profissionalId.equals(profId) &
              db.agendamentos.deletedAt.isNull() &
              db.agendamentos.dataHoraInicio.isBetweenValues(inicioDia, fimDia),
        )
        ..orderBy([OrderingTerm.asc(db.agendamentos.dataHoraInicio)]);

  return query.watch().map((rows) {
    return rows.map((row) {
      return AgendamentoComPaciente(
        agendamento: row.readTable(db.agendamentos),
        paciente: row.readTable(db.pacientes),
      );
    }).toList();
  });
});

final agendaControllerProvider = Provider<AgendaController>((ref) {
  return AgendaController(
    db: ref.watch(appDatabaseProvider),
    profId: ref.watch(profissionalAtualIdProvider),
  );
});

class AgendaController {
  final AppDatabase db;
  final String profId;
  static const _uuid = Uuid();

  AgendaController({required this.db, required this.profId});

  Future<void> criarAgendamento({
    required String pacienteId,
    required DateTime dataHoraInicio,
    required Duration duracao,
    String? observacoes,
  }) async {
    final dataHoraFim = dataHoraInicio.add(duracao);
    final obs = observacoes?.trim();

    await db
        .into(db.agendamentos)
        .insert(
          AgendamentosCompanion.insert(
            id: _uuid.v4(),
            profissionalId: profId,
            pacienteId: pacienteId,
            dataHoraInicio: dataHoraInicio,
            dataHoraFim: dataHoraFim,
            observacoesAgenda: Value((obs == null || obs.isEmpty) ? null : obs),
          ),
        );
  }

  Future<void> atualizarStatus(String agendamentoId, String novoStatus) async {
    await (db.update(
      db.agendamentos,
    )..where((a) => a.id.equals(agendamentoId))).write(
      AgendamentosCompanion(
        status: Value(novoStatus),
        updatedAt: Value(DateTime.now()),
        syncStatus: const Value('pending'),
      ),
    );
  }
}
