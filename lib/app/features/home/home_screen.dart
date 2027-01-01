import 'package:flutter/foundation.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:salahtick/app/features/home/widgets/daily_prayer_card/daily_prayers_card.dart';
import 'package:salahtick/app/features/home/widgets/home_header.dart';
import 'package:salahtick/app/core/theme/theme.dart';
import 'package:salahtick/app/features/home/widgets/next_prayer_card.dart';
import 'package:salahtick/app/core/constants/prayer_icons.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppSpacing.screenPadding,
      child: SingleChildScrollView(
        child: Column(
          children: [
            const HomeHeader(),
            const SizedBox(width: AppSpacing.lg),
            const NextPrayerCard(
              iconPath: PrayerIcons.isha,
              nextPrayer: 'Maghrib',
              timeRemaining: '30',
              date: '31 December',
              hijriDate: 'hijriDate',
            ),
            const SizedBox(height: AppSpacing.lg),
            const DailyPrayersCard(),
          ],
        ),
      ),
    );
  }
}
