import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/product_filter_provider.dart';
import '../../utils/instruction.dart';
import '../../widgets/common_search_bar.dart';
import 'common_modern_drop.dart';
import 'product_card.dart';

class AvailabilityPage extends ConsumerStatefulWidget {
  final String storeName;
  final String channel;


  AvailabilityPage({super.key, required this.storeName, required this.channel});

  @override
  ConsumerState<AvailabilityPage> createState() => _AvailabilityPageState();
}

class _AvailabilityPageState extends ConsumerState<AvailabilityPage>{
  bool isStockCountEnabled = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {

      InstructionUtils.showIfNeeded(context, 'Availability');
    });
  }

  @override
  Widget build(BuildContext context) {

    final productState = ref.watch(productProvider(widget.channel));
    final notifier = ref.read(productProvider(widget.channel).notifier);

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
            Text(widget.storeName, style: const TextStyle(
                fontSize: 16, fontWeight: FontWeight.bold)),
            Text(widget.channel, style: TextStyle(
                fontSize: 12, color: Colors.white.withOpacity(0.8))),
          ],
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
                colors: [Color(0xFF6A11CB), Color(0xFF2575FC)]),
          ),
        ),
      ),
      body: productState.isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            commonSearchBar(
              hint: "Search products (e.g. Coca Cola)...",
              onChanged: (value) {

                print("Searching for: $value");
              },
            ),

            const SizedBox(height: 16),

            _buildFilterGrid(productState, notifier),

            const SizedBox(height: 16),
            _buildStockCountToggle(),

            const SizedBox(height: 16),

            _buildSKUControlRow(productState, notifier),

            const SizedBox(height: 24),

             Center(
               child: Text("Availability & Stock Check",
                  style: TextStyle(fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.black87)),
             ),
            const SizedBox(height: 8),
            _buildSummaryCard(productState.filteredSkus.length),

            const SizedBox(height: 8),

           Divider(),
            Divider(color: Colors.black12,),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: productState.filteredSkus.length,
              itemBuilder: (context, index) {
                final item = productState.filteredSkus[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: ProductCard(

                    productName: item['skuName'] ?? "Unknown SKU",
                    isStockEnabled: isStockCountEnabled,
                  ),
                );
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildFixedFooter(),
    );
  }


  Widget _buildFixedFooter() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            _actionIcon(Icons.camera_alt, "Camera"),
            const SizedBox(width: 25),
            _actionIcon(Icons.attach_file, "File"),
            const Spacer(),
            ElevatedButton(
              onPressed: () {

              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2575FC),
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 0,
              ),
              child: const Text(
                  "Save All Entries",
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _actionIcon(IconData icon, String label) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, color: const Color(0xFF6A11CB), size: 24),
      const SizedBox(height: 4),
      Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.w500)),
    ],
  );

  Widget _buildStockCountToggle() {
    return Row(
      children: [
        Checkbox(
          value: isStockCountEnabled,
          onChanged: (val) => setState(() => isStockCountEnabled = val!),
          activeColor: const Color(0xFF6A11CB),
        ),
        const Text("Stock Count", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        const SizedBox(width: 5),
        const Text("(Tick to enable stock entry table)", style: TextStyle(fontSize: 10, color: Colors.grey)),
      ],
    );
  }
  String? selectedLOB;
  String? selectedSupplier;
  String? selectedCategory;
  String? selectedBrand;

  Widget _buildFilterGrid(ProductState state, ProductNotifier notifier) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Row(
            children: [
              _dropWithAllFilterOption(
                "Line of Business",
                state.businesses,
                state.selectedLOB,
                    (v) => notifier.selectLOB(v),
              ),
              const SizedBox(width: 10),
              _dropWithAllFilterOption(
                "Category",
                state.visibleCategories,
                state.selectedCategory,
                    (v) => notifier.selectCategory(v),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              _dropWithAllFilterOption(
                "Brand",
                state.visibleBrands,
                state.selectedBrand,
                    (v) => notifier.selectBrand(v),
              ),
              const SizedBox(width: 10),
              _dropWithAllFilterOption(
                "Sub Brand",
                state.visibleSubBrands,
                state.selectedSubBrand,
                    (v) => notifier.selectSubBrand(v),
              ),
            ],
          ),
        ],
      ),
    );
  }



  String selectedType = "Regular";

  bool isMslChecked = true;

  String selectedSkuType = "Regular";
  bool isRegularSelected = false;
  bool isPromoSelected = false;

  Widget _dropWithAllFilterOption(
      String hint,
      List<FilterOption> items,
      FilterOption? selected,
      Function(FilterOption?) onCh,
      ) {
    return Expanded(
      child: commonModernDrop(
        hint: hint,
        icon: Icons.filter_alt,
        items: ["All $hint", ...items.map((e) => e.name)],
        selectedValue: selected?.name ?? "All $hint",
        onChanged: (val) {
          if (val == null || val == "All $hint") {
            onCh(null);
            return;
          }

          final selectedItem = items.firstWhere(
                (e) => e.name == val,
            orElse: () => FilterOption(id: '', name: ''),
          );

          if (selectedItem.id.isEmpty) {
            onCh(null);
          } else {
            onCh(selectedItem);
          }
        },
      ),
    );
  }

  Widget _buildSKUControlRow(ProductState state, ProductNotifier notifier) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black, width: 1),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Expanded(
              flex: 1,
              child: Container(
                color: const Color(0xFF7756DD),
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: const Text(
                  "MSL",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
            const VerticalDivider(width: 1, thickness: 1, color: Colors.black),
            Expanded(
              flex: 1,
              child: Container(
                color: Colors.white,
                child: Center(
                  child: Checkbox(
                    value: state.isMslChecked,
                    onChanged: (bool? value) {
                      notifier.toggleMSL(value ?? false);
                    },
                    activeColor: const Color(0xFF7756DD),
                    checkColor: Colors.white,
                    side: const BorderSide(color: Colors.black, width: 1.5),
                  ),
                ),
              ),
            ),
            const VerticalDivider(width: 1, thickness: 1, color: Colors.black),
            Expanded(
              flex: 1,
              child: Container(
                color: const Color(0xFF7453EA),
                alignment: Alignment.center,
                child: const Text(
                  "SKU Type",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
            const VerticalDivider(width: 1, thickness: 1, color: Colors.black),
            Expanded(
              flex: 1,
              child: Column(
                children: [
                  _buildMultiSelectButton(
                    "Regular",
                    state.isRegularSelected,
                        (val) => notifier.toggleRegular(val),
                  ),
                  const Divider(height: 1, thickness: 1, color: Colors.black),
                  _buildMultiSelectButton(
                    "Promo",
                    state.isPromoSelected,
                        (val) => notifier.togglePromo(val),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dropWithAll(String hint, List<String> items, String? selected, Function(String?) onCh) {
    return Expanded(
      child: commonModernDrop(
        hint: hint,
        icon: Icons.filter_alt,
        items: ["All $hint", ...items],
        selectedValue: selected ?? "All $hint",
        onChanged: (val) => onCh(val == "All $hint" ? null : val),
      ),
    );
  }

  Widget _buildMultiSelectButton(String title, bool isSelected, Function(bool) onTap) {
    return Expanded(
      child: InkWell(
        onTap: () => onTap(!isSelected),
        child: Container(
          width: double.infinity,
          alignment: Alignment.center,

          color: isSelected ? const Color(0xFFE8E4F9) : Colors.white,
          child: Text(
            title,
            style: TextStyle(
              fontSize: 11,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              color: isSelected ? const Color(0xFF7453EA) : Colors.black,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryCard(int totalSku) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient:  LinearGradient(colors: [Color(0xFFF1EEEE), Color(
            0xFFF6F1F1)
        ]),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _summaryItem("Total SKU", totalSku.toString(), Colors.blueAccent),
          Divider(color: Colors.black12,),
          _summaryItem("Not Marked", "05", Colors.orangeAccent),
          Divider(color: Colors.black12,),
          _summaryItem("Available", "12", Colors.greenAccent),
          Divider(color: Colors.black12,),
          _summaryItem("Not Available", "03", Colors.redAccent),
        ],
      ),
    );
  }

  Widget _summaryItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(value, style: TextStyle(
            color: color, fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(
            label, style: const TextStyle(color: Colors.black, fontSize: 10)),
      ],
    );
  }

  Widget _modernDrop(String hint, IconData icon, List<String> items, {double? width, bool hasBorder = true}) {
    return Expanded(
      child: DropdownButtonFormField<String>(
        isExpanded: true,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, size: 16, color: const Color(0xFF2575FC)),
          hintText: hint,
          hintStyle: const TextStyle(fontSize: 10),
          contentPadding: const EdgeInsets.symmetric(horizontal: 5),
          border: hasBorder ? OutlineInputBorder(borderRadius: BorderRadius.circular(10)) : InputBorder.none,
          enabledBorder: hasBorder ? OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: Colors.grey.shade300)) : InputBorder.none,
        ),

        items: items.map((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(
              value,
              style: const TextStyle(fontSize: 11),
              overflow: TextOverflow.ellipsis,
            ),
          );
        }).toList(),
        onChanged: (v) {},
      ),
    );
  }
}