import 'package:animacoes_flutter/screens/home/home_screen.dart';
import 'package:animacoes_flutter/screens/login/widgets/form_container.dart';
import 'package:animacoes_flutter/screens/login/widgets/signup_button.dart';
import 'package:animacoes_flutter/screens/login/widgets/login_stagger_animation.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with SingleTickerProviderStateMixin {
  late AnimationController _animationContoller;

  @override
  void initState() {
    _animationContoller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );

    _animationContoller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => HomeScreen()),
        );
      }
    });

    super.initState();
  }

  @override
  void dispose() {
    _animationContoller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color: Colors.black,
          image: DecorationImage(
            image: AssetImage('assets/images/mountain.png'),
            fit: .cover,
            opacity: 0.4,
          ),
        ),
        child: ListView(
          padding: .zero,
          children: [
            Stack(
              alignment: AlignmentGeometry.bottomCenter,
              children: [
                Column(
                  children: [
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(vertical: 70),
                      child: Icon(Icons.check, size: 150, color: Colors.white),
                    ),
                    FormContainer(),
                    Padding(padding: .only(top: 200), child: SignUpButton()),
                  ],
                ),
                LoginStaggerAnimation(controller: _animationContoller),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
