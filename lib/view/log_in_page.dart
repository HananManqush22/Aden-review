import 'package:aden_review/cubit/login_cubit/login_cubit.dart';
import 'package:aden_review/view/home_page.dart';
import 'package:aden_review/widget/background_screen.dart';
import 'package:aden_review/widget/containar_singin_login.dart';
import 'package:aden_review/widget/log_in_item.dart';
import 'package:aden_review/widget/snack_bar_messe.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LogInPage extends StatelessWidget {
  const LogInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(),
      child: BlocConsumer<LoginCubit, LoginState>(
        listener: (context, state) async {
          if (state is LogInSuccess) {
            showSnackBar('تم تسجيل الدخول بنجاح!', context);
            Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const HomePage(),
                ));
          } else if (state is LogInFiler) {
            showSnackBar('${state.error}', context);
          }
        },
        builder: (context, state) {
          return Scaffold(
            body: SingleChildScrollView(
              child: SizedBox(
                height: MediaQuery.of(context).size.height,
                child: const Stack(
                  children: [
                    BackgroundScreen(),
                    ContainarSinginLogin(
                      item: LogInItem(),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
