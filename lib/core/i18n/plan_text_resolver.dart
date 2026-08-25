import '../../l10n/app_localizations.dart';

/// The `/UserPlans` endpoint returns `title`/`description` as raw i18n keys
/// (e.g. `userPlan.free.title`) rather than resolved text — the web app has
/// no translation table for these either, so we resolve the ones we know
/// about ourselves and fall back to humanizing the key for anything new.
String resolvePlanText(String rawKey, AppLocalizations l10n) {
  switch (rawKey) {
    case 'userPlan.free.title':
      return l10n.planFreeTitle;
    case 'userPlan.free.description':
      return l10n.planFreeDescription;
  }

  final segments = rawKey.split('.');
  if (segments.length < 2) return rawKey;
  final humanized = segments[segments.length - 2]
      .replaceAllMapped(RegExp('([a-z])([A-Z])'), (m) => '${m[1]} ${m[2]}');
  return humanized.isEmpty ? rawKey : humanized[0].toUpperCase() + humanized.substring(1);
}
