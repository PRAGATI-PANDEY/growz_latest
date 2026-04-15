import 'package:flutter/material.dart';
import '../../widgets/common_search_bar.dart';

class StoreDashboard extends StatefulWidget {
  const StoreDashboard({super.key});

  @override
  State<StoreDashboard> createState() => _StoreDashboardState();
}

class _StoreDashboardState extends State<StoreDashboard> {
  DateTime selectedDate = DateTime.now();

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2023),
      lastDate: DateTime(2030),
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FA),
      appBar: AppBar(
        elevation: 0,
        title: const Text("Performance Tracker", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [Color(0xFF6A11CB), Color(0xFF2575FC)]),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_month),
            onPressed: () => _selectDate(context),
          )
        ],
      ),
      body: Column(
        children: [

          _buildOverallSummaryCard(),


          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                commonSearchBar(
                  hint: "Search Store Name...",
                  onChanged: (val) {},
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Date: ${selectedDate.day}/${selectedDate.month}/${selectedDate.year}",
                      style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueGrey),
                    ),
                    const Text("Filters: All Stores", style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),


          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildStoreTile("Reliance Smart - Sector 62", 0.9, "18/20 SKU Filled", "SOS: 85%"),
                _buildStoreTile("PVR Logix Mall", 0.3, "6/20 SKU Filled", "SOS: Pending"),
                _buildStoreTile("Mother Dairy - Noida 12", 1.0, "All Forms Completed", "SOS: 100%"),
                _buildStoreTile("Big Bazaar - Indirapuram", 0.0, "Not Started", "SOS: 0%"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOverallSummaryCard() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _circularGraph(0.65, "65%", "Overall\nProgress"),
          const VerticalDivider(width: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _statText("Total Stores", "12", Colors.blue),
              _statText("Completed", "04", Colors.green),
              _statText("Pending", "08", Colors.orange),
              _statText("Missed Due Date", "08", Colors.orange),
            ],
          )
        ],
      ),
    );
  }

  Widget _circularGraph(double val, String label, String sub) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(height: 65, width: 65, child: CircularProgressIndicator(value: val, strokeWidth: 6, color: const Color(0xFF6A11CB), backgroundColor: Colors.grey.shade100)),
            Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          ],
        ),
        const SizedBox(height: 8),
        Text(sub, textAlign: TextAlign.center, style: const TextStyle(fontSize: 10, color: Colors.grey)),
      ],
    );
  }

  Widget _statText(String label, String count, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(text: "$label: ", style: const TextStyle(color: Colors.black54, fontSize: 12)),
            TextSpan(text: count, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 13)),
          ],
        ),
      ),
    );
  }


  Widget _buildStoreTile(String name, double progress, String availability, String sos) {
    bool isDone = progress == 1.0;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: isDone ? Colors.green.shade100 : Colors.transparent),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.check_circle_outline, size: 14, color: isDone ? Colors.green : Colors.grey),
                const SizedBox(width: 4),
                Text(availability, style: const TextStyle(fontSize: 11)),
                const Spacer(),
                Text(sos, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.blueGrey)),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(value: progress, minHeight: 4, backgroundColor: Colors.grey.shade100, color: isDone ? Colors.green : const Color(0xFF2575FC)),
          ],
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
        onTap: () {
          _showTaskBottomSheet(context, name);
        },
      ),
    );
  }
  void _showTaskBottomSheet(BuildContext context, String storeName) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),

      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                storeName,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF6A11CB)),
              ),
              const Text("Select a task to continue", style: TextStyle(color: Colors.grey, fontSize: 13)),
              const SizedBox(height: 20),


              _taskTile(
                context,
                title: "Availability & Stock Check",
                status: "Pending",
                icon: Icons.inventory_2_outlined,
                color: Colors.orange,
                onTap: () {
                  Navigator.pop(context);

                },
              ),

              const SizedBox(height: 12),

              _taskTile(
                context,
                title: "Share of Shelves (SOS)",
                status: "Completed",
                icon: Icons.auto_graph_outlined,
                color: Colors.green,
                onTap: () {
                  Navigator.pop(context);

                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  Widget _taskTile(BuildContext context, {
    required String title,
    required String status,
    required IconData icon,
    required Color color,
    required VoidCallback onTap
  }) {
    bool isPending = status == "Pending";

    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isPending ? color.withOpacity(0.05) : Colors.grey.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isPending ? color.withOpacity(0.3) : Colors.grey.shade200),
        ),
        child: Row(
          children: [
            Icon(icon, color: color),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  Text(status, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            Icon(isPending ? Icons.edit_note : Icons.check_circle, color: color, size: 20),
          ],
        ),
      ),
    );
  }
}