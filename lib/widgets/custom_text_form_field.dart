import 'package:flutter/material.dart';
import 'package:masarefe_app/enums/text_field_type_enum.dart';
import 'package:masarefe_app/utils/string_validation.dart';

class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField({
    super.key,
    this.hint,
    this.isPassword = false,
    required this.controller,
    required this.textFieldType,
  });

  final String? hint;
  final bool isPassword;
  final TextEditingController controller;
  final TextFieldTypeEnum textFieldType;

  @override
  State<CustomTextFormField> createState() =>
      _CustomTextFieldState();
}

class _CustomTextFieldState
    extends State<CustomTextFormField> {
  bool isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black,
            offset: Offset(5, 5),
          ),
        ],
      ),
      child: TextFormField(
        controller: widget.controller,
        validator: (value) {
          if (value!.isEmpty) {
            return 'This field is empty';
          } else if (widget.textFieldType ==
                  TextFieldTypeEnum.email &&
              !StringValidation().isValidEmail(value)) {
            return 'Please enter a valid email';
          } else if (widget.textFieldType ==
                  TextFieldTypeEnum.password &&
              !StringValidation().isValidPassword(value)) {
            return 'Must be 8–20 characters long and include at least one uppercase letter, one lowercase letter, one number, and one special character';
          } else if (widget.textFieldType ==
                  TextFieldTypeEnum.fullName &&
              !StringValidation().isValidFullName(value)) {
            return 'Name must contain at least 3 letters and no numbers';
          }
          return null;
        },
        obscureText:
            widget.isPassword && !isPasswordVisible,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          contentPadding: EdgeInsets.symmetric(
            vertical: 16,
            horizontal: 16,
          ),
          hintText: widget.hint,
          hintStyle: TextStyle(
            color: Color(0xff777777),
            fontSize: 18,
            fontFamily: 'Inter',
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.zero),
            borderSide: BorderSide(color: Colors.black),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.zero),
            borderSide: BorderSide(color: Colors.black),
          ),
          suffixIcon: widget.isPassword
              ? IconButton(
                  onPressed: () {
                    setState(() {
                      isPasswordVisible =
                          !isPasswordVisible;
                    });
                  },
                  icon: Icon(
                    isPasswordVisible
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                )
              : null,
        ),
      ),
    );
  }
}
