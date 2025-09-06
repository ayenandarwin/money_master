import 'package:flutter/material.dart';

class CustomTextForm extends StatelessWidget {
  final String? title;
  final String? label;
  final String? hint;
  final FocusNode? focusNode;
  final TextEditingController? tec;
  final bool? isEnable;
  final Function(String)? onChanged;
  final String? errorTxt;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final int? maxLines;
  final bool obscure;
  final bool isRequired;
  final bool readOnly;
  final Widget? suffix;
  final Widget? suffixIcon;
  final AutovalidateMode? autovalidateMode;
  final int? maxLength;
  final BorderRadius? borderRadius;
  final bool filled;

  const CustomTextForm({
    this.title,
    this.label,
    this.hint,
    this.tec,
    this.focusNode,
    this.isEnable,
    this.onChanged,
    this.errorTxt,
    this.keyboardType,
    this.validator,
    this.maxLines,
    this.obscure = false,
    this.isRequired = true,
    this.readOnly = false,
    this.suffix,
    this.suffixIcon,
    this.autovalidateMode,
    this.maxLength,
    this.borderRadius,
    this.filled = false,
    super.key,
    TextEditingController? controller,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 3.0),
              child: RichText(
                text: TextSpan(
                    text: title,
                    style: const TextStyle(
                      color: Colors.black87,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                    children: [if (isRequired) const TextSpan(text: " *", style: TextStyle(color: Colors.red))]),
              ),
            ),
        SizedBox(height: 5,),
          TextFormField(
            validator: validator,
            focusNode: focusNode,
            obscureText: obscure,
            onChanged: onChanged,
            controller: tec,
            enabled: isEnable,
            readOnly: readOnly,
            keyboardType: keyboardType,
            maxLines: maxLines,
            maxLength: maxLength,
            autovalidateMode: autovalidateMode,
            decoration: InputDecoration(
              filled: filled,
              fillColor:Colors.white,
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.0),
                borderSide: BorderSide(color: Colors.black),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.0),
                borderSide: BorderSide(color: Colors.grey, width: 2.0),
              ),
              //
              labelText: label,
              labelStyle: TextStyle(fontSize: 12),
              errorText: errorTxt,
              suffix: suffix,
              counterText: "",
              suffixIcon: Align(heightFactor: 1, widthFactor: 1, child: suffixIcon),
              border: OutlineInputBorder(
                borderSide: filled ? BorderSide.none : const BorderSide(width: 0.5, color: Colors.black45),
                borderRadius: borderRadius ?? BorderRadius.circular(8),
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            ),
          ),
        ],
      ),
    );
  }
}