import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// import 'package:kla_klok_game/bet.dart';
// import 'package:kla_klok_game/playpage.dart';
import 'package:kla_klok_game/homepage.dart';
// import 'package:kla_klok_game/test.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Force landscape mode only
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);

  runApp(MyApp());
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}
