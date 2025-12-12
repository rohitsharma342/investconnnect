import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'controllers/data_controller.dart';
import 'controllers/navigation_controller.dart';
import 'screens/splash_screen.dart';
import 'utils/theme.dart';

void main() {
  runApp(const InvestConnectApp());
}

class InvestConnectApp extends StatelessWidget {
  const InvestConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => DataController()),
        ChangeNotifierProvider(create: (_) => NavigationController()),
      ],
      child: MaterialApp(
        title: 'InvestConnect',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const SplashScreen(),
      ),
    );
  }
}