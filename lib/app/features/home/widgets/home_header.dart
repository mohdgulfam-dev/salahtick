import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:salahtick/app/shared/widgets/app_heading.dart';
import 'package:salahtick/app/shared/widgets/buttons/app_icon_button.dart';
import 'package:salahtick/app/shared/widgets/buttons/app_location_button.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AppHeading(text: 'As-salāmu ‘alaykum'),
                AppLocationButton(text: 'Lucknow, India', onTap: () {}),
              ],
            ),
            Spacer(),
            AppIconButton(icon: LucideIcons.settings, onTap: () {}),
          ],
        ),
      ],
    );
  }
}
