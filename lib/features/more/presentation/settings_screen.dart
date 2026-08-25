import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/auth/auth_controller.dart';
import '../../../core/i18n/locale_providers.dart';
import '../../../core/i18n/plan_text_resolver.dart';
import '../../../core/network/api_envelope.dart';
import '../../../core/network/dio_providers.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/app_localizations.dart';

class _Plan {
  final String title;
  final String description;
  final double amount;
  const _Plan(this.title, this.description, this.amount);

  factory _Plan.fromJson(Map<String, dynamic> json) {
    return _Plan(
      json['title'] as String? ?? '',
      json['description'] as String? ?? '',
      (json['amount'] as num?)?.toDouble() ?? 0,
    );
  }
}

final _plansProvider = FutureProvider.autoDispose<List<_Plan>>((ref) async {
  final dio = ref.watch(apiDioProvider);
  final response = await dio.get<Map<String, dynamic>>('/UserPlans');
  final envelope = ApiEnvelope<List<_Plan>>.fromJson(
    response.data!,
    (data) => (data as List).map((e) => _Plan.fromJson(e as Map<String, dynamic>)).toList(),
  );
  return envelope.requireData();
});

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authControllerProvider).valueOrNull;
    final plansAsync = ref.watch(_plansProvider);
    final l10n = AppLocalizations.of(context);
    final currentLocale = ref.watch(localeControllerProvider).valueOrNull ?? Localizations.localeOf(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (user != null)
            Card(
              child: ListTile(
                leading: CircleAvatar(child: Text(user.firstName.isNotEmpty ? user.firstName[0] : '?')),
                title: Text(user.fullName),
                subtitle: Text(user.email),
              ),
            ),
          const SizedBox(height: 16),
          Text(l10n.settingsLanguage, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          SegmentedButton<String>(
            segments: [
              ButtonSegment(value: 'tr', label: Text(l10n.settingsLanguageTurkish)),
              ButtonSegment(value: 'en', label: Text(l10n.settingsLanguageEnglish)),
            ],
            selected: {currentLocale.languageCode == 'en' ? 'en' : 'tr'},
            onSelectionChanged: (selection) => ref.read(localeControllerProvider.notifier).setLocale(Locale(selection.first)),
          ),
          const SizedBox(height: 24),
          Text(l10n.settingsPlansTitle, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          plansAsync.when(
            data: (plans) => Column(
              children: plans
                  .map((plan) => Card(
                        child: ListTile(
                          leading: const Icon(Icons.workspace_premium_outlined),
                          title: Text(resolvePlanText(plan.title, l10n)),
                          subtitle: plan.description.isNotEmpty ? Text(resolvePlanText(plan.description, l10n)) : null,
                          trailing: Text(plan.amount == 0 ? l10n.settingsFree : plan.amount.toStringAsFixed(2)),
                        ),
                      ))
                  .toList(),
            ),
            loading: () => const LoadingView(),
            error: (e, _) => Text(e.toString()),
          ),
          const SizedBox(height: 24),
          OutlinedButton.icon(
            onPressed: () => ref.read(authControllerProvider.notifier).logout(),
            icon: const Icon(Icons.logout),
            label: Text(l10n.settingsLogout),
          ),
        ],
      ),
    );
  }
}
