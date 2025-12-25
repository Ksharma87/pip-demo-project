import 'package:flutter/material.dart';

void showTopSnackBar(String message, BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Row(
        children: [
          const Icon(Icons.error, color: Colors.white),
          const SizedBox(width: 8),
          Text(message, style: TextStyle(color: Colors.white),),
        ],
      ),
      behavior: SnackBarBehavior.floating, // Floating allows margin & rounded corners
      margin: const EdgeInsets.only(top: 20, left: 20, right: 20),
      backgroundColor: Colors.red.withValues(alpha: 0.8), // Semi-transparent red
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12), // Rounded corners
      ),
      duration: const Duration(seconds: 3),
    ),
  );
}
