import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:masarefe_app/cubits/register_screen_cubit/register_states.dart';

class RegisterCubit extends Cubit<RegisterStates> {
  // RegisterCubit(super.initialState);
  RegisterCubit() : super(RegisterInitialState());

  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool isChecked = false;

  void checkPolicy(bool checkValue) {
    isChecked = checkValue;
    emit(PolicyCheckState());
  }

  Future<void> registerUser() async {
    emit(RegisterLoadingState());
    try {
      UserCredential userCredential = await FirebaseAuth
          .instance
          .createUserWithEmailAndPassword(
            email: emailController.text,
            password: passwordController.text,
          );

      if (userCredential.user != null) {
        await userCredential.user!.updateDisplayName(
          fullNameController.text,
        );
      }
      emit(RegisterSuccessState());
    } on FirebaseException catch (e) {
      emit(RegisterFailureState(errMessage: e.message!));
    } catch (e) {
      emit(
        RegisterFailureState(
          errMessage:
              'Something went wrogn, please try again later',
        ),
      );
    }
  }

  void dispose() {
    fullNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
  }
}
