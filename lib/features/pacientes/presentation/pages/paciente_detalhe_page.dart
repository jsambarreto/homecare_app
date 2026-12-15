import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/database/app_database.dart';
import '../../../prontuario/presentation/providers/prontuario_provider.dart';
import '../../../relatorios/data/prontuario_pdf_service.dart';

class PacienteDetalhePage extends ConsumerWidget {
  final String pacienteId;

  const PacienteDetalhePage({super.key, required this.pacienteId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pacienteAsync = ref.watch(pacientePorIdProvider(pacienteId));
    final anamnesesAsync = ref.watch(anamnesesDoPacienteProvider(pacienteId));
    final evolucoesAsync = ref.watch(evolucoesDoPacienteProvider(pacienteId));

    return pacienteAsync.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (err, _) => Scaffold(
        appBar: AppBar(title: const Text('Erro')),
        body: Center(child: Text('Erro ao carregar paciente: $err')),
      ),
      data: (paciente) {
        if (paciente == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Paciente')),
            body: const Center(child: Text('Paciente não encontrado.')),
          );
        }

        return DefaultTabController(
          length: 2,
          child: Scaffold(
            appBar: AppBar(
              title: Text(paciente.nomeCompleto),
              actions: [
                IconButton(
                  tooltip: 'Gerar Prontuário em PDF',
                  icon: const Icon(Icons.picture_as_pdf),
                  onPressed: () {
                    ProntuarioPdfService.visualizarProntuario(
                      paciente: paciente,
                      anamneses: anamnesesAsync.valueOrNull ?? [],
                      evolucoes: evolucoesAsync.valueOrNull ?? [],
                    );
                  },
                ),
              ],
              bottom: const TabBar(
                tabs: [
                  Tab(icon: Icon(Icons.assignment_outlined), text: 'Anamnese'),
                  Tab(icon: Icon(Icons.history_edu), text: 'Evoluções'),
                ],
              ),
            ),
            body: TabBarView(
              children: [
                _AbaAnamnese(
                  pacienteId: pacienteId,
                  anamnesesAsync: anamnesesAsync,
                ),
                _AbaEvolucoes(
                  pacienteId: pacienteId,
                  evolucoesAsync: evolucoesAsync,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _AbaAnamnese extends ConsumerWidget {
  final String pacienteId;
  final AsyncValue<List<Anamnese>> anamnesesAsync;

  const _AbaAnamnese({required this.pacienteId, required this.anamnesesAsync});

  void _abrirFormAnamnese(BuildContext context, WidgetRef ref) {
    final formKey = GlobalKey<FormState>();
    final queixaCtrl = TextEditingController();
    final diagCtrl = TextEditingController();
    final alergiasCtrl = TextEditingController();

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
                  'Nova Anamnese',
                  style: Theme.of(ctx).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: queixaCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Queixa principal *',
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Campo obrigatório'
                      : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: diagCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Diagnóstico clínico / CID',
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: alergiasCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Comorbidades e alergias',
                  ),
                ),
                const SizedBox(height: 20),
                FilledButton.icon(
                  icon: const Icon(Icons.save),
                  label: const Text('Salvar Anamnese'),
                  onPressed: () async {
                    if (!formKey.currentState!.validate()) return;
                    await ref
                        .read(prontuarioControllerProvider)
                        .salvarAnamnese(
                          pacienteId: pacienteId,
                          queixaPrincipal: queixaCtrl.text,
                          diagnosticoClinico: diagCtrl.text,
                          comorbidadesAlergias: alergiasCtrl.text,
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
    final df = DateFormat('dd/MM/yyyy HH:mm');

    return Scaffold(
      body: anamnesesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Erro: $err')),
        data: (lista) {
          if (lista.isEmpty) {
            return const Center(
              child: Text('Nenhuma anamnese cadastrada para este paciente.'),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: lista.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final a = lista[index];
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Avaliação em ${df.format(a.dataAvaliacao)}',
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Queixa Principal:',
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      Text(a.queixaPrincipal),
                      if (a.diagnosticoClinico != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          'Diagnóstico:',
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        Text(a.diagnosticoClinico!),
                      ],
                      if (a.comorbidadesAlergias != null) ...[
                        const SizedBox(height: 10),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.red.shade50,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.red.shade200),
                          ),
                          child: Text(
                            'Alerta (Comorbidades/Alergias): ${a.comorbidadesAlergias}',
                            style: TextStyle(
                              color: Colors.red.shade900,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _abrirFormAnamnese(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Anamnese'),
      ),
    );
  }
}

class _AbaEvolucoes extends ConsumerWidget {
  final String pacienteId;
  final AsyncValue<List<Evolucoe>> evolucoesAsync;

  const _AbaEvolucoes({required this.pacienteId, required this.evolucoesAsync});

  void _abrirFormEvolucao(BuildContext context, WidgetRef ref) {
    final formKey = GlobalKey<FormState>();
    final descCtrl = TextEditingController();
    bool finalizarAgora = false;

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
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Nova Evolução Clínica',
                    style: Theme.of(ctx).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: descCtrl,
                    maxLines: 5,
                    decoration: const InputDecoration(
                      labelText: 'Relato do atendimento e condutas *',
                    ),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? 'Descreva a evolução'
                        : null,
                  ),
                  const SizedBox(height: 8),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    value: finalizarAgora,
                    onChanged: (v) =>
                        setState(() => finalizarAgora = v ?? false),
                    title: const Text('Finalizar registro agora'),
                    subtitle: const Text(
                      'Registros finalizados tornam-se imutáveis no prontuário.',
                    ),
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    icon: const Icon(Icons.save),
                    label: const Text('Salvar Evolução'),
                    onPressed: () async {
                      if (!formKey.currentState!.validate()) return;
                      await ref
                          .read(prontuarioControllerProvider)
                          .adicionarEvolucao(
                            pacienteId: pacienteId,
                            descricaoClinica: descCtrl.text,
                            finalizar: finalizarAgora,
                          );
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
    final df = DateFormat('dd/MM/yyyy HH:mm');

    return Scaffold(
      body: evolucoesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Erro: $err')),
        data: (lista) {
          if (lista.isEmpty) {
            return const Center(
              child: Text('Nenhuma evolução clínica registrada.'),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: lista.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final ev = lista[index];
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            df.format(ev.dataAtendimento),
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                          ev.finalizado
                              ? const Chip(
                                  avatar: Icon(Icons.lock, size: 16),
                                  label: Text('Finalizada'),
                                  visualDensity: VisualDensity.compact,
                                )
                              : TextButton.icon(
                                  onPressed: () => ref
                                      .read(prontuarioControllerProvider)
                                      .finalizarEvolucao(ev.id),
                                  icon: const Icon(
                                    Icons.check_circle_outline,
                                    size: 18,
                                  ),
                                  label: const Text('Finalizar'),
                                ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(ev.descricaoClinica),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _abrirFormEvolucao(context, ref),
        icon: const Icon(Icons.note_add),
        label: const Text('Evolução'),
      ),
    );
  }
}
