import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:homecare_app/features/agenda/presentation/providers/agenda_provider.dart';
import 'package:homecare_app/features/pacientes/presentation/providers/pacientes_provider.dart';
import 'package:homecare_app/core/widgets/sync_icon_button.dart';

class AgendaPage extends ConsumerWidget {
  const AgendaPage({super.key});

  void _alterarDia(WidgetRef ref, int dias) {
    final atual = ref.read(dataSelecionadaProvider);
    ref.read(dataSelecionadaProvider.notifier).state = atual.add(
      Duration(days: dias),
    );
  }

  Future<void> _selecionarData(BuildContext context, WidgetRef ref) async {
    final atual = ref.read(dataSelecionadaProvider);
    final escolhida = await showDatePicker(
      context: context,
      initialDate: atual,
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
      locale: const Locale('pt', 'BR'),
    );
    if (escolhida != null) {
      ref.read(dataSelecionadaProvider.notifier).state = escolhida;
    }
  }

  void _abrirFormAgendamento(BuildContext context, WidgetRef ref) {
    final pacientes = ref.read(pacientesAtivosProvider).valueOrNull ?? [];

    if (pacientes.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Cadastre ao menos um paciente antes de agendar.'),
        ),
      );
      return;
    }

    String pacienteSelecionadoId = pacientes.first.id;
    DateTime dataEscolhida = ref.read(dataSelecionadaProvider);
    TimeOfDay horaEscolhida = const TimeOfDay(hour: 9, minute: 0);
    int duracaoMinutos = 60;
    final obsCtrl = TextEditingController();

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
                  'Novo Agendamento',
                  style: Theme.of(ctx).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  initialValue: pacienteSelecionadoId,
                  decoration: const InputDecoration(labelText: 'Paciente *'),
                  items: pacientes
                      .map(
                        (p) => DropdownMenuItem(
                          value: p.id,
                          child: Text(p.nomeCompleto),
                        ),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => pacienteSelecionadoId = v);
                  },
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        icon: const Icon(Icons.calendar_today, size: 18),
                        label: Text(
                          DateFormat('dd/MM/yyyy').format(dataEscolhida),
                        ),
                        onPressed: () async {
                          final d = await showDatePicker(
                            context: ctx,
                            initialDate: dataEscolhida,
                            firstDate: DateTime(2024),
                            lastDate: DateTime(2030),
                            locale: const Locale('pt', 'BR'),
                          );
                          if (d != null) setState(() => dataEscolhida = d);
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        icon: const Icon(Icons.access_time, size: 18),
                        label: Text(horaEscolhida.format(ctx)),
                        onPressed: () async {
                          final t = await showTimePicker(
                            context: ctx,
                            initialTime: horaEscolhida,
                          );
                          if (t != null) setState(() => horaEscolhida = t);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<int>(
                  initialValue: duracaoMinutos,
                  decoration: const InputDecoration(labelText: 'Duração'),
                  items: const [
                    DropdownMenuItem(value: 30, child: Text('30 minutos')),
                    DropdownMenuItem(value: 45, child: Text('45 minutos')),
                    DropdownMenuItem(value: 60, child: Text('1 hora')),
                    DropdownMenuItem(value: 90, child: Text('1 hora e 30 min')),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => duracaoMinutos = v);
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: obsCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Observações (ex: levar aparelho, portão)',
                  ),
                ),
                const SizedBox(height: 20),
                FilledButton.icon(
                  icon: const Icon(Icons.check),
                  label: const Text('Confirmar Agendamento'),
                  onPressed: () async {
                    final inicio = DateTime(
                      dataEscolhida.year,
                      dataEscolhida.month,
                      dataEscolhida.day,
                      horaEscolhida.hour,
                      horaEscolhida.minute,
                    );

                    await ref
                        .read(agendaControllerProvider)
                        .criarAgendamento(
                          pacienteId: pacienteSelecionadoId,
                          dataHoraInicio: inicio,
                          duracao: Duration(minutes: duracaoMinutos),
                          observacoes: obsCtrl.text,
                        );

                    // Atualiza a tela para o dia em que o atendimento foi marcado
                    ref.read(dataSelecionadaProvider.notifier).state = DateTime(
                      dataEscolhida.year,
                      dataEscolhida.month,
                      dataEscolhida.day,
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

  Color _corStatus(String status) {
    switch (status) {
      case 'confirmado':
        return Colors.blue;
      case 'realizado':
        return Colors.green;
      case 'cancelado':
      case 'falta':
        return Colors.red;
      default:
        return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dataSelecionada = ref.watch(dataSelecionadaProvider);
    final agendamentosAsync = ref.watch(agendamentosDoDiaProvider);
    final dfDia = DateFormat("EEE, dd 'de' MMM", 'pt_BR');
    final dfHora = DateFormat('HH:mm');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Agenda'),
        actions: [
          TextButton(
            onPressed: () {
              final now = DateTime.now();
              ref.read(dataSelecionadaProvider.notifier).state = DateTime(
                now.year,
                now.month,
                now.day,
              );
            },
            child: const Text('Hoje'),
          ),
          const SyncIconButton(),
        ],
      ),
      body: Column(
        children: [
          // Barra de seleção de dia
          Material(
            elevation: 1,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.chevron_left),
                    onPressed: () => _alterarDia(ref, -1),
                  ),
                  TextButton.icon(
                    onPressed: () => _selecionarData(context, ref),
                    icon: const Icon(Icons.calendar_month, size: 18),
                    label: Text(
                      dfDia.format(dataSelecionada).toUpperCase(),
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.chevron_right),
                    onPressed: () => _alterarDia(ref, 1),
                  ),
                ],
              ),
            ),
          ),

          // Lista de atendimentos do dia
          Expanded(
            child: agendamentosAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, _) => Center(child: Text('Erro: $err')),
              data: (lista) {
                if (lista.isEmpty) {
                  return const Center(
                    child: Text(
                      'Nenhum atendimento agendado para este dia.',
                      textAlign: TextAlign.center,
                    ),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: lista.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final item = lista[index];
                    final ag = item.agendamento;
                    final pac = item.paciente;
                    final cor = _corStatus(ag.status);

                    return Card(
                      child: ListTile(
                        leading: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              dfHora.format(ag.dataHoraInicio),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                            Text(
                              dfHora.format(ag.dataHoraFim),
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                        title: Text(
                          pac.nomeCompleto,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              pac.enderecoCompleto,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            if (ag.observacoesAgenda != null)
                              Text(
                                'Obs: ${ag.observacoesAgenda}',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                              ),
                            const SizedBox(height: 4),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: cor.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                ag.status.toUpperCase(),
                                style: TextStyle(
                                  color: cor,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        trailing: PopupMenuButton<String>(
                          onSelected: (novoStatus) {
                            if (novoStatus == 'abrir_prontuario') {
                              context.go('/pacientes/${pac.id}');
                            } else {
                              ref
                                  .read(agendaControllerProvider)
                                  .atualizarStatus(ag.id, novoStatus);
                            }
                          },
                          itemBuilder: (_) => const [
                            PopupMenuItem(
                              value: 'abrir_prontuario',
                              child: ListTile(
                                dense: true,
                                leading: Icon(Icons.assignment),
                                title: Text('Abrir Prontuário'),
                              ),
                            ),
                            PopupMenuDivider(),
                            PopupMenuItem(
                              value: 'confirmado',
                              child: Text('Confirmado'),
                            ),
                            PopupMenuItem(
                              value: 'realizado',
                              child: Text('Realizado'),
                            ),
                            PopupMenuItem(value: 'falta', child: Text('Falta')),
                            PopupMenuItem(
                              value: 'cancelado',
                              child: Text('Cancelado'),
                            ),
                          ],
                        ),
                        onTap: () => context.go('/pacientes/${pac.id}'),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _abrirFormAgendamento(context, ref),
        icon: const Icon(Icons.add_alarm),
        label: const Text('Agendar'),
      ),
    );
  }
}
