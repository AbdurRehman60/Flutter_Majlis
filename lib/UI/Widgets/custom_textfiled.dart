import 'package:flutter/material.dart';

class CustomTextField1 extends StatelessWidget {
  final TextEditingController controller;
  final Icon prefixIcon;
  final String hintText;
  final TextStyle hintStyle;
  final String? Function(String?)? validator;
  final List<String> suggestions;
  final ValueChanged<String>? onSuggestionSelected;

  CustomTextField1({
    required this.controller,
    required this.prefixIcon,
    required this.hintText,
    required this.hintStyle,
    this.validator,
    this.suggestions = const [],
    this.onSuggestionSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        TextFormField(
          controller: controller,
          decoration: InputDecoration(
            prefixIcon: prefixIcon,
            hintText: hintText,
            hintStyle: hintStyle,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          validator: validator,
          onChanged: (text) {
            if (onSuggestionSelected != null) {
              onSuggestionSelected!(text);
            }
          },
        ),
        if (suggestions.isNotEmpty)
          Positioned(
            top: 50, // Adjust this as needed
            left: 0,
            right: 0,

            child: Container(
              height: 550,
              color: Colors.white,
              child: Column(
                children: suggestions.map((suggestion) {
                  return ListTile(
                    title: Text(suggestion),
                    onTap: () {
                      controller.text = suggestion;
                      suggestions.clear();
                      if (onSuggestionSelected != null) {
                        onSuggestionSelected!(suggestion);
                      }
                    },
                  );
                }).toList(),
              ),
            ),
          ),
      ],
    );
  }
}
