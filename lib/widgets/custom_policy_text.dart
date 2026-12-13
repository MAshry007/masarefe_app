import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:masarefe_app/cubits/register_screen_cubit/register_cubit.dart';
import 'package:masarefe_app/cubits/register_screen_cubit/register_states.dart';

class CustomPolicyText extends StatelessWidget {
  const CustomPolicyText({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RegisterCubit, RegisterStates>(
      builder: (context, state) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Transform.translate(
              offset: Offset(0, 0),
              child: Transform.scale(
                scale: 1.7,
                child: Checkbox(
                  fillColor: WidgetStateProperty.all(
                    Colors.white,
                  ),
                  side: WidgetStateBorderSide.resolveWith((
                    Set<WidgetState> states,
                  ) {
                    return const BorderSide(
                      color: Colors.black,
                      width: 1.5,
                    );
                  }),
                  checkColor: Colors.black,
                  activeColor: Colors.white,
                  materialTapTargetSize:
                      MaterialTapTargetSize.shrinkWrap,
                  visualDensity: VisualDensity.compact,
                  value: context
                      .read<RegisterCubit>()
                      .isChecked,
                  onChanged: (bool? checkBoxValue) {
                    context
                        .read<RegisterCubit>()
                        .checkPolicy(checkBoxValue!);
                  },
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
              ),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'I AGREE TO THE',
                          style: TextStyle(
                            fontSize: 12,
                            fontFamily: 'Inter',
                          ),
                        ),
                        WidgetSpan(
                          child: SizedBox(width: 5),
                        ),
                        TextSpan(
                          text: 'TERMS OF PROTOCOL',
                          style: TextStyle(
                            fontSize: 12,
                            fontFamily: 'InterBold',
                            decoration:
                                TextDecoration.underline,
                          ),
                        ),
                        WidgetSpan(
                          child: SizedBox(width: 5),
                        ),
                        TextSpan(
                          text: 'AND',
                          style: TextStyle(
                            fontSize: 12,
                            fontFamily: 'Inter',
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'ACKNOWLEDGE THE',
                          style: TextStyle(
                            fontSize: 12,
                            fontFamily: 'Inter',
                          ),
                        ),
                        WidgetSpan(
                          child: SizedBox(width: 5),
                        ),
                        TextSpan(
                          text: 'DATA PRIVACY ACT',
                          style: TextStyle(
                            fontSize: 12,
                            fontFamily: 'InterBold',
                            decoration:
                                TextDecoration.underline,
                          ),
                        ),
                        TextSpan(
                          text: '.',
                          style: TextStyle(
                            fontSize: 12,
                            fontFamily: 'Inter',
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
