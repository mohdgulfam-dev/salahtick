import 'package:material_ui/material_ui.dart';
import 'package:salahtick/app/core/theme/theme.dart';
import 'package:salahtick/app/core/utils/extension/context_extension.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NextPrayerCard extends StatelessWidget {
  const NextPrayerCard({
    super.key,
    required this.iconPath,
    required this.nextPrayer,
    required this.timeRemaining,
    required this.date,
    required this.hijriDate,
  });
  final String iconPath;
  final String nextPrayer;
  final String timeRemaining;
  final String date;
  final String hijriDate;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: AppRadius.card,
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.primary, AppColors.primaryDark],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            SvgPicture.asset(iconPath, width: 48, height: 48),

            const SizedBox(width: AppSpacing.md),

            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Next Prayer',
                    style: context.textTheme.bodySmall!.copyWith(
                      color: context.colorScheme.onPrimary,
                    ),
                  ),
                  Text(
                    nextPrayer,
                    style: context.textTheme.headlineMedium!.copyWith(
                      color: context.colorScheme.onPrimary,
                    ),
                  ),
                  Text(
                    'in $timeRemaining min',
                    style: context.textTheme.bodyLarge!.copyWith(
                      fontWeight: FontWeight.w600,
                      color: context.colorScheme.onPrimary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.sm),

            Container(
              width: 1,
              height: 40,
              color: context.colorScheme.onPrimary.withValues(alpha: 0.25),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    date,
                    textAlign: TextAlign.right,
                    style: context.textTheme.bodyMedium!.copyWith(
                      color: context.colorScheme.onPrimary,
                    ),
                  ),
                  Text(
                    hijriDate,
                    textAlign: TextAlign.right,
                    style: context.textTheme.bodyMedium!.copyWith(
                      color: context.colorScheme.onPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
