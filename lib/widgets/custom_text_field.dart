import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String? title;
  final Function(String) onChanged;
  final String? hintText;
  final bool autoFocus;
  final VoidCallback onSubmitted;
  final TextInputType textInputType;
  final TextEditingController? controller;
  final bool? obscureText;
  final String? Function(String?)? validator;
  final FocusNode? focusNode;
  final int? maxLines;
  final int? minLines;
  final String? initialValue;
  final Color? focusBorderColor;
  final Color? cursorColor;
  final int? maxLength;
  final IconData? icon;
  final TextStyle? style;
  final TextStyle? hintStyle;
  final Widget? suffix;
  const CustomTextField({
    super.key,
    this.title,
    required this.onChanged,
    this.hintText,
    required this.autoFocus,
    required this.onSubmitted,
    required this.textInputType,
    this.controller,
    this.obscureText,
    this.validator,
    this.focusNode,
    this.minLines,
    this.maxLines,
    this.initialValue,
    this.focusBorderColor,
    this.cursorColor,
    this.maxLength,
    this.icon,
    this.style,
    this.hintStyle,
    this.suffix,
  });


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0),
      child: TextFormField(
        focusNode: focusNode,
        controller: controller,
        textInputAction: TextInputAction.go,
        onFieldSubmitted: (val) => onSubmitted(),
        obscureText: obscureText ?? false,
        validator: validator,
        minLines: minLines,
        cursorColor: cursorColor,
        onChanged: (val) => onChanged(val),
        autocorrect: false,
        initialValue: initialValue,
        enableSuggestions: true,
        maxLines: maxLines,
        autofocus: autoFocus,
        maxLength: maxLength,
        keyboardType: textInputType,
        textCapitalization: TextCapitalization.none,
        style: style,
        keyboardAppearance: Theme.of(context).brightness,
        decoration: InputDecoration(
          hintText: hintText,
          labelText: title,
          hintStyle: hintStyle,
          border: InputBorder.none,
          suffixIcon: suffix,
          prefixIcon: icon != null? Icon(
            icon,
          ) : null,
          errorStyle: const TextStyle(color: Colors.red, fontSize: 14, height: 1),
          contentPadding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
        ),
      ),
    );
  }
}
