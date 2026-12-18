import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../helpers/fake_assinatura_storage_service.dart';

void main() {
  late SupabaseClient supabase;
  late FakeAssinaturaStorageService service;

  setUp(() {
    supabase = criarSupabaseClientTeste();
    service = FakeAssinaturaStorageService(supabase: supabase);
  });

  tearDown(() async {
    await supabase.dispose();
  });

  test(
    'salvarLocal grava em memória e disco; nova instância lê do disco',
    () async {
      final bytes = Uint8List.fromList([137, 80, 78, 71]);
      const path = 'prof-1/profissional/assinatura_1.png';

      await service.salvarLocal(path, bytes);
      expect(await service.carregarBytes(path), bytes);

      final novaInstancia = FakeAssinaturaStorageService(supabase: supabase);
      novaInstancia.disco.addAll(service.disco);

      expect(await novaInstancia.carregarBytes(path), bytes);
      expect(novaInstancia.downloadsExecutados, 0);
    },
  );

  test(
    'garantirUploadLocal evita re-upload do mesmo arquivo confirmado',
    () async {
      final bytes = Uint8List.fromList([1, 2, 3, 4]);
      const path = 'prof-1/evolucoes/ev_1.png';

      await service.salvarLocal(path, bytes);
      await service.garantirUploadLocal(path);
      await service.garantirUploadLocal(path);

      expect(service.uploadsExecutados, 1);
      expect(service.remoto[path], bytes);
    },
  );

  test(
    'garantirUploadLocal ignora caminho nulo, vazio ou sem arquivo local',
    () async {
      await service.garantirUploadLocal(null);
      await service.garantirUploadLocal('   ');
      await service.garantirUploadLocal('prof-1/evolucoes/inexistente.png');

      expect(service.uploadsExecutados, 0);
    },
  );

  test(
    'removerLocal limpa memória, disco e controle de upload confirmado',
    () async {
      final bytes = Uint8List.fromList([10, 20, 30]);
      const path = 'prof-1/profissional/assinatura_2.png';

      await service.salvarLocal(path, bytes);
      await service.garantirUploadLocal(path);
      expect(service.uploadsExecutados, 1);

      await service.removerLocal(path);
      expect(service.removidosDisco, [path]);
      expect(await service.carregarBytes(path), isNull);

      await service.salvarLocal(path, bytes);
      await service.garantirUploadLocal(path);
      expect(service.uploadsExecutados, 2);
    },
  );
}
