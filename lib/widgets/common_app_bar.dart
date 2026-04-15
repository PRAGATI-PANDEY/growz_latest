import 'package:flutter/material.dart';
import '../utils/instruction.dart';

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String subtitle;
  final String formName;

  const CommonAppBar({
    super.key,
    required this.title,
    required this.subtitle,
    required this.formName,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,

      leadingWidth: 40,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios, size: 18, color: Colors.white),
        onPressed: () => Navigator.pop(context),
      ),
      title: Row(
        children: [

          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white),
              overflow: TextOverflow.ellipsis,
            ),
          ),


          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                subtitle,
                style: TextStyle(fontSize: 11, color: Colors.white.withOpacity(0.8)),
              ),
              const SizedBox(width: 4),


              Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () {
                    debugPrint("Tapped on: $formName");
                    InstructionUtils.show(context, formName);
                  },
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Icon(
                      Icons.info_outline,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}