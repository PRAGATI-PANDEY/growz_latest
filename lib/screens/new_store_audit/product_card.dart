import 'package:flutter/material.dart';

class ProductCard extends StatefulWidget {
  final String productName;
  final bool isStockEnabled;
  const ProductCard({super.key, required this.productName,this.isStockEnabled = true  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  String? availability;
  String? selectedRemark;
  bool isOtherRemark = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20, left: 10, right: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 10, offset: const Offset(0, 4))
        ],
        border: Border.all(
          color: availability == 'Yes' ? Colors.green : (availability == 'No' ? Colors.red : Colors.grey.shade300),
          width: 1.2,
        ),
      ),
      child: Column                                                                                                                                                                                                                                                                                                                                                                                 (
        children: [

          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: const Color(0xFFF1F2F6), borderRadius: BorderRadius.circular(12)),
                  child: const Icon(Icons.inventory_2_outlined, color: Color(0xFF2575FC)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.productName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const Text("500ml | Soft Drink", style: TextStyle(fontSize: 11, color: Colors.grey)),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const Divider(height: 1),


          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Availability", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                Row(
                  children: [
                    _selectionBtn("Yes", Colors.green),
                    const SizedBox(width: 10),
                    _selectionBtn("No", Colors.red),
                  ],
                ),
              ],
            ),
          ),


          if (availability != null) ...[
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  _buildRemarkSection(),
                  if (availability == 'Yes' && widget.isStockEnabled) ...[
                    const SizedBox(height: 15),
                    _buildThreeColumnGrid(),
                  ],
                  const SizedBox(height: 20),

                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
  String? whRemark; String? shRemark; String? neRemark;
  bool isWhOther = false; bool isShOther = false; bool isNeOther = false;

  Widget _buildThreeColumnGrid() {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: const BoxDecoration(
            color: Color(0xFF963634),
            borderRadius: BorderRadius.only(topLeft: Radius.circular(5), topRight: Radius.circular(5)),
          ),
          child: const Text("Stock Entry Details", textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
        ),
        Table(
          border: TableBorder.all(color: Colors.black87, width: 0.8),
          columnWidths: const {
            0: FlexColumnWidth(1),
            1: FlexColumnWidth(1),
            2: FlexColumnWidth(1.2),
          },
          children: [
            TableRow(
              children: [
                _tHeaderCell("Warehouse"),
                _tHeaderCell("Shelves"),
                _tHeaderCell("Near Expiry"),
              ],
            ),

            TableRow(children: [ _tInputCell("Cases"), _tInputCell("Cases"), _tInputCell("Cases") ]),
            TableRow(children: [ _tInputCell("Outer"), _tInputCell("Outer"), _tInputCell("Outer") ]),
            TableRow(children: [ _tInputCell("Units"), _tInputCell("Units"), _tInputCell("Units") ]),
            TableRow(children: [ _tInputCell("Expiry Date"), _tInputCell("Expiry Date"), _tInputCell("Expiry Date") ]),


            TableRow(children: [
              _buildRemarkCell("wh"),
              _buildRemarkCell("sh"),
              _buildRemarkCell("ne"),
            ]),
          ],
        ),
      ],
    );
  }
  Widget _buildRemarkCell(String type) {
    String? currentVal = type == "wh" ? whRemark : (type == "sh" ? shRemark : neRemark);
    bool isOther = type == "wh" ? isWhOther : (type == "sh" ? isShOther : isNeOther);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: isOther
          ? TextField(
        style: const TextStyle(fontSize: 11),
        decoration: const InputDecoration(hintText: "Enter...", isDense: true, border: InputBorder.none),
      )
          : DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          value: currentVal,
          hint: const Text("Remarks", style: TextStyle(fontSize: 10)),
          items: ["High Stock", "Slow Moving", "Risk of Expiry", "Rotate the Stock", "Other"].map((e) {
            return DropdownMenuItem(value: e, child: Text(e, style: const TextStyle(fontSize: 10)));
          }).toList(),
          onChanged: (val) {
            setState(() {
              if (type == "wh") { whRemark = val; isWhOther = val == "Other"; }
              else if (type == "sh") { shRemark = val; isShOther = val == "Other"; }
              else { neRemark = val; isNeOther = val == "Other"; }
            });
          },
        ),
      ),
    );
  }

  Widget _tHeaderCell(String txt) => Padding(
    padding: const EdgeInsets.all(8),
    child: Text(txt, textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
  );

  Widget _tInputCell(String hint) => TextField(
    textAlign: TextAlign.center,
    style: const TextStyle(fontSize: 12),
    decoration: InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(fontSize: 10, color: Colors.grey),
      isDense: true,
      contentPadding: const EdgeInsets.all(10),
      border: InputBorder.none,
      filled: true,
      fillColor: Colors.white,
    ),
  );


  Widget _selectionBtn(String label, Color color) {
    bool isSelected = availability == label;
    return GestureDetector(
      onTap: () => setState(() => availability = label),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? color : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isSelected ? color : Colors.grey.shade400),
        ),
        child: Text(label, style: TextStyle(color: isSelected ? Colors.white : Colors.black87, fontWeight: FontWeight.bold, fontSize: 13)),
      ),
    );
  }

  Widget _buildRemarkSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Review Remarks", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black54)),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          decoration: InputDecoration(isDense: true, contentPadding: const EdgeInsets.all(10), border: OutlineInputBorder(borderRadius: BorderRadius.circular(8))),
          hint: const Text("Select Remark", style: TextStyle(fontSize: 12)),
          items: ["Barcode Issue","Delivery Pending","Not Listed","Not Mapped","Parallel Import","Promotion Available", "Other"].map((e) => DropdownMenuItem(value: e, child: Text(e, style: const TextStyle(fontSize: 12)))).toList(),
          onChanged: (v) => setState(() { selectedRemark = v; isOtherRemark = v == "Other"; }),
        ),
        if (isOtherRemark) ...[
          const SizedBox(height: 10),
          TextField(decoration: InputDecoration(hintText: "Enter custom remark...", border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)), contentPadding: const EdgeInsets.all(10))),
        ],
      ],
    );
  }


}