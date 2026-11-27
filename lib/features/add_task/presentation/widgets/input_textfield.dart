import 'package:flutter/material.dart';

class InputTextfield extends StatelessWidget {
  final int? minLines;
  final int? maxLines;
  final String? hintText;
  final TextEditingController? controller;
  const InputTextfield({
    super.key,
    this.minLines,
    this.maxLines,
    this.hintText,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      minLines: minLines,
      maxLines: maxLines ?? 1,
      style: TextStyle(fontSize: 15),
      decoration: InputDecoration(
        hintStyle: TextStyle(fontSize: 15),
        hintText: hintText!,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
