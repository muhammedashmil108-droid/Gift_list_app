import 'package:flutter/material.dart';
import 'package:gift_list_app/Model/user_model.dart';
import 'package:gift_list_app/Model/gift_model.dart';
import 'package:gift_list_app/Veiw/splash_screen.dart';
import 'package:gift_list_app/Service/notification_service.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  // Register Adapters
  Hive.registerAdapter(UserModelAdapter());
  Hive.registerAdapter(GiftModelAdapter());

  // Open Hive Boxes
  await Hive.openBox<UserModel>('userBox');
  await Hive.openBox<GiftModel>('giftBox');

  // Initialize Notifications
  await NotificationService.initialize();

  runApp(const GiftListApp());
}

class GiftListApp extends StatelessWidget {
  const GiftListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Splashscreen(),
    );
  }
}