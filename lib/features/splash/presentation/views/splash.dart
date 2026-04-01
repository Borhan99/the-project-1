import 'package:flutter/material.dart';

import 'package:the_project/features/onboarding/presentation/views/onboarding.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    Future.delayed(Duration(microseconds: 30), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => MedicalOnboarding()),
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        
        height: 844,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/Background1.png"),
            fit: BoxFit.none,
          ),
        ),

        child: Center(child: Image.asset("assets/images/Logo.png")),
      ),
    );
  }
}
