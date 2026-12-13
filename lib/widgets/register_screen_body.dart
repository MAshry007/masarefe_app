import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:masarefe_app/cubits/register_screen_cubit/register_cubit.dart';
import 'package:masarefe_app/enums/text_field_type_enum.dart';
import 'package:masarefe_app/screens/login_screen.dart';
import 'package:masarefe_app/utils/show_snack_bar.dart';
import 'package:masarefe_app/widgets/custom_button.dart';
import 'package:masarefe_app/widgets/custom_picture_container.dart';
import 'package:masarefe_app/widgets/custom_policy_text.dart';
import 'package:masarefe_app/widgets/custom_text.dart';
import 'package:masarefe_app/widgets/custom_text_form_field.dart';

class RegisterScreenBody extends StatefulWidget {
  const RegisterScreenBody({super.key});

  @override
  State<RegisterScreenBody> createState() =>
      _RegisterScreenBodyState();
}

class _RegisterScreenBodyState
    extends State<RegisterScreenBody> {
  GlobalKey<FormState> formKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        physics: BouncingScrollPhysics(),
        children: [
          SizedBox(height: 24),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: 'PROFILE PICTURE',
                size: 14,
                weight: FontWeight.w900,
                family: 'InterBold',
              ),
              SizedBox(height: 5),
              CustomPictureContainer(
                color: Colors.white,
                height: 135,
                width: 135,
                icon: Icon(Icons.add, size: 40),
                boxShadow: [
                  BoxShadow(offset: Offset(5, 5)),
                ],
              ),
              SizedBox(height: 24),
              CustomText(
                text: 'FULL NAME',
                size: 14,
                weight: FontWeight.w900,
                family: 'InterBold',
              ),
              SizedBox(height: 2),
              CustomTextFormField(
                textFieldType: TextFieldTypeEnum.fullName,
                controller: context
                    .read<RegisterCubit>()
                    .fullNameController,
                // onChanged: (data) {
                //   fullName = data;
                // },
                hint: 'ENTER NAME',
              ),
              SizedBox(height: 16),
              CustomText(
                text: 'E-MAIL',

                size: 14,
                weight: FontWeight.w900,
                family: 'InterBold',
              ),
              SizedBox(height: 2),
              CustomTextFormField(
                controller: context
                    .read<RegisterCubit>()
                    .emailController,
                textFieldType: TextFieldTypeEnum.email,
                hint: 'user@example.com',
              ),
              SizedBox(height: 16),
              CustomText(
                text: 'PASSWORD',
                size: 14,
                weight: FontWeight.w900,
                family: 'InterBold',
              ),
              SizedBox(height: 2),
              CustomTextFormField(
                controller: context
                    .read<RegisterCubit>()
                    .passwordController,
                textFieldType: TextFieldTypeEnum.password,
                hint: '••••••••',
                isPassword: true,
              ),
              SizedBox(height: 24),
              CustomPolicyText(),
              SizedBox(height: 48),
              CustomButton(
                buttonColor: Colors.black,
                height: 60,
                width: double.infinity,
                buttonText: 'CREATE ACCOUNT',
                buttonTextColor: Colors.white,
                buttonTextSize: 20,
                icon: Icon(
                  Icons.arrow_forward,
                  color: Colors.white,
                  size: 28,
                ),
                onTap: () async {
                  if (formKey.currentState!.validate() &&
                      context
                          .read<RegisterCubit>()
                          .isChecked) {
                    context
                        .read<RegisterCubit>()
                        .registerUser();
                  } else if (!context
                      .read<RegisterCubit>()
                      .isChecked) {
                    ShowSnackBar().showSnackBar(
                      context,
                      'Please check policy of agreement',
                    );
                  }
                },
              ),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'ALREADY HAVE AN ACCOUNT?',
                          style: TextStyle(
                            fontSize: 16,
                            fontFamily: 'InterBold',
                          ),
                        ),
                        WidgetSpan(
                          child: SizedBox(width: 5),
                        ),
                        TextSpan(
                          text: 'LOGIN',
                          style: TextStyle(
                            fontSize: 16,
                            fontFamily: 'InterBold',
                            decoration:
                                TextDecoration.underline,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.pushNamedAndRemoveUntil(
                                context,
                                LoginScreen.id,
                                (route) => false,
                              );
                            },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
