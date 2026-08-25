import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/splash_screen.dart';
import '../../features/auth/presentation/webview_login_screen.dart';
import '../../features/auth/presentation/welcome_screen.dart';
import '../../features/calendar/presentation/calendar_screen.dart';
import '../../features/dashboard/presentation/dashboard_screen.dart';
import '../../features/more/presentation/goals_screen.dart';
import '../../features/more/presentation/labels_screen.dart';
import '../../features/more/presentation/more_screen.dart';
import '../../features/more/presentation/recurring_screen.dart';
import '../../features/more/presentation/reports_screen.dart';
import '../../features/more/presentation/settings_screen.dart';
import '../../features/more/presentation/subscriptions_screen.dart';
import '../../features/shell/app_shell.dart';
import '../../features/transactions/presentation/transaction_form_screen.dart';
import '../../features/transactions/presentation/transactions_screen.dart';
import '../auth/auth_controller.dart';

class AppRoutes {
  AppRoutes._();
  static const splash = '/splash';
  static const login = '/login';
  static const webviewLogin = '/login/web';
  static const dashboard = '/dashboard';
  static const transactions = '/transactions';
  static const transactionNew = '/transactions/new';
  static const transactionEdit = '/transactions/:id/edit';
  static const calendar = '/calendar';
  static const more = '/more';
  static const goals = '/more/goals';
  static const subscriptions = '/more/subscriptions';
  static const recurring = '/more/recurring';
  static const reports = '/more/reports';
  static const labels = '/more/labels';
  static const settings = '/more/settings';
}

class _GoRouterRefreshNotifier extends ChangeNotifier {
  _GoRouterRefreshNotifier(Ref ref) {
    ref.listen(authControllerProvider, (previous, next) => notifyListeners());
  }
}

final appRouterProvider = Provider<GoRouter>((ref) {
  final refreshNotifier = _GoRouterRefreshNotifier(ref);
  ref.onDispose(refreshNotifier.dispose);

  return GoRouter(
    initialLocation: AppRoutes.dashboard,
    refreshListenable: refreshNotifier,
    redirect: (context, state) {
      final authState = ref.read(authControllerProvider);
      final onAuthRoute = state.matchedLocation == AppRoutes.login || state.matchedLocation == AppRoutes.webviewLogin;

      if (authState.isLoading) {
        if (state.matchedLocation == AppRoutes.splash) return null;
        // Remember where we were headed so cold-start deep links survive
        // the splash bounce instead of always landing on the dashboard.
        return Uri(path: AppRoutes.splash, queryParameters: {'from': state.uri.toString()}).toString();
      }
      final isAuthenticated = authState.valueOrNull != null;
      if (!isAuthenticated) return onAuthRoute ? null : AppRoutes.login;
      if (onAuthRoute) return AppRoutes.dashboard;
      if (state.matchedLocation == AppRoutes.splash) {
        final from = state.uri.queryParameters['from'];
        return (from == null || from == AppRoutes.splash) ? AppRoutes.dashboard : from;
      }
      return null;
    },
    routes: [
      GoRoute(path: AppRoutes.splash, builder: (context, state) => const SplashScreen()),
      GoRoute(path: AppRoutes.login, builder: (context, state) => const WelcomeScreen()),
      GoRoute(path: AppRoutes.webviewLogin, builder: (context, state) => const WebViewLoginScreen()),
      GoRoute(
        path: AppRoutes.transactionNew,
        builder: (context, state) => const TransactionFormScreen(),
      ),
      GoRoute(
        path: AppRoutes.transactionEdit,
        builder: (context, state) => TransactionFormScreen(transactionId: int.parse(state.pathParameters['id']!)),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) => AppShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(path: AppRoutes.dashboard, builder: (context, state) => const DashboardScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: AppRoutes.transactions, builder: (context, state) => const TransactionsScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: AppRoutes.calendar, builder: (context, state) => const CalendarScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.more,
              builder: (context, state) => const MoreScreen(),
              routes: [
                GoRoute(path: 'goals', builder: (context, state) => const GoalsScreen()),
                GoRoute(path: 'subscriptions', builder: (context, state) => const SubscriptionsScreen()),
                GoRoute(path: 'recurring', builder: (context, state) => const RecurringScreen()),
                GoRoute(path: 'reports', builder: (context, state) => const ReportsScreen()),
                GoRoute(path: 'labels', builder: (context, state) => const LabelsScreen()),
                GoRoute(path: 'settings', builder: (context, state) => const SettingsScreen()),
              ],
            ),
          ]),
        ],
      ),
    ],
  );
});
