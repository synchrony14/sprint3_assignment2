import 'package:flutter/material.dart';

class PersonalFormFields extends StatelessWidget {
  const PersonalFormFields({
    Key? key,
    this.controller,
    required this.labelText,
    this.hintText,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.suffixIcon,
    this.validator,
    this.readOnly = false,
    this.items, 
    this.onChanged,
    this.value,
  }) : super(key: key);

  final TextEditingController? controller; // Make the controller nullable
  final String labelText;
  final String? hintText;
  final bool obscureText;
  final TextInputType keyboardType;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  final bool readOnly;

  // For dropdown fields
  final List<DropdownMenuItem<String>>? items;
  final ValueChanged<String?>? onChanged;
  final String? value;

  @override
  Widget build(BuildContext context) {
    if (items != null) {
      // This is a Dropdown field
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 6),
          DropdownButtonFormField<String>(
            value: value,
            items: items,
            onChanged: onChanged,
            decoration: InputDecoration(
              hintText: hintText ?? labelText,  // Make label appear inside as a placeholder
              filled: true,
              fillColor: Colors.grey.shade100, // Background color for dropdown
              suffixIcon: suffixIcon,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      );
    } else {
      // This is a Text Form Field
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 6),
          TextFormField(
            controller: controller, // Only pass controller for TextFormField
            obscureText: obscureText,
            keyboardType: keyboardType,
            validator: validator,
            readOnly: readOnly,
            decoration: InputDecoration(
              hintText: hintText ?? labelText,  // Move label text to hintText
              filled: true,
              fillColor: Colors.grey.shade100, // Background color for text field
              suffixIcon: suffixIcon,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      );
    }
  }
}
