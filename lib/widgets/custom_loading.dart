import 'package:flutter/material.dart';
import 'package:masarefe_app/widgets/custom_text.dart';

class CustomLoading extends StatelessWidget {
  const CustomLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomText(
            text: 'Please wait...',
            size: 32,
            family: 'InterBold',
          ),
          SizedBox(height: 12),
          CircularProgressIndicator(color: Colors.black),
        ],
      ),
    );
  }
}
