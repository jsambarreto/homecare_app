import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:homecare_app/core/database/app_database.dart';
import 'package:homecare_app/core/widgets/sync_icon_button.dart';
import 'package:homecare_app/features/pacientes/presentation/providers/pacientes_provider.dart';

class PacientesPage extends ConsumerWidget {
  const PacientesPage({super.key});

  void _abrirFormPaciente(
    BuildContext context,
    WidgetRef ref, {
    Paciente? pacienteParaEditar,
  }) {
    final formKey = GlobalKey<FormState>();
    final nomeCtrl = TextEditingController(
      text: pacienteParaEditar?.nomeCompleto ?? '',
    );
    final cpfCtrl = TextEditingController(text: pacienteParaEditar?.cpf ?? '');
    final telCtrl = TextEditingController(
      text: pacienteParaEditar?.telefone ?? '',
    );
    final endCtrl = TextEditingController(
      text: pacienteParaEditar?.enderecoCompleto ?? '',
    );
    final valorCtrl = TextEditingController(
      text: pacienteParaEditar != null
          ? pacienteParaEditar.valorPadraoSessao.toStringAsFixed(2)
          : '',
    );
    String tipoAtendimento =
        pacienteParaEditar?.tipoAtendimento ?? 'particular';
    final convenioCtrl = TextEditingController(
      text: pacienteParaEditar?.convenioNome ?? '',
    );

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.viewInsetsOf(ctx).bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    pacienteParaEditar == null
                        ? 'Novo Paciente'
                        : 'Editar Paciente',
                    style: Theme.of(ctx).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: nomeCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Nome completo *',
                    ),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? 'Informe o nome do paciente'
                        : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: cpfCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'CPF do Paciente (para Recibo/IR)',
                      hintText: '000.000.000-00',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: telCtrl,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(labelText: 'Telefone'),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: endCtrl,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'Endereço completo *',
                      hintText: 'Rua, número, bairro, cidade',
                    ),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? 'Informe o endereço'
                        : null,
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: tipoAtendimento,
                    decoration: const InputDecoration(
                      labelText: 'Tipo de atendimento',
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'particular',
                        child: Text('Particular'),
                      ),
                      DropdownMenuItem(
                        value: 'convenio',
                        child: Text('Convênio'),
                      ),
                    ],
                    onChanged: (v) {
                      if (v != null) setState(() => tipoAtendimento = v);
                    },
                  ),
                  if (tipoAtendimento == 'convenio') ...[
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: convenioCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Nome do Convênio',
                      ),
                    ),
                  ],
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: valorCtrl,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Valor padrão da sessão (R\$)',
                      hintText: 'Ex: 150.00',
                    ),
                  ),
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    icon: const Icon(Icons.save),
                    label: Text(
                      pacienteParaEditar == null
                          ? 'Salvar Paciente'
                          : 'Atualizar Paciente',
                    ),
                    onPressed: () async {
                      if (!formKey.currentState!.validate()) return;

                      final valor =
                          double.tryParse(
                            valorCtrl.text.replaceAll(',', '.'),
                          ) ??
                          0.0;

                      final controller = ref.read(pacientesControllerProvider);
                      if (pacienteParaEditar == null) {
                        await controller.criarPaciente(
                          nomeCompleto: nomeCtrl.text,
                          cpf: cpfCtrl.text,
                          telefone: telCtrl.text,
                          enderecoCompleto: endCtrl.text,
                          tipoAtendimento: tipoAtendimento,
                          convenioNome: convenioCtrl.text,
                          valorPadraoSessao: valor,
                        );
                      } else {
                        await controller.atualizarPaciente(
                          id: pacienteParaEditar.id,
                          nomeCompleto: nomeCtrl.text,
                          cpf: cpfCtrl.text,
                          telefone: telCtrl.text,
                          enderecoCompleto: endCtrl.text,
                          tipoAtendimento: tipoAtendimento,
                          convenioNome: convenioCtrl.text,
                          valorPadraoSessao: valor,
                        );
                      }

                      if (ctx.mounted) Navigator.of(ctx).pop();
                    },
                  ),
                ],
              ),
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
        error: (err, _) => Center(child: Text('Erro ao carregar: $err')),
        data: (pacientes) {
          if (pacientes.isEmpty) {
            return const Center(
              child: Text('Nenhum paciente cadastrado ainda.'),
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
                    child: Text(
                      p.nomeCompleto.isNotEmpty
                          ? p.nomeCompleto[0].toUpperCase()
                          : '?',
                    ),
                  ),
                  title: Text(
                    p.nomeCompleto,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        p.enderecoCompleto,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (p.cpf != null && p.cpf!.isNotEmpty)
                        Text(
                          'CPF: ${p.cpf}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                    ],
                  ),
                  trailing: IconButton(
                    tooltip: 'Editar paciente',
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: () =>
                        _abrirFormPaciente(context, ref, pacienteParaEditar: p),
                  ),
                  onTap: () => context.go('/pacientes/${p.id}'),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _abrirFormPaciente(context, ref),
        icon: const Icon(Icons.person_add),
        label: const Text('Paciente'),
      ),
    );
  }
}
