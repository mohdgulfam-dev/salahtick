import 'package:material_ui/material_ui.dart';
import 'package:salahtick/app/core/utils/extension/datetime_extension.dart';
import 'package:salahtick/app/features/prayer_times/data/sources/prayer_times_source.dart';

final service = PrayerTimesSource();
final times = service.getPrayerTimes(latitude: 26.958732, longitude: 80.997326);

final String fajr = times.fajr.toLocal().formattedTime;
final String sunrise = times.sunrise.toLocal().formattedTime;
final String dhuhr = times.dhuhr.toLocal().formattedTime;
final String asr = times.asr.toLocal().formattedTime;
final String maghrib = times.maghrib.toLocal().formattedTime;
final String isha = times.isha.toLocal().formattedTime;

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("This is  home Screen"),
            const SizedBox(height: 20),
            Text(fajr),
            const SizedBox(height: 20),
            Text(sunrise),
            const SizedBox(height: 20),
            Text(dhuhr),
            const SizedBox(height: 20),
            Text(asr),
            const SizedBox(height: 20),
            Text(maghrib),
            const SizedBox(height: 20),
            Text(isha),
          ],
        ),
      ),
    );
  }
}
