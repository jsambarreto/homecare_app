import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';

/// Verifica se existe alguma interface de rede ativa (Wi-Fi, dados móveis etc.).
/// Não garante acesso real à internet (ex.: Wi-Fi sem sinal), por isso
/// mantenha o tratamento com [isErroDeRede] nas chamadas ao Supabase.
Future<bool> temConexaoRede() async {
  final result = await Connectivity().checkConnectivity();
  return !result.contains(ConnectivityResult.none);
}

/// Identifica falhas típicas de falta de internet / DNS sem depender de `dart:io`.
bool isErroDeRede(Object error) {
  if (error is TimeoutException) return true;
  final msg = error.toString().toLowerCase();
  if (msg.contains('postgrestexception') || msg.contains('storageexception')) {
    return false;
  }
  return msg.contains('socketexception') ||
      msg.contains('failed host lookup') ||
      msg.contains('network is unreachable') ||
      msg.contains('connection failed') ||
      msg.contains('connection refused') ||
      msg.contains('connection closed') ||
      msg.contains('clientexception') ||
      msg.contains('errno = 7') ||
      msg.contains('errno = 101') ||
      msg.contains('xmlhttprequest');
}
