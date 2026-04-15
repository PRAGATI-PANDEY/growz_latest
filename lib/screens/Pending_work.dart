import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class PendingWorkPage extends StatefulWidget {
  const PendingWorkPage({super.key});

  @override
  State<PendingWorkPage> createState() => _PendingWorkPageState();
}

class _PendingWorkPageState extends State<PendingWorkPage> {

  final List<Map<String, dynamic>> pendingData = const [
    {'title': 'Leisure', 'completed': 7, 'total': 10, 'percent': 34.0, 'color': Color(0xFFFFD166)},
    {'title': 'Health', 'completed': 5, 'total': 10, 'percent': 32.0, 'color': Color(0xFF06D6A0)},
    {'title': 'Food and Drinks', 'completed': 1, 'total': 10, 'percent': 18.0, 'color': Color(0xFF118AB2)},
    {'title': 'Transportation', 'completed': 1, 'total': 10, 'percent': 16.0, 'color': Color(0xFFEF476F)},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: const Color(0xFFBEBED8),
      appBar: AppBar(
        title: const Text("Pending Work", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFFBEBED8),
        iconTheme: const IconThemeData(color: Colors.black),
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios, size: 20,), onPressed: () => Navigator.pop(context)),
        actions: [IconButton(icon: const Icon(Icons.add), onPressed: () {})],
      ),
      body: Column(
        children: [

          Expanded(
            flex: 5,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Stack(
                children: [

                  PieChart(
                    PieChartData(
                      sectionsSpace: 0,
                      centerSpaceRadius: 0,
                      startDegreeOffset: -90,
                      sections: _buildPieSections(),
                    ),
                  ),

                  Positioned(
                    bottom: 10,
                    left: 0,
                    right: 0,

                    child: Center(
                      child: Text(
                        "Pending (this month)",
                        style: TextStyle(color: Colors.black26.withOpacity(0.7), fontSize: 16),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),


          Expanded(
            flex: 5,
            child: Container(
              color: const Color(0xFF23232D),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ListView.separated(
                itemCount: pendingData.length,
                separatorBuilder: (context, index) => Divider(color: Colors.white.withOpacity(0.05), height: 1),
                itemBuilder: (context, index) {
                  final item = pendingData[index];
                  return breakdownTile(item);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<PieChartSectionData> _buildPieSections() {
    return pendingData.map((data) {
      final isFood = data['title'] == 'Food and Drinks';

      final double radius = isFood ? 140 : 130;

      return PieChartSectionData(
        color: data['color'],
        value: data['percent'],
        radius: radius,
        title: '',
        badgeWidget: _buildChartBadge(data['title'], data['percent'], data['color'], isFood),
        badgePositionPercentageOffset: 1.1,
      );
    }).toList();
  }


  Widget _buildChartBadge(String title, double percent, Color color, bool isFood) {

    final crossAlign = isFood ? CrossAxisAlignment.end : CrossAxisAlignment.start;
    final textAlign = isFood ? TextAlign.end : TextAlign.start;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: crossAlign,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if(!isFood) Container(width: 40, height: 1, color: Colors.black.withOpacity(0.5)),
            const SizedBox(width: 5),
            Text(
              "${percent.toInt()}%",
              style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 14),
            ),
            const SizedBox(width: 5),
            if(isFood) Container(width: 40, height: 1, color: Colors.black.withOpacity(0.5)),
          ],
        ),
        if(!isFood) Text(title, textAlign: textAlign, style: const TextStyle(color: Colors.black, fontSize: 12)),
      ],
    );
  }


  Widget breakdownTile(Map<String, dynamic> item) {
    String formattedCost = "${item['percent'] * 3 + 6}.00\$";

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20.0),
      child: Row(
        children: [

          Container(
            width: 3,
            height: 25,
            decoration: BoxDecoration(
              color: item['color'],
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          const SizedBox(width: 15),
          // Category Title
          Expanded(
            flex: 3,
            child: Text(
              item['title'],
              style: TextStyle(color: item['color'], fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ),
          // Cost (SS data)
          Expanded(
            flex: 2,
            child: Text(
              formattedCost,
              textAlign: TextAlign.end,
              style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 20),
          // Percentage (SS data)
          Text(
            "${item['percent'].toInt()}%",
            style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 16),
          ),
        ],
      ),
    );
  }
}