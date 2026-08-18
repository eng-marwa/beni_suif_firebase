import 'package:flutter/material.dart';

import 'widgets/login_form.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Center(child: Column(children: [LoginForm()]))),
    );
  }
}
