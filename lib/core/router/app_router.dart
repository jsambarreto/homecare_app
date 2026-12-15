import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../widgets/responsive_shell.dart';
import '../../features/pacientes/presentation/pages/pacientes_page.dart';
import '../../features/pacientes/presentation/pages/paciente_detalhe_page.dart';

import 'package:homecare_app/features/agenda/presentation/pages/agenda_page.dart';
import 'package:homecare_app/features/financeiro/presentation/pages/financeiro_page.dart';
import 'package:homecare_app/features/rotas/presentation/pages/rotas_page.dart';

final appRouter = GoRouter(
  initialLocation: '/pacientes',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return ResponsiveShell(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/pacientes',
              builder: (context, state) => const PacientesPage(),
              routes: [
                GoRoute(
                  path: ':id',
                  builder: (context, state) => PacienteDetalhePage(
                    pacienteId: state.pathParameters['id']!,
                  ),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/agenda',
              builder: (context, state) => const AgendaPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/rotas',
              builder: (context, state) => const RotasPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/financeiro',
              builder: (context, state) => const FinanceiroPage(),
            ),
          ],
        ),
      ],
    ),
  ],
);

class _PlaceholderPage extends StatelessWidget {
  final String title;
  const _PlaceholderPage({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text('Módulo $title em construção')),
    );
  }
}
