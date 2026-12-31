import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Text("This is  home Screen"),
            const SizedBox(height: 20),
            Text('fazr'),
            const SizedBox(height: 20),
            Text('duhur'),
            const SizedBox(height: 20),
            Text('asr'),
            const SizedBox(height: 20),
            Text('maghrib'),
            const SizedBox(height: 20),
            Text('Isha'),
          ],
        ),
      ),
    );
  }
}
