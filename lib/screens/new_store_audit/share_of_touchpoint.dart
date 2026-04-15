import 'package:flutter/material.dart';
import '../../utils/instruction.dart';
import '../../widgets/common_search_bar.dart';
import 'common_modern_drop.dart';

class ShareOfTouchpointsPage extends StatefulWidget {
  final String storeName;
  final String channel;

  const ShareOfTouchpointsPage({super.key, required this.storeName, required this.channel});

  @override
  State<ShareOfTouchpointsPage> createState() => _ShareOfTouchpointsPageState();
}

class _ShareOfTouchpointsPageState extends State<ShareOfTouchpointsPage> {
  String? selectedLOB;
  String? selectedSupplier;
  String? selectedCategory;
  String? selectedBrand;


  String? selectedLocation;
  String? selectedType;
  String? selectedBranded;
  bool showOtherLocation = false;
  bool showOtherType = false;


  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      InstructionUtils.showIfNeeded(context, 'Share of Touchpoint');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FA),
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(widget.storeName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            Text(widget.channel, style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.8))),
          ],
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [Color(0xFF6A11CB), Color(0xFF2575FC)]),
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  commonSearchBar(
                    hint: "Search Touchpoints...",
                    onChanged: (value) => print("Searching: $value"),
                  ),
                  const SizedBox(height: 16),

                  _buildFilters(),

                  const SizedBox(height: 10),

                  _buildTouchpointHeader(),

                  const SizedBox(height: 10),


                  _buildTouchpointList(),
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
                hint: "Business",
                icon: Icons.business_center,
                items: ["Mondelez", "Nestle"],
                selectedValue: selectedLOB,
                onChanged: (val) => setState(() => selectedLOB = val),
              ),
              const SizedBox(width: 10),
              commonModernDrop(
                hint: "Supplier",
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
                hint: "Category",
                icon: Icons.category,
                items: ["Biscuits", "Dairy"],
                selectedValue: selectedCategory,
                onChanged: (val) => setState(() => selectedCategory = val),
              ),
              const SizedBox(width: 10),
              commonModernDrop(
                hint: "Brand",
                icon: Icons.branding_watermark,
                items: ["Bournvita", "Dairy Milk"],
                selectedValue: selectedBrand,
                onChanged: (val) => setState(() => selectedBrand = val),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTouchpointHeader() {
    return _tableHeader("Touchpoint Item List", const Color(0xFF2575FC));
  }

  Widget _buildTouchpointList() {
    return Column(
      children: [
        _touchpointItem("Cooler", "15", "10", Colors.deepPurpleAccent),
        const SizedBox(height: 12),
        _touchpointItem("Counter Top", "20", "25", Colors.deepPurpleAccent),
        const SizedBox(height: 12),
        _touchpointItem("Wall Unit", "5", "5", Colors.deepPurpleAccent),
      ],
    );
  }
  Widget _touchpointItem(String name, String t2, String a2, Color color) {
    return Column(
      children: [
        Table(
          border: TableBorder.all(color: Colors.black),

          columnWidths: const {
            0: FlexColumnWidth(1.5),
            1: FlexColumnWidth(1.0),
            2: FlexColumnWidth(1.0),
            3: FlexColumnWidth(1.2),
            4: FlexColumnWidth(1.0),
          },
          children: [

            TableRow(children: [
              Container(color: color, padding: const EdgeInsets.all(8), child: _tText(name, Colors.white)),
              _tCell("Target", Colors.black),
              _tCell("Actual", Colors.black),
              _tCell("+/- Target", Colors.black),
              _tCell("%Ach", Colors.black),
            ]),


            TableRow(children: [
              _tCell("Unit", Colors.black, bg: Colors.grey[200]),
              _tTextCell(t2),
              _tTextCell(a2),
              _tTextCell("0"),
              _tTextCell("66%"),
            ]),
          ],
        ),


        Container(
          decoration: BoxDecoration(border: Border.all(color: Colors.black), color: Colors.white),
          child: IntrinsicHeight(
            child: Row(
              children: [
                _buildDropdownColumn("Location", ["Primary","Check-out", "Other"], (val) {
                  setState(() {
                    selectedLocation = val;
                    showOtherLocation = (val == "Other");
                  });
                }, showOtherLocation),
                const VerticalDivider(width: 1, color: Colors.black),
                _buildDropdownColumn("Type", ["Hanger", "Trays", "Hooks", "Other"], (val) {
                  setState(() {
                    selectedType = val;
                    showOtherType = (val == "Other");
                  });
                }, showOtherType),
                const VerticalDivider(width: 1, color: Colors.black),
                _buildDropdownColumn("Branded", ["Yes", "No"], (val) => setState(() => selectedBranded = val), false),
              ],
            ),
          ),
        ),
      ],
    );
  }



  Widget _buildDropdownColumn(String label, List<String> items, Function(String?) onChanged, bool isOtherSelected) {
    return Expanded(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            color: Colors.pink[50],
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
                decoration: const InputDecoration(hintText: "Enter...", isDense: true, border: OutlineInputBorder()),
              ),
            ),
        ],
      ),
    );
  }

  Widget _tableHeader(String title, Color color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(8),
      color: color,
      child: Text(title, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
    );
  }

  Widget _tCell(String txt, Color color, {Color? bg}) => Container(
    padding: const EdgeInsets.all(8),
    color: bg ?? Colors.transparent,
    child: Text(txt, textAlign: TextAlign.center, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold)),
  );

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
          _actionBtn(Icons.save, "Save SOT"),
        ],
      ),
    );
  }

  Widget _actionBtn(IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: Colors.deepPurple),
        Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
      ],
    );
  }
}