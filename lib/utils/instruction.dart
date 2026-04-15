import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class InstructionUtils {
  static const Map<String, List<String>> formInstructions = {
    'Availability': [
      "Identify all MSL (Must Stock List) items.",
      "Check physical stock on the shelf and in the warehouse.",
      "Tick 'Stock Count' if you want to enter exact quantities.",
      "Don't forget to take a 'Before' photo."
    ],
    'Share of Shelves': [
      "Measure the total category shelf size in CM.",
      "Count the number of blocks and shelves per block.",
      "Enter the actual facings for each brand carefully.",
      "The +/- Target will be calculated automatically."
    ],
    'Share of Display': [
      "Count all secondary displays (FSU, Endcaps, etc.).",
      "Select the correct 'Location' and 'Type' from the dropdown.",
      "If you select 'Other', please type the specific details.",
      "Mark if the display is 'Branded' or Generic."
    ],
    'Share of Touchpoint': [
      "Check all touchpoints like Coolers, Counter Tops, etc.",
      "Enter the Achievement percentage based on target units.",
      "Ensure the 'Location' is accurately marked for each point.",
      "Upload a clear photo of the main touchpoint."
    ],

    'Planogram': [
      "Check if the shelf layout matches the provided image.",
      "Ensure the correct sequence of brands and SKUs.",
      "Mark 'Compliance' as Yes if it matches 100%.",
      "Upload a clear photo of the shelf for verification."
    ],
  };

  static Future<void> showIfNeeded(BuildContext context, String formName) async {
    final prefs = await SharedPreferences.getInstance();
    bool hideMe = prefs.getBool('hide_$formName') ?? false;

    if (!hideMe) {

      show(context, formName);
    }
  }


  static void show(BuildContext context, String formName) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> instructions = formInstructions[formName] ?? ["Please fill all required fields."];
    bool isChecked = false;

    if (!context.mounted) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: Column(
              children: [
                const Icon(Icons.lightbulb_outline, color: Color(0xFF6A11CB), size: 40),
                const SizedBox(height: 10),
                Text("$formName Instructions",
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              ],
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ...instructions.map((text) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.check_circle, color: Colors.green, size: 16),
                      const SizedBox(width: 8),
                      Expanded(child: Text(text, style: const TextStyle(fontSize: 13, color: Colors.black87))),
                    ],
                  ),
                )).toList(),
                const Divider(height: 30),
                Row(
                  children: [
                    SizedBox(
                      height: 24,
                      width: 24,
                      child: Checkbox(
                        value: isChecked,
                        activeColor: const Color(0xFF2575FC),
                        onChanged: (val) {
                          setState(() => isChecked = val!);
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Text("Don't show this again", style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
              ],
            ),
            actions: [
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2575FC),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  onPressed: () async {
                    if (isChecked) {
                      await prefs.setBool('hide_$formName', true);
                    }
                    if (context.mounted) Navigator.pop(context);
                  },
                  child: const Text("Continue", style: TextStyle(color: Colors.white)),
                ),
              ),
              const SizedBox(height: 10),
            ],
          );
        },
      ),
    );
  }
}