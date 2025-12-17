import 'package:app_test/core/storage/subscription_storage.dart';
import 'package:flutter/material.dart';
import 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SubscriptionStorage.init();
  runApp(const MyApp());
}
