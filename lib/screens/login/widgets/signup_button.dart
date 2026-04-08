import 'package:flutter/material.dart';

class SignUpButton extends StatelessWidget {
  const SignUpButton({super.key});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {},
      child: Text(
        'Não possui uma conta? Cadastre-se aqui',
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.w300, letterSpacing: 0.5),
      ),
    );
  }
}
