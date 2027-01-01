enum PrayerTimeType { fajr, sunrise, dhuhr, asr, maghrib, isha }

class PrayerModel {
  const PrayerModel({
    required this.prayerType,
    required this.prayerTime,
    required this.isNotificationEnabled,
    required this.isCompleted,
    required this.isNextPrayer,
  });

  final PrayerTimeType prayerType;
  final DateTime prayerTime;
  final bool isNotificationEnabled;
  final bool isCompleted;
  final bool isNextPrayer;
}
