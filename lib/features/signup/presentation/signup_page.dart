import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:gamino/features/login/presentation/login_page.dart';
import 'package:gamino/features/shop/presentation/pages/shop_page.dart';
import 'package:gamino/features/signup/domain/user_registration_bloc.dart';
import 'package:gamino/main.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

// Convert SignupPage to a StatefulWidget
class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  _SignupPageState createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  // Create a GlobalKey to identify the Form
  final _formKey = GlobalKey<FormState>();

  // Create TextEditingControllers to retrieve the input values
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Dispose controllers when not needed to free up resources
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Function to handle form submission
  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      // If the form is valid, retrieve the values
      String email = _emailController.text;
      String password = _passwordController.text;

      context
          .read<UserRegistrationBloc>()
          .add(RegisterUser(email: email, password: password));
    }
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

  Route _createRouteForLogin() {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) =>
          const LoginPage(),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffDCE3FF),
      body: SingleChildScrollView(
        // To prevent overflow when keyboard appears
        child: Center(
          child: Column(
            children: [
              BlocConsumer<UserRegistrationBloc, UserRegistrationState>(
                listener: (context, state) {
                  if (state is RegistrationFailed) {
                    AnimatedSnackBar.material(
                            "ثبت نام شما با موفقیت همراه نبود",
                            type: AnimatedSnackBarType.error,
                            duration: Duration(seconds: 3),
                            mobileSnackBarPosition: MobileSnackBarPosition.top)
                        .show(context);
                  }
                  if (state is UserRegistered) {
                    AnimatedSnackBar.material("به گیمینو خوش آمدید!",
                            type: AnimatedSnackBarType.success,
                            duration: Duration(seconds: 3),
                            mobileSnackBarPosition:
                                MobileSnackBarPosition.bottom)
                        .show(context);

                    Navigator.of(context)
                        .pushReplacement(_createRouteForShop());
                  }
                },
                builder: (context, state) {
                  return Container();
                },
              ),
              SizedBox(
                height: 70,
              ),
              Image(
                image: AssetImage("assets/images/Logo2.png"),
                width: 80,
              ),
              SizedBox(
                height: 20,
              ),
              Image(
                image: AssetImage("assets/images/LoginIMG2.png"),
                width: 300,
              ),
              // Wrap input fields inside a Form widget
              Padding(
                padding: const EdgeInsets.fromLTRB(35.0, 50, 35, 16),
                child: Form(
                  key: _formKey, // Assign the GlobalKey to the Form
                  child: Column(
                    children: [
                      // Email InputField
                      Align(
                        alignment: Alignment.centerRight,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(0, 0, 20, 0),
                          child: Text(
                            "ایمیل",
                            style: TextStyle(
                                fontWeight: FontWeight.w500, fontSize: 18),
                          ),
                        ),
                      ),
                      SizedBox(height: 4),
                      TextFormField(
                        controller: _emailController, // Assign controller
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          fillColor: Colors.white,
                          focusColor: Colors.white,
                          filled: true,
                          hintText: 'email@example.com',
                          hintStyle:
                              TextStyle(color: Color(0xffC4C4C4), fontSize: 14),
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 20.0, vertical: 15.0),
                          enabledBorder: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(30.0), // Rounded corners
                            borderSide: BorderSide(
                              color: Colors.transparent, // Border color
                              width: 2.0, // Border width
                            ),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(30.0), // Rounded corners
                            borderSide: BorderSide(
                              color: Colors.red[700]!, // Border color
                              width: 1.0, // Border width
                            ),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(30.0), // Rounded corners
                            borderSide: BorderSide(
                              color: Colors.red[700]!, // Border color
                              width: 1.0, // Border width
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(30.0), // Rounded corners
                            borderSide: BorderSide(
                              color: Colors
                                  .blueAccent, // Border color when focused
                              width: 2.0,
                            ),
                          ),
                        ),
                        // Validator for email
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'لطفاً ایمیل خود را وارد کنید';
                          }
                          // Simple email regex
                          String pattern = r'^[^@]+@[^@]+\.[^@]+';
                          RegExp regex = RegExp(pattern);
                          if (!regex.hasMatch(value)) {
                            return 'لطفاً یک ایمیل معتبر وارد کنید';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 10),
                      // Password InputField
                      Align(
                        alignment: Alignment.centerRight,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(0, 0, 20, 0),
                          child: Text(
                            "رمزعبور",
                            style: TextStyle(
                                fontWeight: FontWeight.w500, fontSize: 18),
                          ),
                        ),
                      ),
                      SizedBox(height: 4),
                      TextFormField(
                        controller: _passwordController, // Assign controller
                        obscureText: true, // Hide the password
                        decoration: InputDecoration(
                          fillColor: Colors.white,
                          focusColor: Colors.white,
                          filled: true,
                          hintText: 'رمزعبور دلخواه حداقل ۵ کاراکتر',
                          hintStyle:
                              TextStyle(color: Color(0xffC4C4C4), fontSize: 14),
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 20.0, vertical: 15.0),
                          enabledBorder: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(30.0), // Rounded corners
                            borderSide: BorderSide(
                              color: Colors.transparent, // Border color
                              width: 2.0, // Border width
                            ),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(30.0), // Rounded corners
                            borderSide: BorderSide(
                              color: Colors.red[700]!, // Border color
                              width: 1.0, // Border width
                            ),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(30.0), // Rounded corners
                            borderSide: BorderSide(
                              color: Colors.red[700]!, // Border color
                              width: 1.0, // Border width
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(30.0), // Rounded corners
                            borderSide: BorderSide(
                              color: Colors
                                  .blueAccent, // Border color when focused
                              width: 2.0,
                            ),
                          ),
                        ),
                        // Validator for password
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'لطفاً رمز عبور خود را وارد کنید';
                          }
                          if (value.length < 5) {
                            return 'رمز عبور نمی‌تواند کمتر از ۵ کاراکتر باشد';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 40,
              ),
              ElevatedButton(
                onPressed: _submitForm, // Handle form submission
                style: ButtonStyle(
                  backgroundColor:
                      WidgetStatePropertyAll<Color>(Color(0xff0183FF)),
                  shape: WidgetStatePropertyAll<RoundedRectangleBorder>(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50.0),
                    ),
                  ),
                ),
                child: SizedBox(
                  width: 250,
                  height: 50,
                  child: Center(
                    child: BlocBuilder<UserRegistrationBloc,
                        UserRegistrationState>(
                      builder: (context, state) {
                        if (state is RegisteringUser) {
                          return LoadingAnimationWidget.staggeredDotsWave(
                            color: Colors.white,
                            size: 30,
                          );
                        }
                        return Text(
                          'ثبت نام',
                          style: TextStyle(
                              fontSize: 20,
                              color: Colors.white,
                              fontWeight: FontWeight.w600),
                        );
                      },
                    ),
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
              SizedBox(
                height: 20, // Add some space at the bottom
              ),
            ],
          ),
        ),
      ),
    );
  }
}
