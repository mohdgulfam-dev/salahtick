import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:salahtick/app/core/theme/theme.dart';
import 'package:salahtick/app/core/utils/extension/context_extension.dart';
import 'package:salahtick/app/features/home/models/prayer_model.dart';
import 'package:salahtick/app/core/utils/extension/datetime_extension.dart';

class PrayerTile extends StatelessWidget {
  const PrayerTile({
    super.key,
    required this.prayerType,
    required this.prayerTime,

    required this.isNotificationEnabled,
    required this.isCompleted,
    required this.isNextPrayer,
    required this.onCompletedChanged,
    required this.onNotificationPressed,
  });

  final PrayerTimeType prayerType;
  final DateTime prayerTime;

  final bool isNotificationEnabled;
  final bool isCompleted;
  final bool isNextPrayer;
  final ValueChanged<bool?> onCompletedChanged;
  final VoidCallback onNotificationPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isNextPrayer ? AppColors.surfaceVariant : Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: 0,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              prayerType.name,
              style: context.textTheme.bodyLarge!.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              prayerTime.formattedTime,
              style: context.textTheme.bodyMedium!.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          IconButton(
            onPressed: onNotificationPressed,
            iconSize: 20,
            color: isNotificationEnabled
                ? AppColors.primary
                : AppColors.textSecondary,
            icon: Icon(
              isNotificationEnabled ? LucideIcons.bell : LucideIcons.bellOff,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Checkbox(
            value: isCompleted,
            onChanged: onCompletedChanged,
            activeColor: AppColors.primary,
            checkColor: AppColors.surface,
            side: BorderSide(
              color: isCompleted ? AppColors.primary : AppColors.textSecondary,
              width: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
