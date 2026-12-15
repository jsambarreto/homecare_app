import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homecare_app/core/sync/sync_engine.dart';

class SyncIconButton extends ConsumerWidget {
  const SyncIconButton({super.key});

  Future<void> _sincronizar(BuildContext context, WidgetRef ref) async {
    if (ref.read(syncEmAndamentoProvider)) return;

    ref.read(syncEmAndamentoProvider.notifier).state = true;
    try {
      await ref.read(syncEngineProvider).sincronizarTudo();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Dados sincronizados com a nuvem.'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Falha na sincronização: $e')));
      }
    } finally {
      ref.read(syncEmAndamentoProvider.notifier).state = false;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sincronizando = ref.watch(syncEmAndamentoProvider);

    if (sincronizando) {
      return const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      );
    }

    return IconButton(
      tooltip: 'Sincronizar com a nuvem',
      icon: const Icon(Icons.sync),
      onPressed: () => _sincronizar(context, ref),
    );
  }
}
