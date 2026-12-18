import 'dart:typed_data';

import 'package:supabase_flutter/supabase_flutter.dart';

import 'assinatura_cache.dart';

class AssinaturaStorageService {
  static const bucket = 'assinaturas';

  final SupabaseClient supabase;
  final Map<String, Uint8List> _memoriaCache = {};

  AssinaturaStorageService({required this.supabase});

  Future<void> salvarLocal(String storagePath, Uint8List bytes) async {
    _memoriaCache[storagePath] = bytes;
    await salvarAssinaturaLocal(storagePath, bytes);
  }

  Future<void> enviarRemoto(String storagePath, Uint8List bytes) async {
    await supabase.storage
        .from(bucket)
        .uploadBinary(
          storagePath,
          bytes,
          fileOptions: const FileOptions(
            contentType: 'image/png',
            upsert: true,
          ),
        );
  }

  /// Chamado pelo SyncEngine antes do upsert: se o PNG foi salvo offline
  /// neste dispositivo, envia para o Storage antes de sincronizar a linha no banco.
  Future<void> garantirUploadLocal(String? storagePath) async {
    if (storagePath == null || storagePath.trim().isEmpty) return;
    final bytes =
        _memoriaCache[storagePath] ?? await lerAssinaturaLocal(storagePath);
    if (bytes == null || bytes.isEmpty) return;
    await enviarRemoto(storagePath, bytes);
  }

  /// Busca primeiro em memória, depois em disco local e por fim no Storage privado.
  Future<Uint8List?> carregarBytes(String? storagePath) async {
    if (storagePath == null || storagePath.trim().isEmpty) return null;

    final emMemoria = _memoriaCache[storagePath];
    if (emMemoria != null) return emMemoria;

    final emDisco = await lerAssinaturaLocal(storagePath);
    if (emDisco != null && emDisco.isNotEmpty) {
      _memoriaCache[storagePath] = emDisco;
      return emDisco;
    }

    if (supabase.auth.currentUser == null) return null;

    try {
      final bytes = await supabase.storage.from(bucket).download(storagePath);
      if (bytes.isNotEmpty) {
        _memoriaCache[storagePath] = bytes;
        await salvarAssinaturaLocal(storagePath, bytes);
        return bytes;
      }
    } catch (_) {
      // Sem internet ou objeto indisponível: retorna null sem quebrar a UI/PDF
    }
    return null;
  }

  Future<void> removerLocal(String storagePath) async {
    _memoriaCache.remove(storagePath);
    await removerAssinaturaLocal(storagePath);
  }

  Future<void> removerRemotoSilencioso(String? storagePath) async {
    if (storagePath == null || storagePath.trim().isEmpty) return;
    if (supabase.auth.currentUser == null) return;
    try {
      await supabase.storage.from(bucket).remove([storagePath]);
    } catch (_) {
      // Arquivo antigo já removido ou dispositivo offline
    }
  }
}
