import 'package:aden_review/config/color.dart';
import 'package:flutter/material.dart';

class CustomTextFiled extends StatelessWidget {
  const CustomTextFiled({
    super.key,
    required this.hint,
    this.onSave,
    this.onChanged,
    required this.color,
  });
  final void Function(String)? onChanged;
  final String hint;
  final Color color;

  final void Function(String?)? onSave;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: onChanged,
      onSaved: onSave,
      validator: (value) {
        if (value?.isEmpty ?? true) {
          return ' Filed is required';
        } else {
          return null;
        }
      },
      cursorColor: primaryColor,
      keyboardType: TextInputType.name,
      decoration: InputDecoration(
          border: buildBorder(),
          filled: true,
          fillColor: color,
          enabledBorder: buildBorder(),
          focusedBorder: buildBorder(primaryColor.withOpacity(0.1)),
          hintText: hint,
          hintStyle: TextStyle(color: lableColor)),
    );
  }

  OutlineInputBorder buildBorder([color]) {
    return OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: BorderSide(color: color ?? primaryColor.withOpacity(0.0)));
  }
}
