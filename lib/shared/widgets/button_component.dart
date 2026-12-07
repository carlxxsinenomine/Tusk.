import 'package:flutter/material.dart';

class ButtonComponent extends StatelessWidget {
  final String buttonLabel;
  final String? buttonDesc;
  final VoidCallback onTap;
  final Color? textColor;
  final Color? buttonColor;
  const ButtonComponent({
    super.key,
    required this.buttonLabel,
    this.buttonDesc,
    required this.onTap,

    this.textColor,
    this.buttonColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(28),
          onTap: onTap,
          child: Ink(
            decoration: BoxDecoration(
              color: buttonColor ?? Colors.black,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: Colors.black),
            ),
            height: 56,
            width: double.infinity,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "$buttonLabel",
                  style: TextStyle(
                    color: textColor ?? Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
        if(buttonDesc != null)
          const SizedBox(height: 14),
        if(buttonDesc != null)
          Text(
            "$buttonDesc",
            style: TextStyle(fontSize: 11, color: Colors.black),
          ),
        const SizedBox(height: 14),
      ],
    );
  }
}
