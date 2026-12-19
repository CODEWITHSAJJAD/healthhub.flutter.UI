import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/features/auth/widgets/splash_content.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SplashContent());
  }
}
