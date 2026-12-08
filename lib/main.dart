import 'package:flutter/material.dart';
import 'package:gift_list_app/Model/user_model.dart';
import 'package:gift_list_app/Veiw/splash_screen.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main()async{

  WidgetsFlutterBinding.ensureInitialized();
 
  await Hive.initFlutter();

  Hive.registerAdapter(UserModelAdapter());


  await Hive.openBox<UserModel>('userBox');


  runApp(GiftListApp());
}

class GiftListApp extends StatelessWidget {
  const GiftListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:Splashscreen(),
    );
  }
}