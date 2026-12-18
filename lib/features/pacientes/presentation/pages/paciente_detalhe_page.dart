import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:homecare_app/core/database/app_database.dart';
import 'package:homecare_app/core/widgets/assinatura_pad.dart';
import 'package:homecare_app/features/auth/presentation/providers/auth_provider.dart';
import 'package:homecare_app/features/perfil/presentation/providers/perfil_provider.dart';
import 'package:homecare_app/features/prontuario/presentation/providers/prontuario_provider.dart';
import 'package:homecare_app/features/relatorios/data/prontuario_pdf_service.dart';

class PacienteDetalhePage extends ConsumerWidget {
  final String pacienteId;

  const PacienteDetalhePage({super.key, required this.pacienteId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pacienteAsync = ref.watch(pacientePorIdProvider(pacienteId));
    final anamnesesAsync = ref.watch(anamnesesDoPacienteProvider(pacienteId));
    final evolucoesAsync = ref.watch(evolucoesDoPacienteProvider(pacienteId));
    ref.watch(perfilProfissionalProvider);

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
                _GerarProntuarioPdfButton(
                  paciente: paciente,
                  anamneses: anamnesesAsync.valueOrNull ?? [],
                  evolucoes: evolucoesAsync.valueOrNull ?? [],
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

class _GerarProntuarioPdfButton extends ConsumerStatefulWidget {
  final Paciente paciente;
  final List<Anamnese> anamneses;
  final List<Evolucoe> evolucoes;

  const _GerarProntuarioPdfButton({
    required this.paciente,
    required this.anamneses,
    required this.evolucoes,
  });

  @override
  ConsumerState<_GerarProntuarioPdfButton> createState() =>
      _GerarProntuarioPdfButtonState();
}

class _GerarProntuarioPdfButtonState
    extends ConsumerState<_GerarProntuarioPdfButton> {
  bool _gerando = false;

  Future<void> _gerarPdf() async {
    if (_gerando) return;
    setState(() => _gerando = true);

    try {
      final profissional = await ref.read(perfilProfissionalProvider.future);
      final storage = ref.read(assinaturaStorageServiceProvider);

      final profPath = profissional?.assinaturaUrl?.trim();
      final caminhosUnicos = <String>{
        if (profPath != null && profPath.isNotEmpty) profPath,
        for (final ev in widget.evolucoes)
          if (ev.assinaturaPacienteUrl != null &&
              ev.assinaturaPacienteUrl!.trim().isNotEmpty)
            ev.assinaturaPacienteUrl!.trim(),
      };

      final entradas = await Future.wait(
        caminhosUnicos.map(
          (path) async => MapEntry(path, await storage.carregarBytes(path)),
        ),
      );

      final bytesPorCaminho = <String, Uint8List>{
        for (final e in entradas)
          if (e.value != null && e.value!.isNotEmpty) e.key: e.value!,
      };

      final assinaturasPacientes = <String, Uint8List>{};
      for (final ev in widget.evolucoes) {
        final path = ev.assinaturaPacienteUrl?.trim();
        if (path != null && bytesPorCaminho.containsKey(path)) {
          assinaturasPacientes[ev.id] = bytesPorCaminho[path]!;
        }
      }

      await ProntuarioPdfService.visualizarProntuario(
        paciente: widget.paciente,
        anamneses: widget.anamneses,
        evolucoes: widget.evolucoes,
        profissional: profissional,
        assinaturaProfissionalBytes: profPath != null
            ? bytesPorCaminho[profPath]
            : null,
        assinaturasPacientesPorEvolucao: assinaturasPacientes,
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro ao gerar prontuário PDF: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _gerando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: _gerando ? 'Gerando PDF...' : 'Gerar Prontuário em PDF',
      icon: _gerando
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.picture_as_pdf),
      onPressed: _gerando ? null : _gerarPdf,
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
                    try {
                      await ref
                          .read(prontuarioControllerProvider)
                          .salvarAnamnese(
                            pacienteId: pacienteId,
                            queixaPrincipal: queixaCtrl.text,
                            diagnosticoClinico: diagCtrl.text,
                            comorbidadesAlergias: alergiasCtrl.text,
                          );
                      if (ctx.mounted) Navigator.of(ctx).pop();
                    } catch (e) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Erro ao salvar anamnese: $e'),
                          ),
                        );
                      }
                    }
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

  void _mostrarAvisoUpload(
    BuildContext context,
    ResultadoUploadAssinatura res, {
    required bool mostrarSucesso,
  }) {
    final messenger = ScaffoldMessenger.of(context);

    if (res.erroUpload != null) {
      final detalhe = res.erroUpload!;
      messenger.showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 6),
          content: const Text(
            'Salvo localmente; não foi possível enviar a assinatura agora.',
          ),
          action: SnackBarAction(
            label: 'Detalhes',
            onPressed: () {
              if (!context.mounted) return;
              showDialog<void>(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Detalhes do envio'),
                  content: SingleChildScrollView(
                    child: SelectableText(detalhe),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(ctx).pop(),
                      child: const Text('Fechar'),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      );
      return;
    }

    if (res.semInternet) {
      messenger.showSnackBar(
        const SnackBar(
          content: Text(
            'Salvo offline. A assinatura será enviada ao sincronizar.',
          ),
        ),
      );
      return;
    }

    if (mostrarSucesso) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            res.enviadaNuvem
                ? 'Assinatura salva e enviada para a nuvem.'
                : 'Assinatura salva localmente.',
          ),
        ),
      );
    }
  }

