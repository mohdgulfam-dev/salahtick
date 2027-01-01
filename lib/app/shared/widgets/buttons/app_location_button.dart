import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:salahtick/app/core/theme/app_colors.dart';
import 'package:salahtick/app/core/utils/extension/context_extension.dart';
import 'package:salahtick/app/core/theme/app_spacing.dart';

class AppLocationButton extends StatelessWidget {
  const AppLocationButton({super.key, required this.text, required this.onTap});
  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(LucideIcons.mapPin, color: AppColors.primary, size: 18),
              const SizedBox(width: AppSpacing.xs),
              Flexible(
                child: Text(
                  text,
                  style: context.textTheme.bodyMedium,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Icon(LucideIcons.chevronRight, color: AppColors.primary, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}
