import 'package:material_ui/material_ui.dart';
import 'package:salahtick/app/core/theme/app_theme.dart';
import 'package:salahtick/app/router/app_router.dart';



void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: appRouter,
    );
  }
}
