import 'package:flutter/material.dart';

/// Rounded search bar used on top (UI-only)
class SearchCapsule extends StatelessWidget {
  const SearchCapsule({
    super.key,
    required this.hint,
    required this.color,
    required this.backgroundColor,
  });

  final String hint;
  final Color color, backgroundColor;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
      child: TextField(
        readOnly: true,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: color),
          prefixIcon: Icon(Icons.search, color: color),
          filled: true,
          fillColor: backgroundColor,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }
}
