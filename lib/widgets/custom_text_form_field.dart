import 'package:flutter/material.dart';
import 'package:masarefe_app/enums/text_field_type_enum.dart';
import 'package:masarefe_app/utils/string_validation.dart';
import 'package:masarefe_app/widgets/custom_text.dart';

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
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          left: 5,
          right: -5,
          top: 5,
          height: 60,
          child: Container(color: Colors.black),
        ),

        TextFormField(
          controller: widget.controller,

          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'This field is empty';
            } else if (widget.textFieldType ==
                    TextFieldTypeEnum.email &&
                !StringValidation().isValidEmail(value)) {
              return 'Please enter a valid email';
            } else if (widget.textFieldType ==
                    TextFieldTypeEnum.password &&
                !StringValidation().isValidPassword(
                  value,
                )) {
              return 'Password must contain at least 8 characters, uppercase, lowercase, number and special character';
            } else if (widget.textFieldType ==
                    TextFieldTypeEnum.fullName &&
                !StringValidation().isValidFullName(
                  value,
                )) {
              return 'Name must contain at least 3 letters and no numbers';
            }

            return null;
          },

          obscureText:
              widget.isPassword && !isPasswordVisible,

          errorBuilder: (context, errorText) {
            return Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Transform.translate(
                offset: Offset(-10, 0),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  color: Colors.red.shade900,
                  child: CustomText(
                    text: errorText,
                    size: 16,
                  ),
                ),
              ),
            );
          },

          decoration: InputDecoration(
            errorMaxLines: 3,

            errorStyle: const TextStyle(
              color: Colors.white,
              fontSize: 14,
            ),

            filled: true,
            fillColor: Colors.white,

            contentPadding: const EdgeInsets.symmetric(
              vertical: 16,
              horizontal: 16,
            ),

            hintText: widget.hint,

            hintStyle: const TextStyle(
              color: Color(0xff777777),
              fontSize: 18,
              fontFamily: 'Inter',
            ),

            border: const OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.zero),
              borderSide: BorderSide(color: Colors.black),
            ),

            enabledBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.zero),
              borderSide: BorderSide(color: Colors.black),
            ),

            focusedBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.zero),
              borderSide: BorderSide(color: Colors.black),
            ),

            errorBorder: OutlineInputBorder(
              borderRadius: const BorderRadius.all(
                Radius.zero,
              ),
              borderSide: BorderSide(
                color: Colors.red.shade900,
              ),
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
      ],
    );
  }
}
