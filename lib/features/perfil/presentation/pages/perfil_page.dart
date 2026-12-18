import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:homecare_app/core/widgets/assinatura_pad.dart';
import 'package:homecare_app/features/auth/presentation/providers/auth_provider.dart';
import 'package:homecare_app/features/perfil/presentation/providers/perfil_provider.dart';

class PerfilPage extends ConsumerStatefulWidget {
  const PerfilPage({super.key});

  @override
  ConsumerState<PerfilPage> createState() => _PerfilPageState();
}

class _PerfilPageState extends ConsumerState<PerfilPage> {
  final _formKey = GlobalKey<FormState>();
  final _nomeCtrl = TextEditingController();
  final _espCtrl = TextEditingController();
  final _conselhoTipoCtrl = TextEditingController();
  final _conselhoNumCtrl = TextEditingController();
  final _cpfCtrl = TextEditingController();
  final _enderecoCtrl = TextEditingController();

  bool _inicializado = false;
  bool _salvando = false;
  bool _salvandoAssinatura = false;

  @override
  void dispose() {
    _nomeCtrl.dispose();
    _espCtrl.dispose();
    _conselhoTipoCtrl.dispose();
    _conselhoNumCtrl.dispose();
    _cpfCtrl.dispose();
    _enderecoCtrl.dispose();
    super.dispose();
  }

