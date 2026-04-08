import 'package:animacoes_flutter/screens/login/login_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(AnimacoesFlutter());
}

/// Main
class AnimacoesFlutter extends StatelessWidget {
  const AnimacoesFlutter({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Animacoes Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: Colors.white),
      home: LoginScreen(),
    );
  }
}
