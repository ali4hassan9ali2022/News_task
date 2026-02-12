import 'package:flutter/material.dart';
import 'package:news/Core/utils/app_assets.dart';
import 'package:news/Features/Home/home_view.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    buildNavigatorToHome();
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.sizeOf(context);
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 70),
        child: Column(
          children: [
            SizedBox(height: size.height * 0.35),
            Image.asset(AppAssets.imagesLogo, fit: BoxFit.fill),
            SizedBox(height: size.height * 0.16),
            Image.asset(AppAssets.darkSplash),
          ],
        ),
      ),
    );
  }

  buildNavigatorToHome() {
    Future.delayed(Duration(seconds: 1), () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => HomeView()),
      );
    });
  }
}
