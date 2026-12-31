import 'package:material_ui/material_ui.dart';

class AppHeading extends StatelessWidget {
  const AppHeading({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(text, style: Theme.of(context).textTheme.headlineMedium);
  }
}
