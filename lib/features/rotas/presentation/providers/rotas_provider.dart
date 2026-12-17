import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homecare_app/core/database/database_provider.dart';
import 'package:homecare_app/features/agenda/presentation/providers/agenda_provider.dart';
import 'package:homecare_app/features/auth/presentation/providers/auth_provider.dart';

final rotasDeHojeProvider = StreamProvider<List<AgendamentoComPaciente>>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final profId = ref.watch(profissionalAtualIdProvider);
  final now = DateTime.now();
  final inicioDia = DateTime(now.year, now.month, now.day, 0, 0, 0);
  final fimDia = DateTime(now.year, now.month, now.day, 23, 59, 59);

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
              db.agendamentos.dataHoraInicio.isBetweenValues(
                inicioDia,
                fimDia,
              ) &
              db.agendamentos.status.isNotIn(['cancelado', 'falta']),
        )
        ..orderBy([
          OrderingTerm.asc(db.agendamentos.ordemRota),
          OrderingTerm.asc(db.agendamentos.dataHoraInicio),
        ]);

  return query.watch().map((rows) {
    return rows.map((row) {
      return AgendamentoComPaciente(
        agendamento: row.readTable(db.agendamentos),
        paciente: row.readTable(db.pacientes),
      );
    }).toList();
  });
});
