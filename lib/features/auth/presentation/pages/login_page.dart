import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:homecare_app/core/sync/sync_engine.dart';
import 'package:homecare_app/features/auth/presentation/providers/auth_provider.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _senhaCtrl = TextEditingController();
  final _nomeCtrl = TextEditingController();
  final _espCtrl = TextEditingController(text: 'Fisioterapia');

  bool _modoCadastro = false;
  bool _carregando = false;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _senhaCtrl.dispose();
    _nomeCtrl.dispose();
    _espCtrl.dispose();
    super.dispose();
  }

  Future<void> _submeter() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _carregando = true);

    final auth = ref.read(authControllerProvider);
    final eraCadastro = _modoCadastro;

    // 1. Autenticação (login ou cadastro)
    try {
      if (eraCadastro) {
        final entrouDireto = await auth.cadastrar(
          nomeCompleto: _nomeCtrl.text,
          especialidade: _espCtrl.text,
          email: _emailCtrl.text,
          password: _senhaCtrl.text,
        );

        if (!entrouDireto) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'Conta criada! Confirme seu e-mail para fazer o primeiro login.',
                ),
              ),
            );
            setState(() => _modoCadastro = false);
          }
          return;
        }
      } else {
        await auth.entrar(_emailCtrl.text, _senhaCtrl.text);
      }
    } on AuthException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro de autenticação: ${e.message}')),
        );
      }
      return;
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Erro de autenticação: $e')));
      }
      return;
    } finally {
      if (mounted && eraCadastro) {
        // Libera o botão caso tenha parado no fluxo de confirmação de e-mail
        setState(() => _carregando = false);
      }
    }

    // 2. Sincronização inicial separada da autenticação
    if (!eraCadastro) {
      try {
        await ref.read(syncEngineProvider).sincronizarTudo();
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Login realizado, mas a sincronização inicial falhou: $e',
              ),
            ),
          );
        }
      } finally {
        if (mounted) setState(() => _carregando = false);
      }
    }

    if (mounted) context.go('/pacientes');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(
                    Icons.medical_services_outlined,
                    size: 56,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'HomeCare',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 24),
                  if (_modoCadastro) ...[
                    TextFormField(
                      controller: _nomeCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Nome completo',
                      ),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Informe seu nome'
                          : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _espCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Especialidade',
                      ),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Informe a especialidade'
                          : null,
                    ),
                    const SizedBox(height: 12),
                  ],
                  TextFormField(
                    controller: _emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(labelText: 'E-mail'),
                    validator: (v) => (v == null || !v.contains('@'))
                        ? 'E-mail inválido'
                        : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _senhaCtrl,
                    obscureText: true,
                    decoration: const InputDecoration(labelText: 'Senha'),
                    validator: (v) => (v == null || v.length < 6)
                        ? 'Mínimo 6 caracteres'
                        : null,
                  ),
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: _carregando ? null : _submeter,
                    child: _carregando
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(_modoCadastro ? 'Criar Conta' : 'Entrar'),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: _carregando
                        ? null
                        : () => setState(() => _modoCadastro = !_modoCadastro),
                    child: Text(
                      _modoCadastro
                          ? 'Já tem conta? Entrar'
                          : 'Primeiro acesso? Criar conta',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
