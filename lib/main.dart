import 'package:flutter/material.dart';
import 'package:flutter_bolasoftmuda_mini/helpers/notification_helper.dart';
import 'package:flutter_bolasoftmuda_mini/screens/login_screen.dart';
import 'package:provider/provider.dart';
import 'providers/app_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationHelper.init();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppProvider()),
      ],
      child: const BolasoftApp(),
    ),
  );
}

class BolasoftApp extends StatelessWidget {
  const BolasoftApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bolasoft Muda Mini',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green, 
      ),
      home: const LoginScreen(),
    );
  }
}