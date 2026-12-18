import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../widgets/responsive_shell.dart';
import '../../features/pacientes/presentation/pages/pacientes_page.dart';
import '../../features/pacientes/presentation/pages/paciente_detalhe_page.dart';

import 'package:homecare_app/features/agenda/presentation/pages/agenda_page.dart';
import 'package:homecare_app/features/financeiro/presentation/pages/financeiro_page.dart';
import 'package:homecare_app/features/rotas/presentation/pages/rotas_page.dart';
import 'package:homecare_app/features/auth/presentation/pages/login_page.dart';
import 'package:homecare_app/features/perfil/presentation/pages/perfil_page.dart';

class _AuthRefreshNotifier extends ChangeNotifier {
  late final StreamSubscription<AuthState> _subscription;

  _AuthRefreshNotifier(Stream<AuthState> stream) {
    _subscription = stream.listen((_) => notifyListeners());
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

final _authRefreshNotifier = _AuthRefreshNotifier(
  Supabase.instance.client.auth.onAuthStateChange,
);

final appRouter = GoRouter(
  initialLocation: '/pacientes',
  refreshListenable: _authRefreshNotifier,
  redirect: (context, state) {
    final logado = Supabase.instance.client.auth.currentSession != null;
    final naTelaLogin = state.matchedLocation == '/login';

    if (!logado && !naTelaLogin) return '/login';
    if (logado && naTelaLogin) return '/pacientes';
    return null;
  },
  routes: [
    GoRoute(path: '/perfil', builder: (context, state) => const PerfilPage()),
    GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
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
