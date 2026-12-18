import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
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
        final msg = resultado.erroSync != null
            ? 'Salvo localmente, mas falhou ao sincronizar: ${resultado.erroSync}'
            : resultado.sincronizado
            ? 'Perfil atualizado e sincronizado.'
            : 'Perfil salvo localmente.';
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(msg)));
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
                      const SizedBox(height: 32),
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
