
import 'package:flutter/material.dart';

class WorkProgressSection extends StatelessWidget {
  const WorkProgressSection({super.key});

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          _statCard("Allotted Forms", "300", "Deadline: 10/10/2025", Colors.blue, 1.0),
          const SizedBox(height: 16),
          _statCard("Filled Forms", "160", "60% Work Completed", Colors.green, 0.6),
          const SizedBox(height: 16),
          _statCard("Left Forms", "140", "40% Work Left", Colors.redAccent, 0.4),
        ],
      ),
    );
  }

  Widget _statCard(String title, String val, String subtitle, Color col, double progress) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade100),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [

          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                height: 60,
                width: 60,
                child: CircularProgressIndicator(
                  value: progress,
                  strokeWidth: 6,
                  backgroundColor: col.withOpacity(0.1),
                  valueColor: AlwaysStoppedAnimation<Color>(col),
                ),
              ),
              Text(
                "${(progress * 100).toInt()}%",
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(width: 20),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(color: Colors.grey[500], fontSize: 13, fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(val, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(subtitle, style: TextStyle(color: col, fontSize: 12, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: Colors.grey[300]),
        ],
      ),
    );
  }
}