import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:masarefe_app/cubits/login_screen_cubit/login_cubit.dart';
import 'package:masarefe_app/enums/text_field_type_enum.dart';
import 'package:masarefe_app/screens/register_screen.dart';
import 'package:masarefe_app/widgets/custom_button.dart';
import 'package:masarefe_app/widgets/custom_text.dart';
import 'package:masarefe_app/widgets/custom_text_form_field.dart';

class LoginScreenBody extends StatefulWidget {
  const LoginScreenBody({super.key});

  @override
  State<LoginScreenBody> createState() =>
      _LoginScreenBodyState();
}

class _LoginScreenBodyState extends State<LoginScreenBody> {
  final TextEditingController emailController =
      TextEditingController();
  final TextEditingController passwordController =
      TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: ListView(
        physics: BouncingScrollPhysics(),
        children: [
          CustomText(
            text: 'E-MAIL',
            size: 14,
            weight: FontWeight.w900,
            family: 'InterBold',
          ),
          SizedBox(height: 2),
          CustomTextFormField(
            textFieldType: TextFieldTypeEnum.email,
            hint: 'user@example.com',
            controller: context
                .read<LoginCubit>()
                .emailController,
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
            textFieldType: TextFieldTypeEnum.password,
            controller: context
                .read<LoginCubit>()
                .passwordController,
            hint: '••••••••',
            isPassword: true,
          ),
          SizedBox(height: 38),
          Center(
            child: CustomButton(
              onTap: () {
                if (formKey.currentState!.validate()) {
                  context.read<LoginCubit>().loginUser();
                }
              },
              buttonColor: Colors.black,
              height: 70,
              width: double.infinity,
              buttonText: 'LOGIN',
              buttonTextColor: Colors.white,
              buttonTextSize: 24,
            ),
          ),
          SizedBox(height: 38),
          Center(
            child: CustomText(
              text: 'FORGOT PASSWORD?',
              size: 14,
              family: 'InterBold',
            ),
          ),
          SizedBox(height: 38),
          Center(
            child: CustomButton(
              buttonColor: Colors.black,
              height: 150,
              width: double.infinity,
              buttonText: 'DATA VIZ',
              buttonTextColor: Colors.white,
              buttonTextSize: 32,
            ),
          ),
          SizedBox(height: 38),
          Center(
            child: CustomButton(
              buttonColor: Colors.white,
              height: 50,
              width: double.infinity,
              buttonText: 'NEW HERE? REGISTER',
              buttonTextColor: Colors.black,
              buttonTextSize: 14,
              borderColor: Colors.black,
              onTap: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  RegisterScreen.id,
                  (route) => false,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
