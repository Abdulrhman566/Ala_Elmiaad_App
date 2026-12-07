import '../../../../core/utils/date_math.dart';
import '../entities/maintenance_entry_entity.dart';

/// الفترة الزمنية لفلتر السجل.
enum HistoryPeriod { all, thisMonth, last3Months, thisYear }

class MonthTotal {
  const MonthTotal({required this.month, required this.total, required this.count});

  /// أول يوم في الشهر.
  final DateTime month;
  final double total;
  final int count;
}

/// فلترة وإحصائيات سجل الصيانة (دوال صافية).
abstract final class MaintenanceStats {
  static List<MaintenanceEntryEntity> filter(
    List<MaintenanceEntryEntity> entries, {
    String? vehicleId,
    MaintenanceCategory? category,
    HistoryPeriod period = HistoryPeriod.all,
    required DateTime now,
  }) {
    final from = _periodStart(period, now);
    final result = entries.where((e) {
      if (vehicleId != null && e.vehicleId != vehicleId) return false;
      if (category != null && e.category != category) return false;
      if (from != null && e.date.isBefore(from)) return false;
      return true;
    }).toList()
      ..sort((a, b) {
        final byDate = b.date.compareTo(a.date);
        return byDate != 0 ? byDate : b.odometerKm.compareTo(a.odometerKm);
      });
    return result;
  }

  static DateTime? _periodStart(HistoryPeriod period, DateTime now) =>
      switch (period) {
        HistoryPeriod.all => null,
        HistoryPeriod.thisMonth => DateTime(now.year, now.month),
        HistoryPeriod.last3Months => DateTime(now.year, now.month - 2),
        HistoryPeriod.thisYear => DateTime(now.year),
      };

  /// إجمالي التكلفة لكل شهر، الأحدث أولاً.
  static List<MonthTotal> monthlyTotals(List<MaintenanceEntryEntity> entries) {
    final totals = <DateTime, double>{};
    final counts = <DateTime, int>{};
    for (final e in entries) {
      final key = DateTime(e.date.year, e.date.month);
      totals[key] = (totals[key] ?? 0) + e.cost;
      counts[key] = (counts[key] ?? 0) + 1;
    }
    final months = totals.keys.toList()..sort((a, b) => b.compareTo(a));
    return [
      for (final m in months)
        MonthTotal(month: m, total: totals[m]!, count: counts[m]!),
    ];
  }

  static double total(List<MaintenanceEntryEntity> entries) =>
      entries.fold<double>(0, (sum, e) => sum + e.cost);

  static double totalForMonth(
    List<MaintenanceEntryEntity> entries,
    DateTime month,
  ) =>
      total(
        entries
            .where((e) => e.date.year == month.year && e.date.month == month.month)
            .toList(),
      );

  /// آخر صيانة اتعملت (بالتاريخ ثم العداد).
  static MaintenanceEntryEntity? latest(List<MaintenanceEntryEntity> entries) {
    if (entries.isEmpty) return null;
    return filter(entries, now: dateOnly(DateTime.now())).first;
  }
}
