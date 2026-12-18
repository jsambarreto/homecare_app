import 'dart:typed_data';

import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:homecare_app/core/database/app_database.dart';
import 'package:homecare_app/core/database/database_provider.dart';
import 'package:homecare_app/features/perfil/presentation/providers/perfil_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../helpers/fake_assinatura_storage_service.dart';
import '../../helpers/test_database.dart';

void main() {
  test('registroFormatado combina conselhoTipo e conselhoNumero', () {
    const prof = DadosProfissional(
      id: '1',
      nomeCompleto: 'Dra. Carla',
      email: 'carla@teste.com',
      especialidade: 'Fisioterapia',
      conselhoTipo: ' CREFITO-7 ',
      conselhoNumero: ' 123456-F ',
    );

    expect(prof.registroFormatado, 'CREFITO-7 123456-F');
  });

  test('registroFormatado retorna null quando ambos são vazios ou nulos', () {
    const prof = DadosProfissional(
      id: '1',
      nomeCompleto: 'Dra. Carla',
      email: 'carla@teste.com',
      especialidade: 'Fisioterapia',
      conselhoTipo: '   ',
      conselhoNumero: null,
    );

    expect(prof.registroFormatado, isNull);
  });

  group('PerfilController (modo offline / sem sessão)', () {
    late AppDatabase db;
    late SupabaseClient supabase;
    late FakeAssinaturaStorageService storage;
    late PerfilController controller;

    setUp(() async {
      db = await criarBancoTeste();
      supabase = criarSupabaseClientTeste();
      storage = FakeAssinaturaStorageService(supabase: supabase);
      controller = PerfilController(
        db: db,
        supabase: supabase,
        profId: kProfissionalLocalId,
        storage: storage,
      );
    });

    tearDown(() async {
      await db.close();
      await supabase.dispose();
    });

    test(
      'salvarPerfil preserva email e assinaturaUrl e limpa campos vazios',
      () async {
        const pathAssinatura = 'prof-local-001/profissional/assinatura_1.png';
        await (db.update(
          db.profissionais,
        )..where((t) => t.id.equals(kProfissionalLocalId))).write(
          const ProfissionaisCompanion(
            assinaturaUrl: Value(pathAssinatura),
            syncStatus: Value('synced'),
          ),
        );

        final res = await controller.salvarPerfil(
          nomeCompleto: '  Dra. Carla Mendes  ',
          especialidade: '  Fisioterapia Domiciliar  ',
          conselhoTipo: ' CREFITO-7 ',
          conselhoNumero: '   ',
          cpf: ' 111.222.333-44 ',
          enderecoCompleto: '   ',
        );

        expect(res.sincronizado, isFalse);
        expect(res.erroSync, isNull);

        final salvo = await (db.select(
          db.profissionais,
        )..where((t) => t.id.equals(kProfissionalLocalId))).getSingle();

        expect(salvo.nomeCompleto, 'Dra. Carla Mendes');
        expect(salvo.especialidade, 'Fisioterapia Domiciliar');
        expect(salvo.email, 'teste@homecare.app');
        expect(salvo.conselhoTipo, 'CREFITO-7');
        expect(salvo.conselhoNumero, isNull);
        expect(salvo.cpf, '111.222.333-44');
        expect(salvo.enderecoCompleto, isNull);
        expect(salvo.assinaturaUrl, pathAssinatura);
        expect(salvo.syncStatus, 'pending');
      },
    );

    test(
      'salvarPerfil cria fallback de email quando não há registro nem sessão',
      () async {
        final novoController = PerfilController(
          db: db,
          supabase: supabase,
          profId: 'prof-novo',
          storage: storage,
        );

        await novoController.salvarPerfil(
          nomeCompleto: 'Dr. João',
          especialidade: 'Enfermagem',
        );

        final salvo = await (db.select(
          db.profissionais,
        )..where((t) => t.id.equals('prof-novo'))).getSingle();

        expect(salvo.email, 'prof-novo@local.homecare');
        expect(salvo.syncStatus, 'pending');
      },
    );

    test(
      'salvarAssinaturaProfissional grava bytes e marca registro como pending',
      () async {
        final bytes = Uint8List.fromList([137, 80, 78, 71, 13, 10]);

        final res = await controller.salvarAssinaturaProfissional(bytes);
        expect(res.sincronizado, isFalse);
        expect(res.erroSync, isNull);

        final salvo = await (db.select(
          db.profissionais,
        )..where((t) => t.id.equals(kProfissionalLocalId))).getSingle();

        expect(salvo.assinaturaUrl, isNotNull);
        expect(
          salvo.assinaturaUrl,
          startsWith('$kProfissionalLocalId/profissional/assinatura_'),
        );
        expect(storage.disco[salvo.assinaturaUrl!], bytes);
        expect(salvo.syncStatus, 'pending');
      },
    );

    test(
      'salvarAssinaturaProfissional lança exceção se perfil não existir',
      () async {
        final controllerInexistente = PerfilController(
          db: db,
          supabase: supabase,
          profId: 'prof-inexistente',
          storage: storage,
        );

        await expectLater(
          controllerInexistente.salvarAssinaturaProfissional(
            Uint8List.fromList([1, 2, 3]),
          ),
          throwsA(
            predicate<Object>(
              (e) => e.toString().contains('Salve os dados básicos do perfil'),
            ),
          ),
        );
      },
    );

    test(
      'removerAssinaturaProfissional limpa caminho local e marca pending',
      () async {
        await controller.salvarAssinaturaProfissional(
          Uint8List.fromList([9, 8, 7]),
        );
        final antes = await (db.select(
          db.profissionais,
        )..where((t) => t.id.equals(kProfissionalLocalId))).getSingle();
        final pathAntigo = antes.assinaturaUrl!;

        final res = await controller.removerAssinaturaProfissional();
        expect(res.sincronizado, isFalse);
        expect(res.erroSync, isNull);

        final depois = await (db.select(
          db.profissionais,
        )..where((t) => t.id.equals(kProfissionalLocalId))).getSingle();

        expect(depois.assinaturaUrl, isNull);
        expect(depois.syncStatus, 'pending');
        expect(storage.removidosDisco, [pathAntigo]);
        expect(storage.disco.containsKey(pathAntigo), isFalse);
      },
    );
  });
}
