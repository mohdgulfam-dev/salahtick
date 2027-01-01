import 'package:adhan_dart/adhan_dart.dart';

class PrayerTimesSource {
  PrayerTimes getPrayerTimes({
    required double latitude,
    required double longitude,
  }) {
    final coordinates = Coordinates(latitude, longitude);
    final params = CalculationMethodParameters.muslimWorldLeague();
    params.madhab = Madhab.hanafi;
    return PrayerTimes(
      date: DateTime.now(),
      coordinates: coordinates,
      calculationParameters: params,
    );
  }
}