  void _abrirFormEvolucao(BuildContext context, WidgetRef ref) {
    final formKey = GlobalKey<FormState>();
    final descCtrl = TextEditingController();
    bool finalizarAgora = false;
    bool salvando = false;
    Uint8List? assinaturaBytes;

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
                  const SizedBox(height: 12),
                  if (assinaturaBytes != null) ...[
                    Container(
                      height: 84,
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: Theme.of(ctx).colorScheme.outlineVariant,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Image.memory(
                        assinaturaBytes!,
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: 6),
                  ],
                  Wrap(
                    spacing: 8,
                    children: [
                      OutlinedButton.icon(
                        icon: const Icon(Icons.draw_outlined, size: 18),
                        label: Text(
                          assinaturaBytes == null
                              ? 'Coletar assinatura do paciente'
                              : 'Refazer assinatura',
                        ),
                        onPressed: salvando
                            ? null
                            : () async {
                                final bytes = await capturarAssinaturaDialog(
                                  ctx,
                                  titulo: 'Assinatura do Paciente',
                                  subtitulo:
                                      'Confirmação de atendimento realizado.',
                                );
                                if (bytes != null) {
                                  setState(() => assinaturaBytes = bytes);
                                }
                              },
                      ),
                      if (assinaturaBytes != null)
                        TextButton(
                          onPressed: salvando
                              ? null
                              : () => setState(() => assinaturaBytes = null),
                          child: const Text('Remover'),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    value: finalizarAgora,
                    onChanged: salvando
                        ? null
                        : (v) => setState(() => finalizarAgora = v ?? false),
                    title: const Text('Finalizar registro agora'),
                    subtitle: const Text(
                      'Registros finalizados tornam-se imutáveis no prontuário.',
                    ),
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    icon: salvando
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.save),
                    label: Text(salvando ? 'Salvando...' : 'Salvar Evolução'),
                    onPressed: salvando
                        ? null
                        : () async {
                            if (!formKey.currentState!.validate()) return;
                            setState(() => salvando = true);
                            try {
                              final res = await ref
                                  .read(prontuarioControllerProvider)
                                  .adicionarEvolucao(
                                    pacienteId: pacienteId,
                                    descricaoClinica: descCtrl.text,
                                    finalizar: finalizarAgora,
                                    assinaturaPacienteBytes: assinaturaBytes,
                                  );
                              if (ctx.mounted) Navigator.of(ctx).pop();
                              if (context.mounted) {
                                _mostrarAvisoUpload(
                                  context,
                                  res,
                                  mostrarSucesso: false,
                                );
                              }
                            } catch (e) {
                              if (ctx.mounted) {
                                setState(() => salvando = false);
                                ScaffoldMessenger.of(ctx).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Erro ao salvar evolução: $e',
                                    ),
                                  ),
                                );
                              }
                            }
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

  Future<void> _assinarEvolucaoExistente(
    BuildContext context,
    WidgetRef ref,
    String evolucaoId,
  ) async {
    final bytes = await capturarAssinaturaDialog(
      context,
      titulo: 'Assinatura do Paciente',
      subtitulo: 'Confirmação de atendimento realizado.',
    );
    if (bytes == null || !context.mounted) return;

    try {
      final res = await ref
          .read(prontuarioControllerProvider)
          .salvarAssinaturaPaciente(evolucaoId: evolucaoId, pngBytes: bytes);
      if (!context.mounted) return;
      _mostrarAvisoUpload(context, res, mostrarSucesso: true);
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro ao salvar assinatura: $e')),
        );
      }
    }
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
              final temAssinatura =
                  ev.assinaturaPacienteUrl != null &&
                  ev.assinaturaPacienteUrl!.trim().isNotEmpty;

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
                          if (ev.finalizado)
                            const Chip(
                              avatar: Icon(Icons.lock, size: 16),
                              label: Text('Finalizada'),
                              visualDensity: VisualDensity.compact,
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(ev.descricaoClinica),
                      if (temAssinatura) ...[
                        const SizedBox(height: 12),
                        _PreviewAssinaturaEvolucao(
                          storagePath: ev.assinaturaPacienteUrl!,
                        ),
                      ],
                      if (!ev.finalizado) ...[
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          alignment: WrapAlignment.end,
                          children: [
                            TextButton.icon(
                              onPressed: () => _assinarEvolucaoExistente(
                                context,
                                ref,
                                ev.id,
                              ),
                              icon: const Icon(Icons.draw_outlined, size: 18),
                              label: Text(
                                temAssinatura ? 'Reassinar' : 'Assinar',
                              ),
                            ),
                            TextButton.icon(
                              onPressed: () async {
                                try {
                                  await ref
                                      .read(prontuarioControllerProvider)
                                      .finalizarEvolucao(ev.id);
                                } catch (e) {
                                  if (context.mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Erro ao finalizar evolução: $e',
                                        ),
                                      ),
                                    );
                                  }
                                }
                              },
                              icon: const Icon(
                                Icons.check_circle_outline,
                                size: 18,
                              ),
                              label: const Text('Finalizar'),
                            ),
                          ],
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
        onPressed: () => _abrirFormEvolucao(context, ref),
        icon: const Icon(Icons.note_add),
        label: const Text('Evolução'),
      ),
    );
  }
}

class _PreviewAssinaturaEvolucao extends ConsumerWidget {
  final String storagePath;

  const _PreviewAssinaturaEvolucao({required this.storagePath});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bytesAsync = ref.watch(assinaturaBytesProvider(storagePath));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 56,
          width: 190,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: Theme.of(context).colorScheme.outlineVariant,
            ),
            borderRadius: BorderRadius.circular(6),
          ),
          child: bytesAsync.when(
            loading: () => const Center(
              child: SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
            error: (_, __) => const Center(
              child: Text('Erro ao carregar', style: TextStyle(fontSize: 10)),
            ),
            data: (bytes) => (bytes != null && bytes.isNotEmpty)
                ? Image.memory(bytes, fit: BoxFit.contain)
                : const Center(
                    child: Text(
                      'Sincronize para ver',
                      style: TextStyle(fontSize: 10),
                    ),
                  ),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          'Assinatura do paciente / responsável',
          style: Theme.of(context).textTheme.labelSmall,
        ),
      ],
    );
  }
}
