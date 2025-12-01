import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learning/Screens/details_screen.dart';
import 'package:learning/Screens/home_screen.dart';
import 'package:learning/Screens/log_in.dart';
import 'package:learning/Screens/main_screen.dart';
import 'package:learning/Screens/search_screen.dart';
import 'package:learning/Screens/sign_up.dart';
import 'package:learning/Screens/user_screen.dart';
import 'package:learning/controller/cubit/movies_cubit.dart';
import 'package:learning/controller/cubit/user_cubit.dart';
import 'package:learning/providers/counter_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  runApp(
    EasyLocalization(
      supportedLocales: [Locale('en', 'US'), Locale('ar', 'EG')],
      path: 'Lang', // <-- change the path of the translation files
      fallbackLocale: Locale('en', 'US'),
      child: ChangeNotifierProvider(
        create: (context) => CounterProvider(),
        child: MyApp(prefs: prefs),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, this.prefs});
  final SharedPreferences? prefs;
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => MoviesCubit()),
        BlocProvider(create: (context) => UserCubit()),
      ],

      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        theme: ThemeData(
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            border: OutlineInputBorder(),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.blue),
            ),
          ),
        ),
        initialRoute:
            prefs!.getString('AccessToken') == null ||
                prefs!.getString('AccessToken')!.isEmpty
            ? LogIn.routeName
            : MainScreen.routeName,
        routes: {
          DetailsScreen.routeName: (context) => DetailsScreen(),
          MainScreen.routeName: (context) => MainScreen(),
          UserScreen.routeName: (context) => UserScreen(),
          LogIn.routeName: (context) => LogIn(),
          SignUp.routeName: (context) => SignUp(),
          Homescreen.routeName: (context) => Homescreen(),
          SearchScreen.routeName: (context) => SearchScreen(),
        },
      ),
    );
  }
}
