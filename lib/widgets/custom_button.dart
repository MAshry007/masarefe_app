import 'package:flutter/material.dart';
import 'package:masarefe_app/widgets/custom_text.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.buttonColor,
    required this.height,
    required this.width,
    this.onTap,
    required this.buttonText,
    this.icon,
    this.buttonTextColor,
    this.buttonTextSize,
    this.borderColor,
  });

  final Color buttonColor;
  final double height;
  final double width;
  final void Function()? onTap;
  final String buttonText;
  final Widget? icon;
  final Color? buttonTextColor;
  final double? buttonTextSize;
  final Color? borderColor;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: buttonColor,
          border: Border.all(
            color: borderColor ?? Colors.transparent,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black,
              offset: Offset(5, 5),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomText(
              text: buttonText,
              color: buttonTextColor,
              size: buttonTextSize,
              family: 'InterBold',
            ),
            SizedBox(width: 10),
            if (icon != null) ...[
              SizedBox(width: 10),
              icon!,
            ],
          ],
        ),
      ),
    );
  }
}

class ActionButton extends StatefulWidget {
  final String label;
  final Color color;
  final bool isOutlined;

  // 1. Default unnamed constructor
  const ActionButton({
    super.key,
    required this.label,
    this.color = Colors.blue,
    this.isOutlined = false,
  });

  // 2. Named constructor for a danger/delete variant
  const ActionButton.danger({super.key})
    : color = Colors.red,
      label = 'Delete',
      isOutlined = false;

  // 3. Named constructor for a secondary outlined variant
  const ActionButton.secondary({
    super.key,
    required this.label,
  }) : color = Colors.grey,
       isOutlined = true;

  @override
  State<ActionButton> createState() => _ActionButtonState();
}

class _ActionButtonState extends State<ActionButton> {
  int _tapCount = 0;

  @override
  Widget build(BuildContext context) {
    // Access constructor values using `widget.`
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: widget.isOutlined
            ? Colors.transparent
            : widget.color,
        side: widget.isOutlined
            ? BorderSide(color: widget.color)
            : null,
      ),
      onPressed: () => setState(() => _tapCount++),
      child: Text('${widget.label} ($_tapCount)'),
    );
  }
}
