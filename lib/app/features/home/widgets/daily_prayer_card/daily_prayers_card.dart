import 'package:material_ui/material_ui.dart';
import 'package:salahtick/app/core/theme/theme.dart';
import 'package:salahtick/app/features/home/dummy_prayer.dart';
import 'package:salahtick/app/features/home/widgets/daily_prayer_card/prayer_tile.dart';

class DailyPrayersCard extends StatelessWidget {
  const DailyPrayersCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ...dummyPrayers.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              return Column(
                children: [
                  PrayerTile(
                    prayerType: item.prayerType,
                    prayerTime: item.prayerTime,
                    isNotificationEnabled: item.isNotificationEnabled,
                    isCompleted: item.isCompleted,
                    isNextPrayer: item.isNextPrayer,
                    onCompletedChanged: (value) {},
                    onNotificationPressed: () {},
                  ),
                  if (!item.isNextPrayer &&
                      (index == dummyPrayers.length - 1 ||
                          !dummyPrayers[index + 1].isNextPrayer))
                    Divider(height: 0, thickness: 0.5, color: AppColors.border),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }
}
