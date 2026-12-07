/// بيشيل الوقت من التاريخ (بيفضل اليوم بس).
DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

/// عدد الأيام من [from] لحد [to] (سالب لو [to] قبل [from]).
/// بنحسب بالـ UTC علشان تغيير التوقيت الصيفي ما يبوّظش العدد.
int daysBetween(DateTime from, DateTime to) =>
    DateTime.utc(to.year, to.month, to.day)
        .difference(DateTime.utc(from.year, from.month, from.day))
        .inDays;

/// بيزوّد [months] شهر مع الحفاظ على اليوم (31 يناير + شهر = 28/29 فبراير).
DateTime addMonths(DateTime d, int months) {
  final total = d.month - 1 + months;
  final year = d.year + total ~/ 12;
  final month = total % 12 + 1;
  final lastDay = DateTime(year, month + 1, 0).day;
  return DateTime(year, month, d.day > lastDay ? lastDay : d.day);
}
