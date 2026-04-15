import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:growz/screens/new_store_audit/share_of_display.dart';
import 'package:growz/screens/new_store_audit/share_of_shelves_screen.dart';
import 'package:growz/screens/new_store_audit/share_of_touchpoint.dart';
import '../../providers/store_provider.dart';
import '../../data/models/store_model.dart';
import '../new_store_audit/planogram_page.dart';
import 'availblity_page.dart';

class StoreFilterPage extends ConsumerWidget {
  const StoreFilterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {


    final state = ref.watch(storeFilterProvider);
    final notifier = ref.read(storeFilterProvider.notifier);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        title: const Text("Store Filter", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [Color(0xFF6A11CB), Color(0xFF2575FC)]),
          ),
        ),
      ),
      body: state.isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        child: Column(
          children: [
            _buildHeaderCurve(),
            if (state.errorMessage != null)
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(state.errorMessage!, style: const TextStyle(color: Colors.red, fontSize: 12)),
              ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Location & Store Details", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 15),

                  _buildDropdown<DropdownItem>(
                    label: "Retailer Group",
                    icon: Icons.store_mall_directory_outlined,
                    value: state.selectedRetailerGroup,
                    items: state.retailerGroups,
                    itemLabel: (item) => item.name,
                    onChanged: (val) => notifier.selectRetailerGroup(val),
                  ),

                  _buildDropdown<DropdownItem>(
                    label: "Channel",
                    icon: Icons.cabin_outlined,
                    value: state.selectedChannel,
                    items: state.channels,
                    itemLabel: (item) => item.name,
                    onChanged: (val) => notifier.selectChannel(val),
                  ),

                  _buildStoreDropdown(
                    label: "Select Store",
                    icon: Icons.store,
                    selectedStore: state.selectedStore,
                    stores: state.filteredStores,
                    onChanged: (store) => notifier.selectStore(store),
                  ),

                  if (state.selectedStore != null) ...[
                    const Text("Select Task", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 15),
                    _buildTaskGrid(context, state.selectedStore!),
                  ]
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdown<T>({
    required String label,
    required IconData icon,
    required List<T> items,
    required String Function(T) itemLabel,
    required T? value,
    required Function(T?) onChanged,
  }) {
    return _baseDropdownContainer(
      label: label,
      icon: icon,
      child: DropdownButtonFormField<T?>(
        value: value,
        isExpanded: true,
        hint: Text("Select $label"),
        decoration: const InputDecoration(border: InputBorder.none),
        items: items.map((e) {
          return DropdownMenuItem<T?>(
            value: e,
            child: Text(
              itemLabel(e),
              overflow: TextOverflow.ellipsis,
            ),
          );
        }).toList(),
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildSimpleDropdown({
    required String label,
    required IconData icon,
    required List<String> items,
    String? value,
    required Function(String?) onChanged,
  }) {
    return _baseDropdownContainer(
      label: label,
      icon: icon,
      child: DropdownButtonFormField<String?>(
        value: value,
        isExpanded: true,
        hint: Text("All $label"),
        decoration: const InputDecoration(border: InputBorder.none),
        items: [

          DropdownMenuItem<String?>(
            value: null,
            child: Text("All $label", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
          ),


          ...items.map((e) => DropdownMenuItem(
              value: e,
              child: Text(e, overflow: TextOverflow.ellipsis)
          )),
        ],
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildStoreDropdown({
    required String label,
    required IconData icon,
    required List<StoreModel> stores,
    StoreModel? selectedStore,
    required Function(StoreModel?) onChanged,
  }) {
    return _baseDropdownContainer(
      label: label,
      icon: icon,
      child: DropdownButtonFormField<StoreModel?>(
        value: selectedStore,
        isExpanded: true,
        hint: const Text("Select Store"),
        decoration: const InputDecoration(border: InputBorder.none),
        items: stores.map((store) {
          return DropdownMenuItem<StoreModel?>(
            value: store,
            child: Text(store.storeName, overflow: TextOverflow.ellipsis),
          );
        }).toList(),
        onChanged: onChanged,
      ),
    );
  }

  Widget _baseDropdownContainer({required String label, required IconData icon, required Widget child}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: const Color(0xFF2575FC), size: 18),
              const SizedBox(width: 8),
              Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
          child,
        ],
      ),
    );
  }

  Widget _buildHeaderCurve() => Container(
    height: 20,
    decoration: const BoxDecoration(
      gradient: LinearGradient(colors: [Color(0xFF6A11CB), Color(0xFF2575FC)]),
      borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30)),
    ),
  );

  Widget _buildTaskGrid(BuildContext context, StoreModel store) {
    final tasks = [
      {'name': 'Availability', 'icon': Icons.inventory_2_outlined},
      {'name': 'Share of Shelves', 'icon': Icons.view_column_outlined},
      {'name': 'Share of Display', 'icon': Icons.tv_outlined},
      {'name': 'Touchpoint', 'icon': Icons.touch_app_outlined},
      {'name': 'Planogram', 'icon': Icons.menu_book_outlined},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, childAspectRatio: 1.4, mainAxisSpacing: 15, crossAxisSpacing: 15,
      ),
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];
        return InkWell(
          onTap: () {
            Widget page;
            switch(task['name']) {
              case 'Availability': page = AvailabilityPage(storeName: store.storeName, channel: store.channel); break;
              case 'Share of Shelves': page = ShareOfShelvesPage(storeName: store.storeName, channel: store.channel); break;
              case 'Share of Display': page = ShareOfDisplaysPage(storeName: store.storeName, channel: store.channel); break;
              case 'Touchpoint': page = ShareOfTouchpointsPage(storeName: store.storeName, channel: store.channel); break;
              case 'Planogram': page = PlanogramPage(storeName: store.storeName, channel: store.channel); break;
              default: page = Scaffold(appBar: AppBar(title: Text(task['name'] as String)), body: const Center(child: Text("Coming Soon")));
            }
            Navigator.push(context, MaterialPageRoute(builder: (_) => page));
          },
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: Colors.blue.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(task['icon'] as IconData, color: const Color(0xFF2575FC), size: 28),
                const SizedBox(height: 10),
                Text(task['name'] as String, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        );
      },
    );
  }
}