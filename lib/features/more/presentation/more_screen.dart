import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../l10n/app_localizations.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final items = <_MenuItem>[
      _MenuItem(l10n.moreGoals, Icons.flag_outlined, 'goals'),
      _MenuItem(l10n.moreSubscriptions, Icons.subscriptions_outlined, 'subscriptions'),
      _MenuItem(l10n.moreRecurring, Icons.repeat, 'recurring'),
      _MenuItem(l10n.moreReports, Icons.bar_chart_outlined, 'reports'),
      _MenuItem(l10n.moreLabels, Icons.label_outline, 'labels'),
      _MenuItem(l10n.moreSettings, Icons.settings_outlined, 'settings'),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(l10n.moreTitle)),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: items.length,
        separatorBuilder: (_, _) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = items[index];
          return ListTile(
            leading: Icon(item.icon),
            title: Text(item.title),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/more/${item.route}'),
          );
        },
      ),
    );
  }
}

class _MenuItem {
  const _MenuItem(this.title, this.icon, this.route);
  final String title;
  final IconData icon;
  final String route;
}
