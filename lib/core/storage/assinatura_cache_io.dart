import 'dart:io';
import 'dart:typed_data';

import 'package:path_provider/path_provider.dart';

Future<File?> _resolverArquivo(String storagePath) async {
  final normalizado = storagePath.replaceAll('\\', '/').trim();
  if (normalizado.isEmpty ||
      normalizado.startsWith('/') ||
      normalizado.contains('..')) {
    return null;
  }
  final dir = await getApplicationDocumentsDirectory();
  return File('${dir.path}/assinaturas/$normalizado');
}

Future<void> salvarAssinaturaLocal(String storagePath, Uint8List bytes) async {
  final file = await _resolverArquivo(storagePath);
  if (file == null) return;
  await file.parent.create(recursive: true);
  await file.writeAsBytes(bytes, flush: true);
}

Future<Uint8List?> lerAssinaturaLocal(String storagePath) async {
  final file = await _resolverArquivo(storagePath);
  if (file == null || !await file.exists()) return null;
  return file.readAsBytes();
}

Future<void> removerAssinaturaLocal(String storagePath) async {
  final file = await _resolverArquivo(storagePath);
  if (file != null && await file.exists()) {
    await file.delete();
  }
}
