import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:homecare_app/core/database/app_database.dart';
import 'package:homecare_app/features/agenda/presentation/providers/agenda_provider.dart';
import 'package:homecare_app/features/rotas/presentation/providers/rotas_provider.dart';
import 'package:homecare_app/core/widgets/sync_icon_button.dart';

class RotasPage extends ConsumerWidget {
  const RotasPage({super.key});

  String _destinoFormatado(Paciente p) {
    if (p.latitude != null && p.longitude != null) {
      return '${p.latitude},${p.longitude}';
    }
    return p.enderecoCompleto;
  }

  Future<void> _abrirUrl(BuildContext context, Uri uri) async {
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Não foi possível abrir o aplicativo de navegação.'),
        ),
      );
    }
  }

  Future<void> _abrirGoogleMaps(BuildContext context, Paciente p) async {
    final destino = Uri.encodeComponent(_destinoFormatado(p));
    final uri = Uri.parse(
      'https://www.google.com/maps/dir/?api=1&destination=$destino&travelmode=driving',
    );
    await _abrirUrl(context, uri);
  }

  Future<void> _abrirWaze(BuildContext context, Paciente p) async {
    final uri = (p.latitude != null && p.longitude != null)
        ? Uri.parse(
            'https://waze.com/ul?ll=${p.latitude},${p.longitude}&navigate=yes',
          )
        : Uri.parse(
            'https://waze.com/ul?q=${Uri.encodeComponent(p.enderecoCompleto)}&navigate=yes',
          );
    await _abrirUrl(context, uri);
  }

  Future<void> _abrirRotaCompletaGoogleMaps(
    BuildContext context,
    List<AgendamentoComPaciente> paradas,
  ) async {
    if (paradas.isEmpty) return;

    if (paradas.length == 1) {
      await _abrirGoogleMaps(context, paradas.first.paciente);
      return;
    }

    final destinoFinal = Uri.encodeComponent(
      _destinoFormatado(paradas.last.paciente),
    );
    final waypoints = paradas
        .sublist(0, paradas.length - 1)
        .map((item) => Uri.encodeComponent(_destinoFormatado(item.paciente)))
        .join('|');

    final uri = Uri.parse(
      'https://www.google.com/maps/dir/?api=1&destination=$destinoFinal&waypoints=$waypoints&travelmode=driving',
    );
    await _abrirUrl(context, uri);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rotasAsync = ref.watch(rotasDeHojeProvider);
    final dfHora = DateFormat('HH:mm');
    final hojeTexto = DateFormat(
      "dd 'de' MMMM",
      'pt_BR',
    ).format(DateTime.now());

    return Scaffold(
      appBar: AppBar(
        title: Text('Rotas de Hoje ($hojeTexto)'),
        actions: const [SyncIconButton()],
      ),
      body: rotasAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Erro ao carregar rotas: $err')),
        data: (paradas) {
          if (paradas.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Nenhum atendimento ativo agendado para hoje.\n'
                  'Agende consultas na aba Agenda para montar sua rota.',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          return Column(
            children: [
              // Botão para abrir a rota completa no Google Maps
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    icon: const Icon(Icons.directions),
                    label: Text(
                      paradas.length == 1
                          ? 'Iniciar Rota no Google Maps (1 parada)'
                          : 'Abrir Rota Completa no Google Maps (${paradas.length} paradas)',
                    ),
                    onPressed: () =>
                        _abrirRotaCompletaGoogleMaps(context, paradas),
                  ),
                ),
              ),

              // Lista de paradas
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: paradas.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final item = paradas[index];
                    final ag = item.agendamento;
                    final pac = item.paciente;
                    final concluido = ag.status == 'realizado';

                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 14,
                                  backgroundColor: concluido
                                      ? Colors.green.shade100
                                      : Theme.of(context)
                                            .colorScheme
                                            .primaryContainer,
                                  child: Text(
                                    '${index + 1}',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: concluido
                                          ? Colors.green.shade900
                                          : Theme.of(context)
                                                .colorScheme
                                                .onPrimaryContainer,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    pac.nomeCompleto,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                                Text(
                                  dfHora.format(ag.dataHoraInicio),
                                  style: Theme.of(context).textTheme.labelLarge
                                      ?.copyWith(fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(
                                  Icons.location_on_outlined,
                                  size: 18,
                                ),
                                const SizedBox(width: 6),
                                Expanded(child: Text(pac.enderecoCompleto)),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                OutlinedButton.icon(
                                  icon: const Icon(
                                    Icons.map_outlined,
                                    size: 18,
                                  ),
                                  label: const Text('Google Maps'),
                                  onPressed: () =>
                                      _abrirGoogleMaps(context, pac),
                                ),
                                const SizedBox(width: 8),
                                OutlinedButton.icon(
                                  icon: const Icon(
                                    Icons.navigation_outlined,
                                    size: 18,
                                  ),
                                  label: const Text('Waze'),
                                  onPressed: () => _abrirWaze(context, pac),
                                ),
                              ],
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
    );
  }
}
