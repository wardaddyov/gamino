import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gamino/features/description/domain/image_cubit.dart';
import 'package:gamino/features/description/presentation/description_page.dart';
import 'package:gamino/features/login/domain/login_bloc.dart';
import 'package:gamino/features/login/presentation/login_page.dart';

class ShopPage extends StatelessWidget {
  const ShopPage({super.key});

  Route _createRouteForLogin() {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => LoginPage(),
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
      backgroundColor: Color(0xffE1E8EA),
      body: Center(
        child: Stack(
          children: [
            // Your main content
            Center(
              child: Column(
                children: [
                  Container(
                    height: 150,
                    child: Stack(
                      children: [
                        Positioned(
                          top: 30,
                          left: 5,
                          right: 0,
                          child: Align(
                            alignment: Alignment.topCenter,
                            child: Image(
                              image: AssetImage("assets/images/Logo.png"),
                              width: 200,
                            ),
                          ),
                        ),
                        Positioned(
                          top: 125,
                          left: 0,
                          right: 0,
                          child: Align(
                            alignment: Alignment.center,
                            child: Text(
                              "فروشگاه",
                              style: TextStyle(
                                  fontWeight: FontWeight.w900, fontSize: 18),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20.0, 0, 20, 0),
                      child: GridView.count(
                        shrinkWrap: true,
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 60,
                        children: [
                          ItemCard(
                            imagePath: "assets/images/TV.png",
                            name: "دسته بازی XBOX",
                            price: "500,000",
                          ),
                          ItemCard(
                            imagePath: "assets/images/Controller.png",
                            name: "دسته بازی XBOX",
                            price: "500,000",
                          ),
                          ItemCard(
                            imagePath: "assets/images/SmartWatch.png",
                            name: "دسته بازی XBOX",
                            price: "500,000",
                          ),
                          ItemCard(
                            imagePath: "assets/images/Mobile.png",
                            name: "دسته بازی XBOX",
                            price: "500,000",
                          ),
                          ItemCard(
                            imagePath: "assets/images/Controller.png",
                            name: "دسته بازی XBOX",
                            price: "500,000",
                          ),
                          ItemCard(
                            imagePath: "assets/images/SmartWatch.png",
                            name: "دسته بازی XBOX",
                            price: "500,000",
                          ),
                          ItemCard(
                            imagePath: "assets/images/TV.png",
                            name: "دسته بازی XBOX",
                            price: "500,000",
                          ),
                          ItemCard(
                            imagePath: "assets/images/Controller.png",
                            name: "دسته بازی XBOX",
                            price: "500,000",
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
            //Positioned button at top left
            Positioned(
              top: 30, // Adjust based on your design
              left: -15,
              child: ElevatedButton(
                onPressed: () {
                  context.read<LoginBloc>().add(LogOutUser());
                  Navigator.of(context).pushReplacement(_createRouteForLogin());
                },
                style: ButtonStyle(
                  elevation: WidgetStatePropertyAll(1),
                  backgroundColor:
                      WidgetStatePropertyAll<Color>(Color(0xffB9D1D7)),
                  shape: WidgetStatePropertyAll<RoundedRectangleBorder>(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(10.0),
                        bottomRight: Radius.circular(10.0),
                      ),
                    ),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                  child: Row(
                    children: [
                      Text(
                        'خروج',
                        style: TextStyle(
                            fontSize: 14,
                            color: Color(0x99141414),
                            fontWeight: FontWeight.w600),
                      ),
                      SizedBox(
                        width: 7,
                      ),
                      Image(
                        image: AssetImage(
                            "assets/images/solar_logout-2-outline.png"),
                        width: 18,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ItemCard extends StatelessWidget {
  final String imagePath;
  final String price;
  final String name;

  const ItemCard({
    required this.imagePath,
    required this.price,
    required this.name,
    super.key,
  });

  Route _createRouteForDescription() {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) =>
          DescriptionPage(),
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
    return Padding(
      padding: const EdgeInsets.fromLTRB(8.0, 8, 8, 8),
      child: GestureDetector(
        onTap: () {
          context.read<ImageCubit>().setInitialState(imagePath);
          Navigator.of(context).push(_createRouteForDescription());
        },
        child: Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(5),
            boxShadow: [
              BoxShadow(
                color: Colors.grey[400]!,
                blurRadius: 5.0,
                offset: Offset(0, 3),
              ),
            ],
          ),
          // Image
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                top: -60,
                left: 0,
                right: 0,
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Image(
                      image: AssetImage(imagePath),
                      width: 120,
                    ),
                  ),
                ),
              ),
              Center(
                child: Column(
                  children: [
                    SizedBox(
                      height: 57,
                    ),
                    // Name
                    Text(
                      name,
                      style: TextStyle(
                        fontSize: 18,
                        fontStyle: FontStyle.normal,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    // Price
                    Container(
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Text(
                            price,
                            style: TextStyle(
                              fontStyle: FontStyle.normal,
                              fontWeight: FontWeight.w900,
                              fontSize: 20.0, // Adjust font size if needed
                              color: Color(0xFF989898),
                            ),
                            textAlign: TextAlign.center,
                          ),
                          Positioned(
                            top: 22,
                            left: 0,
                            right: 0,
                            child: Align(
                              alignment: Alignment.center,
                              child: Text(
                                "تومان",
                                style: TextStyle(
                                  fontStyle: FontStyle.normal,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 12.0, // Adjust font size if needed
                                  color: Color(0xFF989898),
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
