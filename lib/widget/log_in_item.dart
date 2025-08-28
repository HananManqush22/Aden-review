import 'package:aden_review/config/color.dart';
import 'package:aden_review/cubit/login_cubit/login_cubit.dart';
import 'package:aden_review/view/sing_in_page.dart';
import 'package:aden_review/widget/%20custom_text_filed.dart';
import 'package:aden_review/widget/custom_button.dart';
import 'package:aden_review/widget/line_item.dart';
import 'package:aden_review/widget/custom_text_button.dart';
import 'package:aden_review/widget/title_sing_log_in.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LogInItem extends StatelessWidget {
  const LogInItem({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> formKey = GlobalKey();
    AutovalidateMode autovalidateMode = AutovalidateMode.disabled;
    TextEditingController email = TextEditingController();
    TextEditingController pasword = TextEditingController();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.0.w),
      child: Form(
        key: formKey,
        autovalidateMode: autovalidateMode,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const TitleSingLogIn(
                title: 'تسجيل الدخول',
              ),
              CustomTextFiled(
                hint: 'الايميل',
                color: fillColor,
                onSave: (value) {
                  email.text = value!;
                },
              ),
              SizedBox(
                height: 10.h,
              ),
              CustomTextFiled(
                hint: 'كلمة السر',
                color: fillColor,
                onSave: (value) {
                  pasword.text = value!;
                },
              ),
              Padding(
                padding: EdgeInsets.only(left: 10.0.w, top: 5.h),
                child: CustomTextButton(
                  title: 'نسيت كلمة السر؟ ',
                  onTap: () async {
                    // await LoginCubit.get(context)
                    //     .forgetPassword(email: email.text);
                  },
                  fontWeight: FontWeight.w400,
                  color: lableColor,
                ),
              ),
              SizedBox(
                height: 10.h,
              ),
              CustomButton(
                isLoding: State is LogInLoding,
                title: 'دخول',
                onTap: () async {
                  if (formKey.currentState!.validate()) {
                    formKey.currentState!.save();

                    await LoginCubit.get(context).logInWithEmailAndPassword(
                        email: email.text,
                        password: pasword.text,
                        context: context);
                  } else {
                    autovalidateMode = AutovalidateMode.always;
                  }
                },
              ),
              Padding(
                padding: EdgeInsets.only(top: 7.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "لا تملك حساب؟ ",
                      textAlign: TextAlign.start,
                      style: TextStyle(
                          color: lableColor,
                          fontWeight: FontWeight.w400,
                          fontSize: 12),
                    ),
                    CustomTextButton(
                      title: 'سجل',
                      color: primaryColor,
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SingInPage(),
                            ));
                      },
                      fontSize: 12,
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 15.h,
              ),
              Row(
                children: [
                  const LineItem(),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 5.0.h),
                    child: const Text(
                      'التسجيل عبر',
                      textAlign: TextAlign.start,
                      style: TextStyle(
                          color: primaryColor,
                          fontWeight: FontWeight.w400,
                          fontSize: 15),
                    ),
                  ),
                  const LineItem(),
                ],
              ),
              SizedBox(
                height: 15.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
