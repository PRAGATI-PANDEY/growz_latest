import 'package:flutter/material.dart';

import '../../utils/instruction.dart';
import '../../widgets/common_app_bar.dart';
import '../../widgets/common_search_bar.dart';
import 'common_modern_drop.dart';

class ShareOfShelvesPage extends StatefulWidget {
  final String storeName;
  final String channel;

  const ShareOfShelvesPage({super.key, required this.storeName, required this.channel});

  @override
  State<ShareOfShelvesPage> createState() => _ShareOfShelvesPageState();
}

class _ShareOfShelvesPageState extends State<ShareOfShelvesPage> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      InstructionUtils.showIfNeeded(context, 'Share of Shelves');
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FA),
      appBar: CommonAppBar(
        title: widget.storeName,
        subtitle: widget.channel,
        formName: 'Share of Shelves',
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  commonSearchBar(
                    hint: "Search products (e.g. Coca Cola)...",
                    onChanged: (value) {

                      print("Searching for: $value");
                    },
                  ),

                  const SizedBox(height: 16),

                  _buildSOSFilters(),

                  _buildMainSOSTable(),

                  const SizedBox(height: 15),


                  _buildCalculationTable(),

                  const SizedBox(height: 15),


                  _buildCategoryList(),
                ],
              ),
            ),
          ),

          _buildBottomActions(),
        ],
      ),
    );
  }
  String? selectedLOB;
  String? selectedSupplier;
  String? selectedCategory;
  String? selectedBrand;

  Widget _buildSOSFilters() {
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
                items: ["Biscuits", "Chocolates"],
                selectedValue: selectedCategory,
                onChanged: (val) => setState(() => selectedCategory = val),
              ),
              const SizedBox(width: 10),
              commonModernDrop(hint: "Brand", icon: Icons.branding_watermark, items: ["Tank"],
                selectedValue: selectedBrand,
                onChanged: (val) => setState(() => selectedBrand = val),),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMainSOSTable() {
    return Column(
      children: [
        _tableHeader("Share of Shelves", const Color(0xFF833C0C)), // Dark Brown
        Table(
          border: TableBorder.all(color: Colors.black),
          children: [
            TableRow(

              children: [
                _tCell("Blocks", Colors.black),
                _tCell("Shelves/Block", Colors.black),
                _tCell("Shelf Size (Cm)", Colors.black),
              ],
            ),
            TableRow(
              children: [
                _tInputCell("2"),
                _tInputCell("8"),
                _tInputCell("130"),
              ],
            ),
          ],
        ),
        Table(
          border: TableBorder.all(color: Colors.black),
          children: [
            TableRow(
              children: [
                Column(children: [
                  Container(width: double.infinity, color: const Color(0xFF002060), padding: const EdgeInsets.all(4), child: _tText("Extra Space (Cm)", Colors.white)),
                  _tInputCell("500"),
                ]),
                Column(children: [
                  Container(width: double.infinity, color: const Color(0xFF002060), padding: const EdgeInsets.all(4), child: _tText("Category (Meter)", Colors.white)),
                  Container(width: double.infinity, color: const Color(0xFFF8CBAD), padding: const EdgeInsets.all(8), child: _tText("26", Colors.black)),
                ]),
                _iconCell(Icons.edit),
                _iconCell(Icons.save),
              ],
            ),
          ],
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
            _tCell("Contractual", Colors.black, bg: Colors.grey[300]),
            _tCell("Actual", Colors.black, bg: Colors.grey[300]),
            _tCell("+/- Target", Colors.black, bg: Colors.grey[300])
          ],
        ),

        _buildDataRow("Meter", "19.0", "16.0", "14.0", "-5.0", isInput: true),

        _buildDataRow("SOS %", "74%", "62%", "54%", "-19%", isInput: false),
      ],
    );
  }

  TableRow _buildDataRow(String label, String t, String b, String a, String diff, {bool isInput = false}) {
    return TableRow(
      children: [
        _tCell(label, Colors.black, bg: Colors.grey[100]),
        _tTextCell(t),
        _tTextCell(b),


        isInput ? _tInputCell(a) : _tTextCell(a),

        _tTextCell(diff), // +/- Target
      ],
    );
  }
  }


  Widget _buildCategoryList() {
    return Column(
      children: [
        _categoryItem("Belvita", "10.0", "7.0", "8.0", "-2.0", "39%", "27%", "31%", "-8%", Colors.green),
        const SizedBox(height: 10),
        _categoryItem("Oreo", "4.0", "5.0", "3.0", "-1.0", "16%", "19%", "12%", "-4%", Colors.green),
        const SizedBox(height: 10),
        _categoryItem("Ritz", "5.0", "4.0", "3.0", "-2.0", "19%", "16%", "12%", "-8%", Colors.green),
      ],
    );
  }

  Widget _categoryItem(String name, String t1, String b1, String a1, String diff1, String t2, String b2, String a2, String diff2, Color color) {
    return Table(
      border: TableBorder.all(color: Colors.black),
      columnWidths: const {0: FlexColumnWidth(1.5)},
      children: [

        TableRow(children: [
          Container(color: color, padding: const EdgeInsets.all(8), child: _tText(name, Colors.white)),
          _tCell("Target", Colors.black),
          _tCell("BDA", Colors.black),
          _tCell("Actual", Colors.black),
          _tCell("+/- Target", Colors.black)
        ]),


        TableRow(children: [
          _tCell("Meter", Colors.black, bg: Colors.grey[200]),
          _tTextCell(t1),
          _tTextCell(b1),
          _tInputCell(a1),
          _tTextCell(diff1)
        ]),

        TableRow(children: [
          _tCell("SOS %", Colors.black, bg: Colors.grey[200]),
          _tTextCell(t2),
          _tTextCell(b2),
          _tTextCell(a2),
          _tTextCell(diff2)
        ]),
      ],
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

  Widget _iconCell(IconData icon) => Container(
    padding: const EdgeInsets.all(8),
    child: Icon(icon, size: 20),
  );

  TableRow _buildDataRow(String label, String t, String b, String a, String diff) {
    return TableRow(children: [
      _tCell(label, Colors.black, bg: Colors.grey[100]),
      _tTextCell(t), _tTextCell(b), _tTextCell(a), _tTextCell(diff),
    ]);
  }

  Widget _buildBottomActions() {
    return Container(
      padding: const EdgeInsets.all(10),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _actionBtn(Icons.photo_library, "View Photos"),
          _actionBtn(Icons.camera_alt, "Take Photos"),
          _actionBtn(Icons.save, "Save"),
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
