import 'dart:typed_data';

import 'package:flutter/foundation.dart' show protected;
import 'package:supabase_flutter/supabase_flutter.dart';

import 'assinatura_cache.dart';

class AssinaturaStorageService {
  static const bucket = 'assinaturas';

  final SupabaseClient supabase;
  final Map<String, Uint8List> _memoriaCache = {};
  final Set<String> _uploadsConfirmados = {};

  AssinaturaStorageService({required this.supabase});

  Future<void> salvarLocal(String storagePath, Uint8List bytes) async {
    _memoriaCache[storagePath] = bytes;
    await salvarNoDisco(storagePath, bytes);
  }

  Future<void> enviarRemoto(String storagePath, Uint8List bytes) async {
    await uploadRemoto(storagePath, bytes);
    _uploadsConfirmados.add(storagePath);
  }

  /// Chamado pelo SyncEngine antes do upsert: se o PNG foi salvo offline
  /// neste dispositivo e ainda não foi confirmado na nuvem, faz o envio.
  Future<void> garantirUploadLocal(String? storagePath) async {
    if (storagePath == null || storagePath.trim().isEmpty) return;
    if (_uploadsConfirmados.contains(storagePath)) return;

    final bytes = _memoriaCache[storagePath] ?? await lerDoDisco(storagePath);
    if (bytes == null || bytes.isEmpty) return;
    await enviarRemoto(storagePath, bytes);
  }

  /// Busca primeiro em memória, depois em disco local e por fim no Storage privado.
  Future<Uint8List?> carregarBytes(String? storagePath) async {
    if (storagePath == null || storagePath.trim().isEmpty) return null;

    final emMemoria = _memoriaCache[storagePath];
    if (emMemoria != null) return emMemoria;

    final emDisco = await lerDoDisco(storagePath);
    if (emDisco != null && emDisco.isNotEmpty) {
      _memoriaCache[storagePath] = emDisco;
      return emDisco;
    }

    if (supabase.auth.currentUser == null) return null;

    try {
      final bytes = await baixarRemoto(storagePath);
      if (bytes != null && bytes.isNotEmpty) {
        _memoriaCache[storagePath] = bytes;
        _uploadsConfirmados.add(storagePath);
        await salvarNoDisco(storagePath, bytes);
        return bytes;
      }
    } catch (_) {
      // Sem internet ou objeto indisponível: retorna null sem quebrar a UI/PDF
    }
    return null;
  }

  Future<void> removerLocal(String storagePath) async {
    _memoriaCache.remove(storagePath);
    _uploadsConfirmados.remove(storagePath);
    await removerDoDisco(storagePath);
  }

  Future<void> removerRemotoSilencioso(String? storagePath) async {
    if (storagePath == null || storagePath.trim().isEmpty) return;
    if (supabase.auth.currentUser == null) return;
    try {
      await deletarRemoto(storagePath);
      _uploadsConfirmados.remove(storagePath);
    } catch (_) {
      // Arquivo antigo já removido ou dispositivo offline
    }
  }

  @protected
  Future<void> salvarNoDisco(String storagePath, Uint8List bytes) =>
      salvarAssinaturaLocal(storagePath, bytes);

  @protected
  Future<Uint8List?> lerDoDisco(String storagePath) =>
      lerAssinaturaLocal(storagePath);

  @protected
  Future<void> removerDoDisco(String storagePath) =>
      removerAssinaturaLocal(storagePath);

  @protected
  Future<void> uploadRemoto(String storagePath, Uint8List bytes) async {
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

  @protected
  Future<Uint8List?> baixarRemoto(String storagePath) async {
    final bytes = await supabase.storage.from(bucket).download(storagePath);
    return bytes.isEmpty ? null : bytes;
  }

  @protected
  Future<void> deletarRemoto(String storagePath) async {
    await supabase.storage.from(bucket).remove([storagePath]);
  }
}
