import 'package:flutter/material.dart';
import 'app.dart';
import 'services/rewards_service.dart';
import 'services/storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storage = await StorageService.init();
  final appState = AppState(storage);
  runApp(LogicGamesApp(appState: appState));
}
