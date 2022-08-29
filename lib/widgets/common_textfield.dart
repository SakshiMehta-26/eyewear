import 'package:flutter/material.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class CommonTextField extends StatelessWidget {
   final String hintText;
   final TextEditingController controller;
   final int? maxLine;
   final int? textLength;


  CommonTextField(
      {required this.hintText, required this.controller, this.maxLine, this.textLength});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      cursorColor: black4A48,
      style: TextStyle(
          color: black4A48,
          fontSize: 14,
          fontFamily: poppinsMediumFont
      ),
      maxLines: maxLine ?? 1,
      maxLength: textLength,
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: BorderSide(color: whiteD9D9,width: 1)
        ),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5),
            borderSide: BorderSide(color: whiteD9D9,width: 1)
        ),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5),
            borderSide: BorderSide(color: whiteD9D9,width: 1)
        ),
        isDense: true,
        hintText:hintText,
        hintStyle: TextStyle(
          color: greyA2A7,
          fontSize: 14,
          fontFamily: poppinsMediumFont
        ),
      ),
    );
  }
}
