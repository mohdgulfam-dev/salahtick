import 'package:material_ui/material_ui.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class AppNavigationBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  const AppNavigationBar({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: selectedIndex,
      onTap: onDestinationSelected,
      items: [
        BottomNavigationBarItem(icon: Icon(LucideIcons.house), label: "Home"),
        BottomNavigationBarItem(
          icon: Icon(LucideIcons.chartNoAxesColumnIncreasing),
          label: "History",
        ),
        BottomNavigationBarItem(
          icon: Icon(LucideIcons.compass),
          label: "Qibla",
        ),
      ],
    );
  }
}
