import 'package:aden_review/config/color.dart';
import 'package:aden_review/cubit/singin_cubit/singin_cubit.dart';
import 'package:aden_review/widget/%20custom_text_filed.dart';
import 'package:aden_review/widget/custom_button.dart';
import 'package:aden_review/widget/title_sing_log_in.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SingInItem extends StatelessWidget {
  const SingInItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> formKey = GlobalKey();
    AutovalidateMode autovalidateMode = AutovalidateMode.disabled;
    TextEditingController userName = TextEditingController();
    TextEditingController email = TextEditingController();
    TextEditingController pasword = TextEditingController();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.0.w),
      child: Form(
        key: formKey,
        autovalidateMode: autovalidateMode,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const TitleSingLogIn(
                title: 'انشاء حساب',
              ),
              SizedBox(
                height: 5.h,
              ),
              Padding(
                padding: EdgeInsets.only(top: 6.h, right: 10.w),
                child: Text(
                  'اسم المستخدم',
                  style: TextStyle(color: lableColor),
                ),
              ),
              CustomTextFiled(
                hint: '',
                color: fillColor,
                onSave: (value) {
                  userName.text = value!;
                },
              ),
              Padding(
                padding: EdgeInsets.only(
                  top: 6.h,
                  right: 10.w,
                ),
                child: Text(
                  ' الايميل',
                  style: TextStyle(color: lableColor),
                ),
              ),
              CustomTextFiled(
                hint: '',
                color: fillColor,
                onSave: (value) {
                  email.text = value!;
                },
              ),
              Padding(
                padding: EdgeInsets.only(
                  top: 6.h,
                  right: 10.w,
                ),
                child: Text(
                  ' كلمة السر',
                  style: TextStyle(color: lableColor),
                ),
              ),
              CustomTextFiled(
                hint: '',
                color: fillColor,
                onSave: (value) {
                  pasword.text = value!;
                },
              ),
              SizedBox(
                height: 15.h,
              ),
              CustomButton(
                isLoding: State is SinginLoding,
                title: 'انشاء',
                onTap: () async {
                  if (formKey.currentState!.validate()) {
                    formKey.currentState!.save();
                    await SinginCubit.get(context).signUp(
                        context: context,
                        email: email.text,
                        password: pasword.text,
                        userName: userName.text);
                  } else {
                    autovalidateMode = AutovalidateMode.always;
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
