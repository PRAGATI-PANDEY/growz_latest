import 'package:flutter/material.dart';
import '../../utils/instruction.dart';
import '../../widgets/common_search_bar.dart';
import '../../widgets/common_app_bar.dart';
import 'common_modern_drop.dart';

class PlanogramPage extends StatefulWidget {
  final String storeName;
  final String channel;

  const PlanogramPage({super.key, required this.storeName, required this.channel});

  @override
  State<PlanogramPage> createState() => _PlanogramPageState();
}

class _PlanogramPageState extends State<PlanogramPage> {
  String? selectedLOB;
  String? selectedSupplier;
  String? selectedCategory;
  String? selectedBrand;


  String? selectedCompliance;
  String? selectedReason;
  bool showOtherReason = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      InstructionUtils.showIfNeeded(context, 'Planogram');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FA),

      appBar: CommonAppBar(
        title: widget.storeName,
        subtitle: widget.channel,
        formName: 'Planogram',
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  commonSearchBar(
                    hint: "Search Planogram Items...",
                    onChanged: (value) => print("Searching: $value"),
                  ),
                  const SizedBox(height: 16),

                  _buildFilters(),

                  const SizedBox(height: 10),

                  _tableHeader("Planogram Checklist", const Color(0xFF4B95EA)), // Orange Theme

                  const SizedBox(height: 10),

                  _buildPlanogramList(),
                ],
              ),
            ),
          ),
          _buildBottomActions(),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        children: [
          Row(
            children: [
              commonModernDrop(
                hint: "Distributer",
                icon: Icons.business_center,
                items: ["Mondelez", "Nestle"],
                selectedValue: selectedLOB,
                onChanged: (val) => setState(() => selectedLOB = val),
              ),
              const SizedBox(width: 10),
              commonModernDrop(
                hint: "Business",
                icon: Icons.local_shipping,
                items: ["Supplier A", "Supplier B"],
                selectedValue: selectedSupplier,
                onChanged: (val) => setState(() => selectedSupplier = val),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              commonModernDrop(
                hint: "Supplier",
                icon: Icons.category,
                items: ["Biscuits", "Chocolates"],
                selectedValue: selectedCategory,
                onChanged: (val) => setState(() => selectedCategory = val),
              ),
              const SizedBox(width: 10),
              commonModernDrop(
                hint: "Category",
                icon: Icons.branding_watermark,
                items: ["Cadbury", "KitKat"],
                selectedValue: selectedBrand,
                onChanged: (val) => setState(() => selectedBrand = val),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String? selectedBrand1;
  String? selectedActual1;
  final TextEditingController targetCtrl1 = TextEditingController(text: "0");
  final TextEditingController compCtrl1 = TextEditingController(text: "0%");
  String? selectedCompliance1 = "0%";

  String? selectedBrand2;
  String? selectedActual2;
  final TextEditingController targetCtrl2 = TextEditingController(text: "0");
  final TextEditingController compCtrl2 = TextEditingController(text: "0%");
  String? selectedCompliance2 = "0%";

  Widget _buildPlanogramList() {
    return Column(
      children: [
        _planogramItem(
          "Main Shelf G1",
          Colors.blueAccent,
          selectedBrand1,
          selectedActual1,
          targetCtrl1,
          compCtrl1,
              (val) => setState(() => selectedBrand1 = val),
              (val) => setState(() => selectedActual1 = val),
        ),
        const SizedBox(height: 12),
        _planogramItem(
          "Chiller Unit",
          Colors.blueAccent,
          selectedBrand2,
          selectedActual2,
          targetCtrl2,
          compCtrl2,
              (val) => setState(() => selectedBrand2 = val),
              (val) => setState(() => selectedActual2 = val),
        ),
      ],
    );
  }
  Widget _planogramItem(
      String name,
      Color color,
      String? brandVal,
      String? actualVal,
      TextEditingController targetCtrl,
      TextEditingController compCtrl,
      Function(String?) onBrandChange,
      Function(String?) onActualChange
      ) {
    return Table(
      border: TableBorder.all(color: Colors.black),
      columnWidths: const {
        0: FlexColumnWidth(1.2),
        1: FlexColumnWidth(1.0),
        2: FlexColumnWidth(0.8),
        3: FlexColumnWidth(1.0),
        4: FlexColumnWidth(1.0),
      },
      children: [
        // Header
        TableRow(children: [
          Container(color: color, padding: const EdgeInsets.all(8), child: _tText(name, Colors.white)),
          _tCell("Brand", Colors.black, bg: Colors.grey[300]),
          _tCell("Target", Colors.black, bg: Colors.grey[300]),
          _tCell("Actual", Colors.black, bg: Colors.grey[300]),
          _tCell("% Complience", Colors.black, bg: Colors.grey[300]),
        ]),

        TableRow(children: [
          _tCell("Facings", Colors.black, bg: Colors.grey[100]),
          _tDropdownCell(["Cadbury", "Oreo", "KitKat"], brandVal, onBrandChange),
          _tEditableCell(targetCtrl, isNumber: true),
          _tDropdownCell(["Yes", "No"], actualVal, onActualChange),
          _tEditableCell(compCtrl),
        ]),
      ],
    );
  }
  Widget _tEditableCell(TextEditingController controller, {bool isNumber = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      child: TextField(
        controller: controller,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
        decoration: const InputDecoration(
          isDense: true,
          contentPadding: EdgeInsets.symmetric(vertical: 8),
          border: InputBorder.none,
        ),
      ),
    );
  }


  Widget _tDropdownCell(List<String> items, String? currentValue, Function(String?) onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          value: currentValue,
          hint: const Text("Select", style: TextStyle(fontSize: 10)),
          items: items.map((e) => DropdownMenuItem(
              value: e,
              child: Text(e, style: const TextStyle(fontSize: 10))
          )).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }



  Widget _buildDropdownColumn(String label, List<String> items, Function(String?) onChanged, bool isOtherSelected) {
    return Expanded(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            color: Colors.orange[50],
            padding: const EdgeInsets.all(4),
            child: Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold)),
          ),
          if (!isOtherSelected)
            DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                isExpanded: true,
                hint: const Padding(padding: EdgeInsets.only(left: 4), child: Text("Select", style: TextStyle(fontSize: 10))),
                items: items.map((e) => DropdownMenuItem(value: e, child: Text(e, style: const TextStyle(fontSize: 10)))).toList(),
                onChanged: onChanged,
              ),
            )
          else
            Padding(
              padding: const EdgeInsets.all(4.0),
              child: TextField(
                style: const TextStyle(fontSize: 10),
                decoration: const InputDecoration(hintText: "Reason...", isDense: true, border: OutlineInputBorder()),
              ),
            ),
        ],
      ),
    );
  }

  Widget _tableHeader(String title, Color color) {
    return Container(width: double.infinity, padding: const EdgeInsets.all(8), color: color, child: Text(title, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)));
  }

  Widget _tCell(String txt, Color color, {Color? bg}) => Container(padding: const EdgeInsets.all(8), color: bg ?? Colors.transparent, child: Text(txt, textAlign: TextAlign.center, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold)));

  Widget _tText(String txt, Color color) => Text(txt, textAlign: TextAlign.center, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold));

  Widget _tTextCell(String txt) => Container(padding: const EdgeInsets.all(8), child: Text(txt, textAlign: TextAlign.center, style: const TextStyle(fontSize: 10)));

  Widget _buildBottomActions() {
    return Container(
      padding: const EdgeInsets.all(10),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _actionBtn(Icons.photo_library, "Gallery"),
          _actionBtn(Icons.camera_alt, "Camera"),
          _actionBtn(Icons.save, "Save Planogram"),
        ],
      ),
    );
  }

  Widget _actionBtn(IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: Colors.blue[800]),
        Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
      ],
    );
  }
}