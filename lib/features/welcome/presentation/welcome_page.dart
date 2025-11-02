import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gamino/features/login/presentation/login_page.dart';
import 'package:gamino/features/signup/presentation/signup_page.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffe2e7ff),
      body: Column(
        children: [
          SizedBox(
            height: 54,
          ),
          Image(
            image: AssetImage("assets/images/MainIMG2.png"),
            width: 340,
            fit: BoxFit.cover,
          ),
          Image(
            image: AssetImage("assets/images/Logo2.png"),
            width: 80,
          ),
          SizedBox(
            height: 30,
          ),
          Text(
            "فروشگاه گیمینو",
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 27),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(40, 10, 40, 0),
            child: Text(
              "فروشگاه تخصصی لوازم بازی های رایانه‌ای و کنسول بازی",
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 18,
                  color: Color(0xff676767)),
            ),
          ),
          SizedBox(
            height: 40,
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pushReplacement(_createRouteForSignUp());
            },
            style: ButtonStyle(
              backgroundColor: WidgetStatePropertyAll<Color>(Color(0xff0183FF)),
              shape: WidgetStatePropertyAll<RoundedRectangleBorder>(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50.0),
                ),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(70.0, 15, 70, 15),
              child: Text(
                'ایجاد حساب کاربری',
                style: TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.w600),
              ),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pushReplacement(_createRouteForLogin());
            },
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero, // Removes default padding
              minimumSize: Size(0, 0), // Removes minimum size constraints
              tapTargetSize:
                  MaterialTapTargetSize.shrinkWrap, // Shrinks tap target
              alignment: Alignment.center, // Centers the text
            ),
            child: Text(
              'قبلا‌ ثبت نام کرده ام',
              style: TextStyle(
                decoration: TextDecoration.underline, // Adds underline
                fontSize: 16,
                color: Color(0xff8A8A8A), // Optional: Change text color
              ),
            ),
          ),
        ],
      ),
    );
  }

  Route _createRouteForSignUp() {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) =>
          const SignupPage(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(0.0, 1.0);
        const end = Offset.zero;
        const curve = Curves.fastLinearToSlowEaseIn;

        var tween =
            Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

        return SlideTransition(
          position: animation.drive(tween),
          child: child,
        );
      },
    );
  }

  Route _createRouteForLogin() {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) =>
          const LoginPage(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(0.0, 1.0);
        const end = Offset.zero;
        const curve = Curves.fastLinearToSlowEaseIn;

        var tween =
            Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

        return SlideTransition(
          position: animation.drive(tween),
          child: child,
        );
      },
    );
  }
}
