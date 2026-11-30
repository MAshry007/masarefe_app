import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:masarefe_app/cubits/register_screen_cubit/register_cubit.dart';
import 'package:masarefe_app/cubits/register_screen_cubit/register_states.dart';
import 'package:masarefe_app/screens/home_screen.dart';
import 'package:masarefe_app/widgets/custom_loading.dart';
import 'package:masarefe_app/widgets/custom_text_container.dart';
import 'package:masarefe_app/widgets/custom_text.dart';
import 'package:masarefe_app/widgets/register_screen_body.dart';
import 'package:masarefe_app/utils/show_snack_bar.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  static String id = 'RegisterScreen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // body: Column(children: [CustomAppBar()]),
      body: BlocConsumer<RegisterCubit, RegisterStates>(
        listener: (context, state) {
          if (state is RegisterSuccessState) {
            Navigator.pushNamedAndRemoveUntil(
              context,
              HomeScreen.id,
              (route) => false,
            );
            ShowSnackBar().showSnackBar(context, 'Success');
          } else if (state is RegisterFailureState) {
            ShowSnackBar().showSnackBar(
              context,
              state.errMessage,
            );
          }
        },
        builder: (context, state) {
          if (state is RegisterLoadingState) {
            return CustomLoading();
          }
          return Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 60,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: 'JOIN THE',
                  size: 50,
                  family: 'Montserrat',
                ),
                Transform.translate(
                  offset: Offset(0, -10),
                  child: CustomTextContainer(),
                ),
                Expanded(child: RegisterScreenBody()),
              ],
            ),
          );
        },
      ),
    );
  }
}
