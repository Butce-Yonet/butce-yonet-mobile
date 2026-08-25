import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/dio_providers.dart';
import '../data/calendar_models.dart';
import '../data/calendar_repository.dart';

final calendarRepositoryProvider = Provider<CalendarRepository>((ref) {
  return CalendarRepository(ref.watch(apiDioProvider));
});

final focusedMonthProvider = StateProvider<DateTime>((ref) {
  final now = DateTime.now();
  return DateTime(now.year, now.month);
});

final selectedDayProvider = StateProvider<DateTime?>((ref) => DateTime.now());

final calendarMonthProvider = FutureProvider.autoDispose<CalendarMonth>((ref) {
  final focusedMonth = ref.watch(focusedMonthProvider);
  return ref.watch(calendarRepositoryProvider).getMonth(year: focusedMonth.year, month: focusedMonth.month);
});
