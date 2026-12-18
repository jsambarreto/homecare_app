import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:homecare_app/core/database/app_database.dart';
import 'package:homecare_app/core/database/database_provider.dart';
import 'package:homecare_app/features/prontuario/presentation/providers/prontuario_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../helpers/fake_assinatura_storage_service.dart';
import '../../helpers/test_database.dart';

void main() {
  late AppDatabase db;
  late SupabaseClient supabase;
  late FakeAssinaturaStorageService storage;
  late ProntuarioController controller;
  late String pacienteId;

  setUp(() async {
    db = await criarBancoTeste();
    supabase = criarSupabaseClientTeste();
    storage = FakeAssinaturaStorageService(supabase: supabase);
    controller = ProntuarioController(
      db: db,
      profId: kProfissionalLocalId,
      storage: storage,
    );
    pacienteId = await inserirPacienteTeste(db);
  });

  tearDown(() async {
    await db.close();
    await supabase.dispose();
  });

  test(
    'salvarAnamnese grava queixa e converte campos vazios em null',
    () async {
      await controller.salvarAnamnese(
        pacienteId: pacienteId,
        queixaPrincipal: '  Lombalgia crônica  ',
        diagnosticoClinico: 'Hérnia de disco L4-L5',
        comorbidadesAlergias: '   ',
      );

      final lista = await db.select(db.anamneses).get();
      expect(lista, hasLength(1));
      expect(lista.first.queixaPrincipal, 'Lombalgia crônica');
      expect(lista.first.diagnosticoClinico, 'Hérnia de disco L4-L5');
      expect(lista.first.comorbidadesAlergias, isNull);
    },
  );

  test(
    'adicionarEvolucao e finalizarEvolucao controlam estado finalizado',
    () async {
      await controller.adicionarEvolucao(
        pacienteId: pacienteId,
        descricaoClinica:
            '  Paciente apresentou boa resposta aos exercícios.  ',
        finalizar: false,
      );

      final evolucao = (await db.select(db.evolucoes).get()).first;
      expect(
        evolucao.descricaoClinica,
        'Paciente apresentou boa resposta aos exercícios.',
      );
      expect(evolucao.finalizado, isFalse);

      await controller.finalizarEvolucao(evolucao.id);

      final finalizada = (await db.select(db.evolucoes).get()).first;
      expect(finalizada.finalizado, isTrue);
      expect(finalizada.syncStatus, 'pending');
    },
  );

  test('adicionarEvolucao com assinatura salva PNG local e grava assinaturaPacienteUrl', () async {
    final png = Uint8List.fromList([137, 80, 78, 71]);

    final res = await controller.adicionarEvolucao(
      pacienteId: pacienteId,
      descricaoClinica: 'Sessão de fisioterapia respiratória.',
      assinaturaPacienteBytes: png,
    );

    expect(res.enviadaNuvem, isFalse);
    expect(res.erroUpload, isNull);

    final ev = (await db.select(db.evolucoes).get()).single;
    expect(ev.assinaturaPacienteUrl, isNotNull);
    expect(
      ev.assinaturaPacienteUrl,
      startsWith('$kProfissionalLocalId/evolucoes/${ev.id}_'),
    );
    expect(storage.disco[ev.assinaturaPacienteUrl!], png);
    expect(ev.syncStatus, 'pending');
  });

  test(
    'salvarAssinaturaPaciente atualiza rascunho e mantém syncStatus pending',
    () async {
      await controller.adicionarEvolucao(
        pacienteId: pacienteId,
        descricaoClinica: 'Rascunho sem assinatura.',
      );
      final ev = (await db.select(db.evolucoes).get()).single;
      final png = Uint8List.fromList([5, 6, 7, 8]);

      final res = await controller.salvarAssinaturaPaciente(
        evolucaoId: ev.id,
        pngBytes: png,
      );

      expect(res.enviadaNuvem, isFalse);
      expect(res.erroUpload, isNull);

      final atualizada = (await db.select(db.evolucoes).get()).single;
      expect(atualizada.assinaturaPacienteUrl, isNotNull);
      expect(storage.disco[atualizada.assinaturaPacienteUrl!], png);
      expect(atualizada.syncStatus, 'pending');
    },
  );

  test(
    'salvarAssinaturaPaciente bloqueia alteração em evolução finalizada',
    () async {
      await controller.adicionarEvolucao(
        pacienteId: pacienteId,
        descricaoClinica: 'Evolução já finalizada.',
        finalizar: true,
      );
      final ev = (await db.select(db.evolucoes).get()).single;

      await expectLater(
        controller.salvarAssinaturaPaciente(
          evolucaoId: ev.id,
          pngBytes: Uint8List.fromList([1, 2, 3]),
        ),
        throwsA(predicate<Object>((e) => e.toString().contains('imutáveis'))),
      );
    },
  );

  test(
    'salvarAssinaturaPaciente recusa evolução de outro profissional',
    () async {
      await db
          .into(db.profissionais)
          .insert(
            ProfissionaisCompanion.insert(
              id: 'outro-prof',
              nomeCompleto: 'Outro Profissional',
              email: 'outro@homecare.app',
              especialidade: 'Fonoaudiologia',
            ),
          );
      await db
          .into(db.pacientes)
          .insert(
            PacientesCompanion.insert(
              id: 'pac-outro',
              profissionalId: 'outro-prof',
              nomeCompleto: 'Paciente Outro',
              enderecoCompleto: 'Rua Z, 99',
            ),
          );

      final outroController = ProntuarioController(
        db: db,
        profId: 'outro-prof',
        storage: storage,
      );
      await outroController.adicionarEvolucao(
        pacienteId: 'pac-outro',
        descricaoClinica: 'Registro de outro profissional.',
      );
      final evOutro = (await db.select(db.evolucoes).get()).single;

      await expectLater(
        controller.salvarAssinaturaPaciente(
          evolucaoId: evOutro.id,
          pngBytes: Uint8List.fromList([1, 2, 3]),
        ),
        throwsA(
          predicate<Object>((e) => e.toString().contains('não encontrada')),
        ),
      );
    },
  );

  test('finalizarEvolucao não altera registro de outro profissional', () async {
    await db
        .into(db.profissionais)
        .insert(
          ProfissionaisCompanion.insert(
            id: 'outro-prof',
            nomeCompleto: 'Outro Profissional',
            email: 'outro@homecare.app',
            especialidade: 'Fonoaudiologia',
          ),
        );
    await db
        .into(db.pacientes)
        .insert(
          PacientesCompanion.insert(
            id: 'pac-outro',
            profissionalId: 'outro-prof',
            nomeCompleto: 'Paciente Outro',
            enderecoCompleto: 'Rua Z, 99',
          ),
        );

    final outroController = ProntuarioController(
      db: db,
      profId: 'outro-prof',
      storage: storage,
    );
    await outroController.adicionarEvolucao(
      pacienteId: 'pac-outro',
      descricaoClinica: 'Registro protegido.',
    );
    final evOutro = (await db.select(db.evolucoes).get()).single;

    await controller.finalizarEvolucao(evOutro.id);

    final aposTentativa = (await db.select(db.evolucoes).get()).single;
    expect(aposTentativa.finalizado, isFalse);
  });
}
