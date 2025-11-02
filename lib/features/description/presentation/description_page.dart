import 'dart:math';

import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gamino/features/description/domain/color_cubit.dart';
import 'package:gamino/features/description/domain/image_cubit.dart';
import 'package:gamino/features/description/domain/image_icon_cubit.dart';
import 'package:gamino/features/description/presentation/description.dart';
import 'package:gamino/features/login/domain/login_bloc.dart';
import 'package:gamino/features/login/presentation/login_page.dart';
import 'package:gamino/features/shop/presentation/pages/shop_page.dart';

class DescriptionPage extends StatelessWidget {
  DescriptionPage({super.key});

  var lorem =
      "لورم ایپسوم متن ساختگی با تولید سادگی نامفهوم از صنعت چاپ، و با استفاده از طراحان گرافیک است، چاپگرها و متون بلکه روزنامه و مجله در ستون و سطرآنچنان که لازم است، و برای شرایط فعلی تکنولوژی مورد نیاز، و کاربردهای متنوع با هدف بهبود ابزارهای کاربردی می باشد، کتابهای زیادی در شصت و سه درصد گذشته حال و آینده، شناخت فراوان جامعه و متخصصان را می طلبد، تا با نرم افزارها شناخت بیشتری را برای طراحان رایانه ای علی الخصوص طراحان خلاقی، و فرهنگ پیشرو در زبان فارسی ایجاد کرد، در این صورت می توان امید داشت که تمام و دشواری موجود در ارائه راهکارها، و شرایط سخت تایپ به پایان رسد و زمان مورد نیاز شامل حروفچینی دستاوردهای اصلی، و جوابگوی سوالات پیوسته اهل دنیای موجود طراحی اساسا مورد استفاده قرار گیرد.";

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
    final selectedImagePath = context.watch<ImageCubit>().state;
    return Scaffold(
      backgroundColor: Color(0xffE1E8EA),
      body: SingleChildScrollView(
        physics: NeverScrollableScrollPhysics(),
        child: Center(
          child: Stack(
            children: [
              // Your main content
              Center(
                child: Column(
                  children: [
                    //Heading
                    Container(
                      height: 90,
                      child: Stack(
                        children: [
                          Positioned(
                            top: 50,
                            left: 5,
                            right: 30,
                            child: Align(
                                alignment: Alignment.centerRight,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Color(0xff0183FF),
                                    borderRadius: BorderRadius.circular(30),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Color(0x4D0183FF),
                                        blurRadius: 20.0,
                                      ),
                                    ],
                                  ),
                                  child: Padding(
                                    padding:
                                        const EdgeInsets.fromLTRB(20, 5, 20, 5),
                                    child: Text(
                                      "دسته بازی",
                                      style: TextStyle(
                                          color: Colors.white, fontSize: 18),
                                    ),
                                  ),
                                )),
                          ),
                        ],
                      ),
                    ),
                    // Title And Pricing Section
                    Text(
                      "دسته بازی مخصوص XBOX",
                      style:
                          TextStyle(fontSize: 30, fontWeight: FontWeight.w900),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          "500,000",
                          style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.w900,
                              color: Color(0xff989898)),
                        ),
                        SizedBox(
                          width: 3,
                        ),
                        Text(
                          "تومان",
                          style: TextStyle(
                              color: Color(0xff989898),
                              fontSize: 14,
                              fontWeight: FontWeight.w900),
                        ),
                        SizedBox(
                          width: 40,
                        )
                      ],
                    ),
                    // Images section
                    Container(
                      height: 320,
                      width: 400,
                      child: Stack(
                        children: [
                          Positioned(
                            top: -60,
                            left: 100,
                            child: Image(
                              image: AssetImage(
                                selectedImagePath,
                              ),
                            ),
                          ),
                          Positioned(
                              top: 100,
                              left: 35,
                              child: Align(
                                alignment: Alignment.center,
                                child: Column(
                                  children: [
                                    IconButton(
                                        onPressed: () async {
                                          int currentIndex = context
                                              .read<ImageIconCubit>()
                                              .state;
                                          await context
                                              .read<ImageCubit>()
                                              .feedNextImage(selectedImagePath);
                                          context
                                              .read<ImageIconCubit>()
                                              .setIndex(--currentIndex);
                                        },
                                        icon: Icon(
                                          Icons.keyboard_arrow_up,
                                          color: Color(0xff989898),
                                        )),
                                    SelectedImageIconContainer(
                                      index: 0,
                                    ),
                                    SelectedImageIconContainer(
                                      index: 1,
                                    ),
                                    SelectedImageIconContainer(
                                      index: 2,
                                    ),
                                    IconButton(
                                        onPressed: () async {
                                          int currentIndex = context
                                              .read<ImageIconCubit>()
                                              .state;
                                          await context
                                              .read<ImageCubit>()
                                              .feedNextImage(selectedImagePath);
                                          context
                                              .read<ImageIconCubit>()
                                              .setIndex(++currentIndex);
                                        },
                                        icon: Icon(
                                          Icons.keyboard_arrow_down,
                                          color: Color(0xff989898),
                                        )),
                                  ],
                                ),
                              )),
                        ],
                      ),
                    ),
                    FadingExpandableTextContainer(
                        title: "توضیحات", text: lorem),

                    // Color Selection
                    Row(
                      children: [
                        SizedBox(
                          width: 40,
                        ),
                        Text(
                          "انتخاب رنگ",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w600),
                        ),
                        SizedBox(
                          width: 30,
                        ),
                        ColorContainer(
                          color: Colors.white,
                        ),
                        ColorContainer(color: Colors.blue),
                        ColorContainer(color: Colors.yellow),
                        ColorContainer(color: Colors.black)
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ElevatedButton(
                        onPressed: () {
                          AnimatedSnackBar.material(
                                  "محصول به سبد خرید شما اضافه شد",
                                  type: AnimatedSnackBarType.success,
                                  duration: Duration(seconds: 3),
                                  mobileSnackBarPosition:
                                      MobileSnackBarPosition.top)
                              .show(context);
                        },
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(60.0, 12, 60, 12),
                          child: Text(
                            "افزودن به سبد خرید",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w500),
                          ),
                        ),
                        style: ButtonStyle(
                            backgroundColor:
                                WidgetStatePropertyAll(Colors.blue)),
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
                    Navigator.popUntil(context, (route) => route.isFirst);
                    Navigator.of(context)
                        .pushReplacement(_createRouteForLogin());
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
      ),
    );
  }
}

class SelectedImageIconContainer extends StatelessWidget {
  final int index;
  const SelectedImageIconContainer({
    super.key,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    var color = Colors.white;
    var selectedIconIndex = context.watch<ImageIconCubit>().state;

    if (index == selectedIconIndex) {
      color = Color(0xff0183FF);
    }

    return Padding(
      padding: const EdgeInsets.all(2.0),
      child: Container(
        width: 10,
        height: 10,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.grey[400]!,
              blurRadius: 5.0,
              offset: Offset(0, 3),
            ),
          ],
        ),
      ),
    );
  }
}

class ColorContainer extends StatelessWidget {
  final Color color;
  ColorContainer({
    super.key,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    var width = 30.0;
    var height = 30.0;
    var selectedColor = context.watch<ColorCubit>().state;
    if (selectedColor == color) {
      width = 40;
      height = 40;
    }
    return IconButton(
      onPressed: () {
        context.read<ColorCubit>().setActiveColor(color);
      },
      icon: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
          boxShadow: [
            BoxShadow(
              color: Colors.grey[400]!,
              blurRadius: 5.0,
              offset: Offset(0, 3),
            ),
          ],
        ),
      ),
    );
  }
}
