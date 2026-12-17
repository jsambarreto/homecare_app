import 'package:flutter_test/flutter_test.dart';
import 'package:homecare_app/core/database/app_database.dart';
import 'package:homecare_app/features/financeiro/presentation/providers/financeiro_provider.dart';
import 'package:homecare_app/core/database/database_provider.dart';

import '../../helpers/test_database.dart';

void main() {
  late AppDatabase db;
  late FinanceiroController controller;
  late String pacienteId;

  setUp(() async {
    db = await criarBancoTeste();
    controller = FinanceiroController(db: db, profId: kProfissionalLocalId);
    pacienteId = await inserirPacienteTeste(db);
  });

  tearDown(() async {
    await db.close();
  });

  test(
    'criarPagamento pendente não preenche dataPagamento nem formaPagamento',
    () async {
      final vencimento = DateTime(2026, 12, 25);

      await controller.criarPagamento(
        pacienteId: pacienteId,
        valor: 200.0,
        dataVencimento: vencimento,
        jaPago: false,
        formaPagamento: 'pix',
      );

      final pag = (await db.select(db.pagamentos).get()).first;
      expect(pag.valor, 200.0);
      expect(pag.status, 'pendente');
      expect(pag.dataPagamento, isNull);
      expect(pag.formaPagamento, isNull);
      expect(pag.reciboGerado, isFalse);
    },
  );

  test('criarPagamento já pago registra status pago, data e forma', () async {
    await controller.criarPagamento(
      pacienteId: pacienteId,
      valor: 150.0,
      dataVencimento: DateTime(2026, 12, 20),
      jaPago: true,
      formaPagamento: 'pix',
    );

    final pag = (await db.select(db.pagamentos).get()).first;
    expect(pag.status, 'pago');
    expect(pag.formaPagamento, 'pix');
    expect(pag.dataPagamento, isNotNull);
  });

  test('marcarComoPago e marcarReciboGerado atualizam corretamente', () async {
    await controller.criarPagamento(
      pacienteId: pacienteId,
      valor: 180.0,
      dataVencimento: DateTime(2026, 12, 22),
      jaPago: false,
    );
    final pag = (await db.select(db.pagamentos).get()).first;

    await controller.marcarComoPago(pag.id, 'cartao');
    await controller.marcarReciboGerado(pag.id);

    final atualizado = (await db.select(db.pagamentos).get()).first;
    expect(atualizado.status, 'pago');
    expect(atualizado.formaPagamento, 'cartao');
    expect(atualizado.dataPagamento, isNotNull);
    expect(atualizado.reciboGerado, isTrue);
    expect(atualizado.syncStatus, 'pending');
  });
}
