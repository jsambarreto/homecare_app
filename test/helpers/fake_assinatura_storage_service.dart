import 'dart:typed_data';

import 'package:homecare_app/core/storage/assinatura_storage_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Cria um SupabaseClient sem auto-refresh de token nem acesso a rede/plugin.
SupabaseClient criarSupabaseClientTeste() {
  return SupabaseClient(
    'https://exemplo.supabase.co',
    'chave-publica-teste',
    authOptions: const AuthClientOptions(autoRefreshToken: false),
  );
}

/// Simula disco e bucket em memória reutilizando a lógica real de cache
/// e deduplicação de uploads de [AssinaturaStorageService].
class FakeAssinaturaStorageService extends AssinaturaStorageService {
  final Map<String, Uint8List> disco = {};
  final Map<String, Uint8List> remoto = {};
  int uploadsExecutados = 0;
  int downloadsExecutados = 0;
  final List<String> removidosDisco = [];
  final List<String> removidosRemoto = [];
  bool falharUpload = false;

  FakeAssinaturaStorageService({required super.supabase});

  @override
  Future<void> salvarNoDisco(String storagePath, Uint8List bytes) async {
    disco[storagePath] = bytes;
  }

  @override
  Future<Uint8List?> lerDoDisco(String storagePath) async {
    return disco[storagePath];
  }

  @override
  Future<void> removerDoDisco(String storagePath) async {
    removidosDisco.add(storagePath);
    disco.remove(storagePath);
  }

  @override
  Future<void> uploadRemoto(String storagePath, Uint8List bytes) async {
    if (falharUpload) {
      throw const StorageException('Falha simulada no upload');
    }
    uploadsExecutados++;
    remoto[storagePath] = bytes;
  }

  @override
  Future<Uint8List?> baixarRemoto(String storagePath) async {
    downloadsExecutados++;
    final bytes = remoto[storagePath];
    return (bytes == null || bytes.isEmpty) ? null : bytes;
  }

  @override
  Future<void> deletarRemoto(String storagePath) async {
    removidosRemoto.add(storagePath);
    remoto.remove(storagePath);
  }
}
