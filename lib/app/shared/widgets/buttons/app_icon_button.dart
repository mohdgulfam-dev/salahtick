import 'package:material_ui/material_ui.dart';
import 'package:salahtick/app/core/theme/app_colors.dart';
import 'package:salahtick/app/core/theme/app_radii.dart';

class AppIconButton extends StatelessWidget {
  const AppIconButton({super.key, required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      icon: Icon(icon),
      style: IconButton.styleFrom(
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.textPrimary,
        padding: const EdgeInsets.all(8),
        shape: RoundedRectangleBorder(borderRadius: AppRadius.button),
      ),
    );
  }
}
