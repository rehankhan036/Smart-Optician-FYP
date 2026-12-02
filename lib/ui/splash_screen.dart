import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smart_optician/common_function/nav_functions.dart';
import 'package:smart_optician/firebase/fire_store/fetch_shop_data.dart';

import '../platform/startup_services.dart';
import 'authentication_screen/login_screen.dart';
import 'home_screen/home_screen.dart';

class SplashScreen extends StatefulWidget {
  final bool skipStartupEffects;

  const SplashScreen({Key? key, this.skipStartupEffects = false})
      : super(key: key);

  @override
  _SplashScreeState createState() => _SplashScreeState();
}

class _SplashScreeState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    if (!widget.skipStartupEffects) {
      searchData = [];
      FetchShopData().fetchData();
      listenForStartupMessages(context);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        moveToLoginScreen(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SafeArea(
        child: Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        width: size.width,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (!widget.skipStartupEffects)
              Container(
                  child: Image.network(
                      'https://www.animatedimages.org/data/media/51/animated-glasses-image-0002.gif')),
            SizedBox(
              height: size.height * 0.03,
            ),
            Container(
              padding: EdgeInsets.only(left: size.width * 0.08),
              width: size.width,
              alignment: Alignment.center,
              child: AnimatedTextKit(
                animatedTexts: [
                  TypewriterAnimatedText(
                    'Smart Optician',
                    textStyle: GoogleFonts.courgette(
                        letterSpacing: 1,
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                        fontSize: size.width * 0.09),
                    speed: const Duration(milliseconds: 150),
                  ),
                ],
                totalRepeatCount: 1,
                pause: const Duration(milliseconds: 600),
                displayFullTextOnTap: false,
                stopPauseOnTap: false,
              ),
            ),
            SizedBox(
              height: size.height * 0.04,
            ),
          ],
        ),
      ),
    ));
  }

  moveToLoginScreen(BuildContext context) {
    try {
      Future.delayed(const Duration(seconds: 4), () {
        if (!mounted) return;
        if (widget.skipStartupEffects) {
          screenPushRep(context, const LoginScreen());
        } else if (FirebaseAuth.instance.currentUser?.uid == null) {
          FetchShopData().fetchData();
          screenPushRep(context, LoginScreen());
        } else {
          screenPushRep(context, HomeScreen());
        }
      });
    } catch (e) {
      print(e.toString());
    }
  }
}
