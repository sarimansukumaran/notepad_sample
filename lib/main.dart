import 'package:flutter/material.dart';
import 'package:notepad_sample/controller/homepage_controller.dart';
import 'package:notepad_sample/homePage/homepage.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HomepageController.initdb();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => HomepageController()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Homepage());
  }
}
