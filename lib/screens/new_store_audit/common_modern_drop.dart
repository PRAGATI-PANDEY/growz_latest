import 'package:flutter/material.dart';

Widget commonModernDrop({
  required String hint,
   IconData? icon,
  required List<String> items,
  required String? selectedValue, // Add this
  required Function(String?) onChanged, // Add this
}) {
  return Expanded(
    child: DropdownButtonFormField<String>(
      isExpanded: true,
      value: selectedValue,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, size: 16, color: const Color(0xFF2575FC)),
        hintText: hint,
        hintStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
      ),
      items: items.map((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(value, style: const TextStyle(fontSize: 11)),
        );
      }).toList(),
      onChanged: onChanged,
    ),
  );
}