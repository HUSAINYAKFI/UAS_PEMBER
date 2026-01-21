import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/providers/vegetable_provider.dart';
import 'presentation/screens/home_screen.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => VegetableProvider(),
      child: const HomeScreen(),
    );
  }
}