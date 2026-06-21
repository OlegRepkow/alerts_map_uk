import 'package:alerts_map_uk/routes/config_routers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: '.env');
  runApp(const MyAppAlertsUk());
}

class MyAppAlertsUk extends StatelessWidget {
  const MyAppAlertsUk({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(routerConfig: configRouters);
  }
}
