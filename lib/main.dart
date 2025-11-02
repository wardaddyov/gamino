import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:gamino/features/description/domain/color_cubit.dart';
import 'package:gamino/features/description/domain/image_cubit.dart';
import 'package:gamino/features/description/domain/image_icon_cubit.dart';
import 'package:gamino/features/description/presentation/description_page.dart';
import 'package:gamino/features/loading/loading_page.dart';
import 'package:gamino/features/login/domain/login_bloc.dart';
import 'package:gamino/features/login/presentation/login_page.dart';
import 'package:gamino/features/shop/presentation/pages/shop_page.dart';
import 'package:gamino/features/signup/domain/user_registration_bloc.dart';
import 'package:gamino/features/signup/presentation/signup_page.dart';
import 'package:gamino/features/welcome/presentation/welcome_page.dart';

void main() {
  runApp(MultiBlocProvider(
    providers: [
      BlocProvider(
        create: (context) => UserRegistrationBloc(),
      ),
      BlocProvider(
        create: (context) => LoginBloc(),
      ),
      BlocProvider(
        create: (context) => ImageCubit(),
      ),
      BlocProvider(
        create: (context) => ColorCubit(),
      ),
      BlocProvider(
        create: (context) => ImageIconCubit(),
      ),
    ],
    child: MaterialApp(
        localizationsDelegates: const [
          GlobalCupertinoLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale("fa", "IR"),
        ],
        debugShowCheckedModeBanner: false,
        locale: const Locale("fa", "IR"),
        theme: ThemeData(fontFamily: "YekanBakh"),
        home: LoadingPage()),
  ));
}