  void _mostrarResultado(ResultadoSalvarPerfil r, String acaoOk) {
    final messenger = ScaffoldMessenger.of(context);

    if (r.erroSync != null) {
      final detalhe = r.erroSync!;
      messenger.showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 6),
          content: const Text('Salvo localmente, mas falhou ao sincronizar.'),
          action: SnackBarAction(
            label: 'Detalhes',
            onPressed: () {
              if (!mounted) return;
              showDialog<void>(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Detalhes da sincronização'),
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

    final msg = r.semInternet
        ? 'Salvo offline. Será enviado quando você sincronizar com internet.'
        : r.sincronizado
        ? acaoOk
        : 'Salvo localmente (pendente de envio).';

    messenger.showSnackBar(SnackBar(content: Text(msg)));
  }

  Future<void> _salvar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _salvando = true);

    try {
      final resultado = await ref
          .read(perfilControllerProvider)
          .salvarPerfil(
            nomeCompleto: _nomeCtrl.text,
            especialidade: _espCtrl.text,
            conselhoTipo: _conselhoTipoCtrl.text,
            conselhoNumero: _conselhoNumCtrl.text,
            cpf: _cpfCtrl.text,
            enderecoCompleto: _enderecoCtrl.text,
          );
      if (mounted) {
        _mostrarResultado(resultado, 'Perfil atualizado e sincronizado.');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Erro ao salvar perfil: $e')));
      }
    } finally {
      if (mounted) setState(() => _salvando = false);
    }
  }

  Future<void> _capturarAssinatura() async {
    final bytes = await capturarAssinaturaDialog(
      context,
      titulo: 'Assinatura do Profissional',
      subtitulo: 'Será exibida nos recibos e prontuários em PDF.',
    );
    if (bytes == null || !mounted) return;

    setState(() => _salvandoAssinatura = true);
    try {
      final resultado = await ref
          .read(perfilControllerProvider)
          .salvarAssinaturaProfissional(bytes);
      if (mounted) {
        _mostrarResultado(
          resultado,
          'Assinatura salva e enviada para a nuvem.',
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro ao salvar assinatura: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _salvandoAssinatura = false);
    }
  }

  Future<void> _removerAssinatura() async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Remover assinatura'),
        content: const Text(
          'Deseja remover sua assinatura salva? '
          'Novos recibos e prontuários sairão sem imagem de assinatura até você assinar novamente.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
              foregroundColor: Theme.of(ctx).colorScheme.onError,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Remover'),
          ),
        ],
      ),
    );

    if (confirmar != true || !mounted) return;

    setState(() => _salvandoAssinatura = true);
    try {
      final resultado = await ref
          .read(perfilControllerProvider)
          .removerAssinaturaProfissional();
      if (mounted) {
        _mostrarResultado(resultado, 'Assinatura removida.');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro ao remover assinatura: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _salvandoAssinatura = false);
    }
  }

  Future<void> _confirmarLogout() async {
    final sair = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Sair da conta'),
        content: const Text(
          'Deseja encerrar sua sessão neste dispositivo? '
          'Certifique-se de sincronizar seus dados antes de sair.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Sair'),
          ),
        ],
      ),
    );

    if (sair == true) {
      await ref.read(authControllerProvider).sair();
      if (mounted) context.go('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    final perfilAsync = ref.watch(perfilProfissionalProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Perfil do Profissional')),
      body: perfilAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Erro: $err')),
        data: (perfil) {
          if (!_inicializado && perfil != null) {
            _nomeCtrl.text = perfil.nomeCompleto;
            _espCtrl.text = perfil.especialidade;
            _conselhoTipoCtrl.text = perfil.conselhoTipo ?? '';
            _conselhoNumCtrl.text = perfil.conselhoNumero ?? '';
            _cpfCtrl.text = perfil.cpf ?? '';
            _enderecoCtrl.text = perfil.enderecoCompleto ?? '';
            _inicializado = true;
          }

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const CircleAvatar(
                        radius: 36,
                        child: Icon(Icons.person, size: 38),
                      ),
                      const SizedBox(height: 8),
                      if (perfil != null)
                        Text(
                          perfil.email,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      const SizedBox(height: 24),
                      TextFormField(
                        controller: _nomeCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Nome completo *',
                          prefixIcon: Icon(Icons.badge_outlined),
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Informe seu nome'
                            : null,
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _espCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Especialidade *',
                          hintText:
                              'Ex: Fisioterapia, Enfermagem, Fonoaudiologia',
                          prefixIcon: Icon(Icons.medical_services_outlined),
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Informe sua especialidade'
                            : null,
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: TextFormField(
                              controller: _conselhoTipoCtrl,
                              textCapitalization: TextCapitalization.characters,
                              decoration: const InputDecoration(
                                labelText: 'Conselho',
                                hintText: 'Ex: CREFITO-7',
                                prefixIcon: Icon(Icons.verified_user_outlined),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            flex: 3,
                            child: TextFormField(
                              controller: _conselhoNumCtrl,
                              decoration: const InputDecoration(
                                labelText: 'Número do Registro',
                                hintText: 'Ex: 123456-F',
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _cpfCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'CPF do Profissional',
                          hintText: '000.000.000-00',
                          prefixIcon: Icon(Icons.credit_card_outlined),
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _enderecoCtrl,
                        maxLines: 2,
                        decoration: const InputDecoration(
                          labelText: 'Endereço Profissional',
                          hintText: 'Rua, número, bairro, cidade - UF',
                          prefixIcon: Icon(Icons.location_on_outlined),
                        ),
                      ),
                      const SizedBox(height: 24),
                      FilledButton.icon(
                        onPressed: _salvando ? null : _salvar,
                        icon: _salvando
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.save),
                        label: const Text('Salvar Dados'),
                      ),
                      const SizedBox(height: 24),
                      _AssinaturaProfissionalCard(
                        storagePath: perfil?.assinaturaUrl,
                        ocupado: _salvandoAssinatura,
                        onCapturar: perfil == null ? null : _capturarAssinatura,
                        onRemover: _removerAssinatura,
                      ),
                      const SizedBox(height: 28),
                      const Divider(),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Theme.of(context).colorScheme.error,
                        ),
                        onPressed: _confirmarLogout,
                        icon: const Icon(Icons.logout),
                        label: const Text('Sair da Conta (Logout)'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _AssinaturaProfissionalCard extends ConsumerWidget {
  final String? storagePath;
  final bool ocupado;
  final VoidCallback? onCapturar;
  final VoidCallback onRemover;

  const _AssinaturaProfissionalCard({
    required this.storagePath,
    required this.ocupado,
    required this.onCapturar,
    required this.onRemover,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final temCaminho = storagePath != null && storagePath!.trim().isNotEmpty;
    final bytesAsync = temCaminho
        ? ref.watch(assinaturaBytesProvider(storagePath))
        : null;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const Icon(Icons.draw_outlined, size: 20),
                const SizedBox(width: 8),
                Text(
                  'Assinatura do Profissional',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Usada automaticamente nos recibos e prontuários gerados em PDF.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 12),
            if (temCaminho && bytesAsync != null)
              Container(
                height: 110,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: Theme.of(context).colorScheme.outlineVariant,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: bytesAsync.when(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (_, __) => const Center(
                    child: Text('Não foi possível carregar a assinatura.'),
                  ),
                  data: (bytes) => (bytes != null && bytes.isNotEmpty)
                      ? Image.memory(bytes, fit: BoxFit.contain)
                      : const Center(
                          child: Text(
                            'Assinatura indisponível offline.\nSincronize quando houver internet.',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 12),
                          ),
                        ),
                ),
              )
            else
              Container(
                height: 76,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'Nenhuma assinatura cadastrada.',
                  style: TextStyle(fontSize: 12),
                ),
              ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.end,
              children: [
                if (temCaminho)
                  TextButton.icon(
                    onPressed: ocupado ? null : onRemover,
                    icon: const Icon(Icons.delete_outline, size: 18),
                    label: const Text('Remover'),
                  ),
                OutlinedButton.icon(
                  onPressed: (ocupado || onCapturar == null)
                      ? null
                      : onCapturar,
                  icon: ocupado
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.draw, size: 18),
                  label: Text(
                    temCaminho ? 'Refazer assinatura' : 'Assinar agora',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
