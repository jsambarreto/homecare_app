import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:homecare_app/core/widgets/sync_icon_button.dart';
import 'package:homecare_app/features/financeiro/presentation/providers/financeiro_provider.dart';
import 'package:homecare_app/features/pacientes/presentation/providers/pacientes_provider.dart';
import 'package:homecare_app/features/perfil/presentation/providers/perfil_provider.dart';
import 'package:homecare_app/features/relatorios/data/recibo_pdf_service.dart';
import 'package:homecare_app/features/auth/presentation/providers/auth_provider.dart';

class FinanceiroPage extends ConsumerWidget {
  const FinanceiroPage({super.key});

  double _parseValor(String raw) {
    var limpo = raw.replaceAll('R\$', '').replaceAll(' ', '').trim();
    if (limpo.contains(',') && limpo.contains('.')) {
      limpo = limpo.replaceAll('.', '').replaceAll(',', '.');
    } else {
      limpo = limpo.replaceAll(',', '.');
    }
    return double.tryParse(limpo) ?? 0.0;
  }

  void _abrirFormPagamento(BuildContext context, WidgetRef ref) {
    final pacientes = ref.read(pacientesAtivosProvider).valueOrNull ?? [];
    if (pacientes.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Cadastre ao menos um paciente antes de lançar um pagamento.',
          ),
        ),
      );
      return;
    }

    var pacienteAtual = pacientes.first;
    final valorCtrl = TextEditingController(
      text: pacienteAtual.valorPadraoSessao > 0
          ? pacienteAtual.valorPadraoSessao.toStringAsFixed(2)
          : '',
    );
    DateTime vencimento = DateTime.now();
    bool jaPago = false;
    String formaPagamento = 'pix';
    bool salvando = false;
    String? erroModal;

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
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Novo Lançamento',
                  style: Theme.of(ctx).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  initialValue: pacienteAtual.id,
                  decoration: const InputDecoration(labelText: 'Paciente *'),
                  items: pacientes
                      .map(
                        (p) => DropdownMenuItem(
                          value: p.id,
                          child: Text(p.nomeCompleto),
                        ),
                      )
                      .toList(),
                  onChanged: (id) {
                    if (id == null) return;
                    final novo = pacientes.firstWhere((p) => p.id == id);
                    setState(() {
                      pacienteAtual = novo;
                      valorCtrl.text = novo.valorPadraoSessao > 0
                          ? novo.valorPadraoSessao.toStringAsFixed(2)
                          : '';
                      erroModal = null;
                    });
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: valorCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Valor (R\$) *',
                    hintText: 'Ex: 150,00',
                  ),
                  onChanged: (_) {
                    if (erroModal != null) setState(() => erroModal = null);
                  },
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  icon: const Icon(Icons.calendar_today, size: 18),
                  label: Text(
                    'Vencimento: ${DateFormat('dd/MM/yyyy').format(vencimento)}',
                  ),
                  onPressed: () async {
                    final d = await showDatePicker(
                      context: ctx,
                      initialDate: vencimento,
                      firstDate: DateTime(2024),
                      lastDate: DateTime(2030),
                      locale: const Locale('pt', 'BR'),
                    );
                    if (d != null) setState(() => vencimento = d);
                  },
                ),
                const SizedBox(height: 8),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Já foi pago?'),
                  value: jaPago,
                  onChanged: (v) => setState(() => jaPago = v),
                ),
                if (jaPago) ...[
                  DropdownButtonFormField<String>(
                    initialValue: formaPagamento,
                    decoration: const InputDecoration(
                      labelText: 'Forma de pagamento',
                    ),
                    items: const [
                      DropdownMenuItem(value: 'pix', child: Text('Pix')),
                      DropdownMenuItem(
                        value: 'dinheiro',
                        child: Text('Dinheiro'),
                      ),
                      DropdownMenuItem(value: 'cartao', child: Text('Cartão')),
                      DropdownMenuItem(
                        value: 'transferencia',
                        child: Text('Transferência'),
                      ),
                      DropdownMenuItem(
                        value: 'convenio',
                        child: Text('Convênio'),
                      ),
                    ],
                    onChanged: (v) {
                      if (v != null) setState(() => formaPagamento = v);
                    },
                  ),
                ],
                if (erroModal != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Theme.of(ctx).colorScheme.errorContainer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      erroModal!,
                      style: TextStyle(
                        color: Theme.of(ctx).colorScheme.onErrorContainer,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 20),
                FilledButton.icon(
                  icon: salvando
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.save),
                  label: Text(salvando ? 'Salvando...' : 'Salvar Lançamento'),
                  onPressed: salvando
                      ? null
                      : () async {
                          final valor = _parseValor(valorCtrl.text);
                          if (valor <= 0) {
                            setState(() {
                              erroModal = 'Informe um valor maior que zero (ex: 150,00).';
                            });
                            return;
                          }

                          setState(() {
                            salvando = true;
                            erroModal = null;
                          });

                          try {
                            await ref
                                .read(financeiroControllerProvider)
                                .criarPagamento(
                                  pacienteId: pacienteAtual.id,
                                  valor: valor,
                                  dataVencimento: vencimento,
                                  jaPago: jaPago,
                                  formaPagamento: formaPagamento,
                                );

                            if (ctx.mounted) Navigator.of(ctx).pop();
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Lançamento salvo com sucesso.',
                                  ),
                                ),
                              );
                            }
                          } catch (e) {
                            if (ctx.mounted) {
                              setState(() {
                                salvando = false;
                                erroModal = 'Erro ao salvar lançamento: $e';
                              });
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

  void _confirmarRecebimento(
    BuildContext context,
    WidgetRef ref,
    String pagamentoId,
  ) {
    String forma = 'pix';
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('Confirmar Pagamento'),
          content: DropdownButtonFormField<String>(
            initialValue: forma,
            decoration: const InputDecoration(labelText: 'Forma de pagamento'),
            items: const [
              DropdownMenuItem(value: 'pix', child: Text('Pix')),
              DropdownMenuItem(value: 'dinheiro', child: Text('Dinheiro')),
              DropdownMenuItem(value: 'cartao', child: Text('Cartão')),
              DropdownMenuItem(
                value: 'transferencia',
                child: Text('Transferência'),
              ),
              DropdownMenuItem(value: 'convenio', child: Text('Convênio')),
            ],
            onChanged: (v) {
              if (v != null) setState(() => forma = v);
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () async {
                await ref
                    .read(financeiroControllerProvider)
                    .marcarComoPago(pagamentoId, forma);
                if (ctx.mounted) Navigator.of(ctx).pop();
              },
              child: const Text('Confirmar'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pagamentosAsync = ref.watch(pagamentosProvider);
    final filtro = ref.watch(filtroStatusFinanceiroProvider);
    ref.watch(perfilProfissionalProvider);

    final moeda = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');
    final df = DateFormat('dd/MM/yyyy');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Financeiro'),
        actions: [
          const SyncIconButton(),
          IconButton(
            tooltip: 'Perfil do Profissional',
            icon: const Icon(Icons.account_circle_outlined),
            onPressed: () => context.push('/perfil'),
          ),
        ],
      ),
      body: pagamentosAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Erro: $err')),
        data: (todos) {
          final totalRecebido = todos
              .where((e) => e.pagamento.status == 'pago')
              .fold<double>(0, (acc, e) => acc + e.pagamento.valor);

          final totalPendente = todos
              .where(
                (e) =>
                    e.pagamento.status != 'pago' &&
                    e.pagamento.status != 'cancelado',
              )
              .fold<double>(0, (acc, e) => acc + e.pagamento.valor);

          final filtrados = filtro == 'todos'
              ? todos
              : todos.where((e) => e.pagamento.status == filtro).toList();

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: _ResumoCard(
                        titulo: 'Recebido',
                        valor: moeda.format(totalRecebido),
                        cor: Colors.green.shade700,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _ResumoCard(
                        titulo: 'A Receber',
                        valor: moeda.format(totalPendente),
                        cor: Colors.orange.shade800,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                child: Row(
                  children: [
                    ChoiceChip(
                      label: const Text('Todos'),
                      selected: filtro == 'todos',
                      onSelected: (_) =>
                          ref
                                  .read(filtroStatusFinanceiroProvider.notifier)
                                  .state =
                              'todos',
                    ),
                    const SizedBox(width: 8),
                    ChoiceChip(
                      label: const Text('Pendentes'),
                      selected: filtro == 'pendente',
                      onSelected: (_) =>
                          ref
                                  .read(filtroStatusFinanceiroProvider.notifier)
                                  .state =
                              'pendente',
                    ),
                    const SizedBox(width: 8),
                    ChoiceChip(
                      label: const Text('Pagos'),
                      selected: filtro == 'pago',
                      onSelected: (_) =>
                          ref
                                  .read(filtroStatusFinanceiroProvider.notifier)
                                  .state =
                              'pago',
                    ),
                  ],
                ),
              ),
              Expanded(
                child: filtrados.isEmpty
                    ? const Center(child: Text('Nenhum lançamento encontrado.'))
                    : ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: filtrados.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          final item = filtrados[index];
                          final pag = item.pagamento;
                          final pac = item.paciente;
                          final isPago = pag.status == 'pago';

                          return Card(
                            child: ListTile(
                              leading: CircleAvatar(
                                backgroundColor: isPago
                                    ? Colors.green.shade100
                                    : Colors.orange.shade100,
                                child: Icon(
                                  isPago ? Icons.check : Icons.schedule,
                                  color: isPago
                                      ? Colors.green.shade800
                                      : Colors.orange.shade800,
                                ),
                              ),
                              title: Text(
                                pac.nomeCompleto,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              subtitle: Text(
                                isPago
                                    ? 'Pago em ${df.format(pag.dataPagamento ?? pag.dataVencimento)} (${(pag.formaPagamento ?? '').toUpperCase()})'
                                    : 'Vence em ${df.format(pag.dataVencimento)}',
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    moeda.format(pag.valor),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  if (!isPago)
                                    IconButton(
                                      tooltip: 'Marcar como pago',
                                      icon: const Icon(Icons.payments_outlined),
                                      onPressed: () => _confirmarRecebimento(
                                        context,
                                        ref,
                                        pag.id,
                                      ),
                                    )
                                  else
                                    IconButton(
                                      tooltip: 'Emitir Recibo PDF',
                                      icon: const Icon(Icons.receipt_long),
                                      onPressed: () async {
                                        try {
                                          final profissional = await ref.read(
                                            perfilProfissionalProvider.future,
                                          );
                                          final assinaturaBytes = await ref
                                              .read(
                                                assinaturaStorageServiceProvider,
                                              )
                                              .carregarBytes(
                                                profissional?.assinaturaUrl,
                                              );
                                          await ReciboPdfService.emitirRecibo(
                                            pagamento: pag,
                                            paciente: pac,
                                            profissional: profissional,
                                            assinaturaProfissionalBytes:
                                                assinaturaBytes,
                                          );
                                          await ref
                                              .read(
                                                financeiroControllerProvider,
                                              )
                                              .marcarReciboGerado(pag.id);
                                        } catch (e) {
                                          if (context.mounted) {
                                            ScaffoldMessenger.of(
                                              context,
                                            ).showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  'Erro ao emitir recibo: $e',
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
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _abrirFormPagamento(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Lançamento'),
      ),
    );
  }
}

class _ResumoCard extends StatelessWidget {
  final String titulo;
  final String valor;
  final Color cor;

  const _ResumoCard({
    required this.titulo,
    required this.valor,
    required this.cor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(titulo, style: Theme.of(context).textTheme.labelMedium),
            const SizedBox(height: 6),
            Text(
              valor,
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(color: cor, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
