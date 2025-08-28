import 'package:aden_review/config/color.dart';
import 'package:aden_review/cubit/splace_cubit/splace_cubit.dart';
import 'package:aden_review/cubit/observer_block.dart';
import 'package:aden_review/firebase_options.dart';
import 'package:aden_review/view/splace_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = SimpleObserverBloc();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (_, child) {
          return BlocProvider(
              create: (context) => SplaceCubit(),
              child: BlocConsumer<SplaceCubit, SplaceState>(
                listener: (context, state) {},
                builder: (context, state) {
                  return MaterialApp(
                    supportedLocales: const [Locale('ar')],
                    localizationsDelegates: const [
                      GlobalWidgetsLocalizations.delegate,
                      GlobalMaterialLocalizations.delegate,
                      GlobalCupertinoLocalizations.delegate,
                    ],
                    debugShowCheckedModeBanner: false,
                    theme: ThemeData(
                      scaffoldBackgroundColor: backGroundColor,
                    ),
                    home: const SplacePage(),
                  );
                },
              ));
        });
  }
}
