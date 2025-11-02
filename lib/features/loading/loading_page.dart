import 'package:flutter/material.dart';
import 'package:gamino/features/description/presentation/description_page.dart';
import 'package:gamino/features/login/presentation/login_page.dart';
import 'package:gamino/features/shop/presentation/pages/shop_page.dart';
import 'package:gamino/features/signup/presentation/signup_page.dart';
import 'package:gamino/features/welcome/presentation/welcome_page.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoadingPage extends StatefulWidget {
  const LoadingPage({super.key});

  @override
  State<LoadingPage> createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> {
  // Define your route creation methods here
  Route _createRouteForLogin() {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) =>
          const LoginPage(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(0.0, 1.0);
        const end = Offset.zero;
        const curve = Curves.easeIn;

        var tween =
            Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

        return SlideTransition(
          position: animation.drive(tween),
          child: child,
        );
      },
    );
  }

  Route _createRouteForWelcome() {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) =>
          const WelcomePage(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(0.0, 1.0);
        const end = Offset.zero;
        const curve = Curves.ease;

        var tween =
            Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

        return SlideTransition(
          position: animation.drive(tween),
          child: child,
        );
      },
    );
  }

  Route _createRouteForShop() {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => const ShopPage(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(0.0, 1.0);
        const end = Offset.zero;
        const curve = Curves.ease;

        var tween =
            Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

        return SlideTransition(
          position: animation.drive(tween),
          child: child,
        );
      },
    );
  }

  Future warmUp() async {
    // This silly function is needed to remove jank from the first run screen transition...
    await Future.delayed(Duration(seconds: 1));
    print('Running warmUp()');
    // If not using Firebase, you'll have to add some other delay here!
    // Otherwise, you will get errors below for trying to push new screens
    // while the first one is still building.

    if (mounted) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => LoginPage()));
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => WelcomePage()));
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => SignupPage()));
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => ShopPage()));
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => DescriptionPage()));
      // Navigator.push(
      //     context,
      //     MaterialPageRoute(
      //         builder: (context) => LoadingPage())); // Shows a spinner

      await Future.delayed(Duration(milliseconds: 1000));

      if (mounted) {
        Navigator.popUntil(context, (route) => route.isFirst);
      }
    }
  }

  @override
  void initState() {
    super.initState();
    // warmUp();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    try {
      // // Define Android options if necessary
      // AndroidOptions _getAndroidOptions() => const AndroidOptions(
      //       encryptedSharedPreferences: true,
      //     );
      //
      // final storage =
      //     FlutterSecureStorage(aOptions: _getAndroidOptions()); // Read values

      final SharedPreferences prefs = await SharedPreferences.getInstance();

      // // await storage.delete(key: "HAS_SIGNED_UP");
      // String? isLoggedIn = await storage.read(key: "IS_LOGGED_IN");
      // String? hasSignedUp = await storage.read(key: "HAS_SIGNED_UP");

      final bool? isLoggedIn = prefs.getBool('IS_LOGGED_IN');
      final bool? hasSignedUp = prefs.getBool('HAS_SIGNED_UP');

      // Simulate a delay if needed
      await Future.delayed(const Duration(seconds: 2));

      // Check if the widget is still mounted before navigating
      if (!mounted) return;

      if (isLoggedIn == null) {
        if (hasSignedUp == null) {
          Navigator.of(context).pushReplacement(_createRouteForWelcome());
        } else {
          Navigator.of(context).pushReplacement(_createRouteForLogin());
        }
      } else {
        Navigator.of(context).pushReplacement(_createRouteForShop());
      }
    } catch (e) {
      // Handle any errors here, such as showing an error dialog
      print('Error checking login status: $e');
      // Optionally, navigate to an error page or show a dialog
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffe2e7ff),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/Logo2.png",
              width: 150,
            ),
            LoadingAnimationWidget.staggeredDotsWave(
              color: Colors.blue,
              size: 30,
            ),
          ],
        ),
      ),
    );
  }
}
