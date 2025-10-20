import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_satya_test_code/app.dart';
import 'package:flutter_satya_test_code/di/injection.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  await configureDependencies();
  runApp(MyApp());
}
