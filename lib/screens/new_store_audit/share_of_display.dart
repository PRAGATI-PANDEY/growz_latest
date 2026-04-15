import 'package:flutter/material.dart';
import '../../utils/instruction.dart';
import '../../widgets/common_app_bar.dart';
import '../../widgets/common_search_bar.dart';
import 'common_modern_drop.dart';

class ShareOfDisplaysPage extends StatefulWidget {
  final String storeName;
  final String channel;

  const ShareOfDisplaysPage({super.key, required this.storeName, required this.channel});

  @override
  State<ShareOfDisplaysPage> createState() => _ShareOfDisplaysPageState();
}

class _ShareOfDisplaysPageState extends State<ShareOfDisplaysPage> {
  String? selectedLOB;
  String? selectedSupplier;
  String? selectedCategory;
  String? selectedBrand;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      InstructionUtils.showIfNeeded(context, 'Share of Display');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FA),
      appBar: CommonAppBar(
        title: widget.storeName,
        subtitle: widget.channel,
        formName: 'Share of Display',
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  commonSearchBar(
                    hint: "Search Display (e.g. End Cap)...",
                    onChanged: (value) => print("Searching: $value"),
                  ),
                  const SizedBox(height: 16),

                  _buildSODFilters(),

                  _buildMainSODTable(),

                  const SizedBox(height: 15),

                  _buildCalculationTable(),

                  const SizedBox(height: 15),

                  _buildDisplayCategoryList(),
                ],
              ),
            ),
          ),
          _buildBottomActions(),
        ],
      ),
    );
  }


  Widget _buildSODFilters() {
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
                items: ["Snacks", "Beverages"],
                selectedValue: selectedCategory,
                onChanged: (val) => setState(() => selectedCategory = val),
              ),
              const SizedBox(width: 10),
              commonModernDrop(
                hint: "Brand",
                icon: Icons.branding_watermark,
                items: ["Cadbury", "Oreo"],
                selectedValue: selectedBrand,
                onChanged: (val) => setState(() => selectedBrand = val),
              ),
            ],
          ),
        ],
      ),
    );
  }


  String? selectedLocation;
  String? selectedType;
  String? selectedBranded;
  bool showOtherLocation = false;
  bool showOtherType = false;
  Widget _buildMainSODTable() {
    return Column(
      children: [
        _tableHeader("Share of Display", const Color(0xFF2E7D32)), // Dark Green Theme
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black), // Charo taraf border
            color: Colors.white,
          ),
          child: Row(
            children: [
              // Left Part: Label
              Expanded(
                flex: 1,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                  decoration: const BoxDecoration(
                    border: Border(right: BorderSide(color: Colors.black)), // Center vertical line
                  ),
                  child: const Text(
                    "Total Category Display",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),


              Expanded(
                flex: 1,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  alignment: Alignment.center,
                  child: const Text(
                    "8",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Color(0xFF2E7D32),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }


  Widget _buildCalculationTable() {
    return Table(
      border: TableBorder.all(color: Colors.black),
      columnWidths: const {0: FlexColumnWidth(1.5)},
      children: [
        TableRow(
          children: [
            _tCell("Total", Colors.black, bg: Colors.grey[300]),
            _tCell("Target", Colors.black, bg: Colors.grey[300]),
            _tCell("Actual", Colors.black, bg: Colors.grey[300]),
            _tCell("+/- Target", Colors.black, bg: Colors.grey[300])
          ],
        ),
        _buildDataRow("Count", "10.0", "7.0", "-3.0", isInput: true),
        _buildDataRow("SOD %", "60%", "45%", "-15%", isInput: false),
      ],
    );
  }

  // Helper for rows
  TableRow _buildDataRow(String label, String t, String a, String diff, {bool isInput = false}) {
    return TableRow(
      children: [
        _tCell(label, Colors.black, bg: Colors.grey[100]),
        _tTextCell(t),
        isInput ? _tInputCell(a) : _tTextCell(a),
        _tTextCell(diff),
      ],
    );
  }

  // Display Item List
  Widget _buildDisplayCategoryList() {
    return Column(
      children: [
        _displayItem("FSU (Floor Stand)", "4.0", "3.0", "2.0", "-2.0", "40%", "30%", Colors.teal),
        const SizedBox(height: 10),
        _displayItem("End Cap", "2.0", "2.0", "3.0", "+1.0", "20%", "20%",  Colors.teal),
      ],
    );
  }

  Widget _displayItem(String name, String t1, String a1, String diff1, String t2, String a2, String diff2, Color color) {
    return Column(
      children: [
        Table(
          border: TableBorder.all(color: Colors.black),
          columnWidths: const {0: FlexColumnWidth(1.5)},
          children: [
            // Header
            TableRow(children: [
              Container(color: color, padding: const EdgeInsets.all(8), child: _tText(name, Colors.white)),
              _tCell("Target", Colors.black),
              _tCell("Actual", Colors.black),
              _tCell("+/- Target", Colors.black)
            ]),
            // Units Row
            TableRow(children: [
              _tCell("Units", Colors.black, bg: Colors.grey[200]),
              _tTextCell(t1), _tInputCell(a1), _tTextCell(diff1)
            ]),
            // SOD% Row
            TableRow(children: [
              _tCell("SOD %", Colors.black, bg: Colors.grey[200]),
              _tTextCell(t2), _tTextCell(a2), _tTextCell(diff2)
            ]),
          ],
        ),

        Container(
          decoration: BoxDecoration(border: Border.all(color: Colors.black)),
          child: IntrinsicHeight(
            child: Row(
              children: [
                _buildDropdownColumn("Display Location", ["G1 Front", "G1 Mid", "G1Back","G2Front", "Other"], (val) {
                  setState(() {
                    selectedLocation = val;
                    showOtherLocation = (val == "Other");
                  });
                }, showOtherLocation),
                const VerticalDivider(width: 1, color: Colors.black),
                _buildDropdownColumn("Display Type", ["Pallet", "Stand", "Gondola", "Other"], (val) {
                  setState(() {
                    selectedType = val;
                    showOtherType = (val == "Other");
                  });
                }, showOtherType),
                const VerticalDivider(width: 1, color: Colors.black),
                _buildDropdownColumn("Branded", ["Yes", "No"], (val) {
                  setState(() => selectedBranded = val);
                }, false),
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
            color: Colors.blueGrey[50],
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
                decoration: const InputDecoration(
                  hintText: "Enter Other...",
                  isDense: true,
                  border: OutlineInputBorder(),
                ),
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

  Widget _tInputCell(String initialValue) => Container(
    color: Colors.yellow[200],
    child: TextFormField(
      initialValue: initialValue,
      textAlign: TextAlign.center,
      style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
      keyboardType: TextInputType.number,
      decoration: const InputDecoration(isDense: true, contentPadding: EdgeInsets.all(8), border: InputBorder.none),
    ),
  );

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
          _actionBtn(Icons.save, "Save SOD"),
        ],
      ),
    );
  }

  Widget _actionBtn(IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: const Color(0xFF2575FC)),
        Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
      ],
    );
  }
}