import 'package:aden_review/cubit/singin_cubit/singin_cubit.dart';
import 'package:aden_review/view/log_in_page.dart';
import 'package:aden_review/widget/background_screen.dart';
import 'package:aden_review/widget/circle_avtar.dart';
import 'package:aden_review/widget/containar_singin_login.dart';
import 'package:aden_review/widget/sing_in_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SingInPage extends StatelessWidget {
  const SingInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SinginCubit(),
      child: BlocConsumer<SinginCubit, SinginState>(
        listener: (context, state) {
          if (state is SinginSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                content: Text(
                    'تم التسجيل بنجاح! الرجاء التحقق من بريدك الإلكتروني.')));

            Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const LogInPage(),
                ));
          } else if (state is SinginFiler) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.error)));
          }
        },
        builder: (context, state) {
          return Scaffold(
            body: SingleChildScrollView(
              child: SizedBox(
                height: MediaQuery.of(context).size.height,
                child: Stack(
                  children: [
                    const BackgroundScreen(),
                    CircleAvtar(
                      image: SinginCubit.get(context).imag,
                    ),
                    const ContainarSinginLogin(item: SingInItem()),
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
