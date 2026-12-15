import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/pacientes_provider.dart';

import 'package:go_router/go_router.dart';
import 'package:homecare_app/core/widgets/sync_icon_button.dart';

class PacientesPage extends ConsumerWidget {
  const PacientesPage({super.key});

  void _abrirFormularioCadastro(BuildContext context, WidgetRef ref) {
    final formKey = GlobalKey<FormState>();
    final nomeCtrl = TextEditingController();
    final telefoneCtrl = TextEditingController();
    final enderecoCtrl = TextEditingController();
    final valorCtrl = TextEditingController(text: '150.00');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 20,
          bottom: MediaQuery.viewInsetsOf(ctx).bottom + 20,
        ),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Novo Paciente',
                  style: Theme.of(ctx).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: nomeCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Nome completo *',
                  ),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Informe o nome' : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: telefoneCtrl,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Telefone / WhatsApp',
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: enderecoCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Endereço completo *',
                  ),
                  maxLines: 2,
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Informe o endereço'
                      : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: valorCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Valor padrão da sessão (R\$)',
                  ),
                ),
                const SizedBox(height: 20),
                FilledButton.icon(
                  icon: const Icon(Icons.save),
                  label: const Text('Salvar Paciente'),
                  onPressed: () async {
                    if (!formKey.currentState!.validate()) return;

                    final valor =
                        double.tryParse(valorCtrl.text.replaceAll(',', '.')) ??
                        0.0;

                    await ref
                        .read(pacientesControllerProvider)
                        .adicionarPaciente(
                          nomeCompleto: nomeCtrl.text,
                          enderecoCompleto: enderecoCtrl.text,
                          telefone: telefoneCtrl.text,
                          valorPadraoSessao: valor,
                        );

                    if (ctx.mounted) Navigator.of(ctx).pop();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pacientesAsync = ref.watch(pacientesAtivosProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pacientes'),
        actions: [
          const SyncIconButton(),
          IconButton(
            tooltip: 'Perfil do Profissional',
            icon: const Icon(Icons.account_circle_outlined),
            onPressed: () => context.push('/perfil'),
          ),
        ],
      ),

      body: pacientesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) =>
            Center(child: Text('Erro ao carregar pacientes: $err')),
        data: (pacientes) {
          if (pacientes.isEmpty) {
            return const Center(
              child: Text(
                'Nenhum paciente cadastrado.\nToque no botão + para começar.',
                textAlign: TextAlign.center,
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: pacientes.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final p = pacientes[index];
              return Card(
                child: ListTile(
                  leading: CircleAvatar(
                    child: Text(p.nomeCompleto.substring(0, 1).toUpperCase()),
                  ),
                  title: Text(
                    p.nomeCompleto,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    '${p.enderecoCompleto}${p.telefone != null ? '\nTel: ${p.telefone}' : ''}',
                  ),
                  isThreeLine: p.telefone != null,
                  trailing: Text(
                    'R\$ ${p.valorPadraoSessao.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  onTap: () => context.go('/pacientes/${p.id}'),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _abrirFormularioCadastro(context, ref),
        icon: const Icon(Icons.person_add),
        label: const Text('Paciente'),
      ),
    );
  }
}
