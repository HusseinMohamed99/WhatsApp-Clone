import 'package:flutter/material.dart';

/// Rounded search bar used on top (UI-only)
class SearchCapsule extends StatelessWidget {
  const SearchCapsule({super.key, required this.hint});
  final String hint;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
      child: TextField(
        readOnly: true, // UI-only – no action
        decoration: InputDecoration(
          hintText: hint,
          prefixIcon: const Icon(Icons.search),
          suffixIcon: const Icon(Icons.camera_alt_outlined),
          filled: true,
          fillColor: Colors.black12.withOpacity(.06),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(22),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }
}
