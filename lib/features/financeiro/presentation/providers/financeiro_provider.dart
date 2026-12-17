import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:homecare_app/core/database/app_database.dart';
import 'package:homecare_app/core/database/database_provider.dart';
import 'package:homecare_app/features/auth/presentation/providers/auth_provider.dart';

class PagamentoComPaciente {
  final Pagamento pagamento;
  final Paciente paciente;

  PagamentoComPaciente({required this.pagamento, required this.paciente});
}

// Filtro de exibição: 'todos' | 'pendente' | 'pago'
final filtroStatusFinanceiroProvider = StateProvider<String>((ref) => 'todos');

// Stream reativo de todos os pagamentos com os dados do paciente
final pagamentosProvider = StreamProvider<List<PagamentoComPaciente>>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final profId = ref.watch(profissionalAtualIdProvider);

  final query =
      db.select(db.pagamentos).join([
          innerJoin(
            db.pacientes,
            db.pacientes.id.equalsExp(db.pagamentos.pacienteId),
          ),
        ])
        ..where(
          db.pagamentos.profissionalId.equals(profId) &
              db.pagamentos.deletedAt.isNull(),
        )
        ..orderBy([OrderingTerm.desc(db.pagamentos.dataVencimento)]);

  return query.watch().map((rows) {
    return rows.map((row) {
      return PagamentoComPaciente(
        pagamento: row.readTable(db.pagamentos),
        paciente: row.readTable(db.pacientes),
      );
    }).toList();
  });
});

final financeiroControllerProvider = Provider<FinanceiroController>((ref) {
  return FinanceiroController(
    db: ref.watch(appDatabaseProvider),
    profId: ref.watch(profissionalAtualIdProvider),
  );
});

class FinanceiroController {
  final AppDatabase db;
  final String profId;
  static const _uuid = Uuid();

  FinanceiroController({required this.db, required this.profId});

  Future<void> criarPagamento({
    required String pacienteId,
    required double valor,
    required DateTime dataVencimento,
    required bool jaPago,
    String? formaPagamento,
  }) async {
    await db
        .into(db.pagamentos)
        .insert(
          PagamentosCompanion.insert(
            id: _uuid.v4(),
            profissionalId: profId,
            pacienteId: pacienteId,
            valor: valor,
            dataVencimento: dataVencimento,
            dataPagamento: Value(jaPago ? DateTime.now() : null),
            formaPagamento: Value(jaPago ? formaPagamento : null),
            status: Value(jaPago ? 'pago' : 'pendente'),
            syncStatus: const Value('pending'),
          ),
        );
  }

  Future<void> marcarComoPago(String pagamentoId, String formaPagamento) async {
    await (db.update(
      db.pagamentos,
    )..where((p) => p.id.equals(pagamentoId))).write(
      PagamentosCompanion(
        status: const Value('pago'),
        formaPagamento: Value(formaPagamento),
        dataPagamento: Value(DateTime.now()),
        updatedAt: Value(DateTime.now()),
        syncStatus: const Value('pending'),
      ),
    );
  }

  Future<void> marcarReciboGerado(String pagamentoId) async {
    await (db.update(
      db.pagamentos,
    )..where((p) => p.id.equals(pagamentoId))).write(
      PagamentosCompanion(
        reciboGerado: const Value(true),
        updatedAt: Value(DateTime.now()),
        syncStatus: const Value('pending'),
      ),
    );
  }
}
