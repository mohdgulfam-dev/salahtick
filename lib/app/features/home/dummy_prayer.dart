import 'package:salahtick/app/features/home/models/prayer_model.dart';

final List<PrayerModel> dummyPrayers = [
  PrayerModel(
    prayerType: PrayerTimeType.fajr,
    prayerTime: DateTime(2027, 1, 1, 5, 4),
    isNotificationEnabled: true,
    isCompleted: true,
    isNextPrayer: false,
  ),
  PrayerModel(
    prayerType: PrayerTimeType.dhuhr,
    prayerTime: DateTime(2027, 1, 1, 12, 5),
    isNotificationEnabled: false,
    isCompleted: true,
    isNextPrayer: false,
  ),
  PrayerModel(
    prayerType: PrayerTimeType.asr,
    prayerTime: DateTime(2027, 1, 1, 15, 28),
    isNotificationEnabled: true,
    isCompleted: true,
    isNextPrayer: false,
  ),
  PrayerModel(
    prayerType: PrayerTimeType.maghrib,
    prayerTime: DateTime(2027, 1, 1, 17, 44),
    isNotificationEnabled: true,
    isCompleted: false,
    isNextPrayer: true,
  ),
  PrayerModel(
    prayerType: PrayerTimeType.isha,
    prayerTime: DateTime(2027, 1, 1, 19, 6),
    isNotificationEnabled: false,
    isCompleted: false,
    isNextPrayer: false,
  ),
];
