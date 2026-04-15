import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/store_model.dart';
import '../data/repositories/store_repository_impl.dart';

class DropdownItem {
  final String id;
  final String name;

  DropdownItem({
    required this.id,
    required this.name,
  });

  factory DropdownItem.fromJson(Map<String, dynamic> json) {
    return DropdownItem(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
    );
  }
}

class StoreFilterState {
  final bool isLoading;
  final String? errorMessage;

  final List<dynamic> rawData;

  final List<DropdownItem> retailerGroups;
  final List<DropdownItem> channels;
  final List<StoreModel> filteredStores;

  final DropdownItem? selectedRetailerGroup;
  final DropdownItem? selectedChannel;
  final StoreModel? selectedStore;

  StoreFilterState({
    this.isLoading = false,
    this.errorMessage,
    this.rawData = const [],
    this.retailerGroups = const [],
    this.channels = const [],
    this.filteredStores = const [],
    this.selectedRetailerGroup,
    this.selectedChannel,
    this.selectedStore,
  });

  StoreFilterState copyWith({
    bool? isLoading,
    String? errorMessage,
    List<dynamic>? rawData,
    List<DropdownItem>? retailerGroups,
    List<DropdownItem>? channels,
    List<StoreModel>? filteredStores,
    DropdownItem? selectedRetailerGroup,
    DropdownItem? selectedChannel,
    StoreModel? selectedStore,
    bool clearSelectedRetailerGroup = false,
    bool clearSelectedChannel = false,
    bool clearSelectedStore = false,
  }) {
    return StoreFilterState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
      rawData: rawData ?? this.rawData,
      retailerGroups: retailerGroups ?? this.retailerGroups,
      channels: channels ?? this.channels,
      filteredStores: filteredStores ?? this.filteredStores,
      selectedRetailerGroup: clearSelectedRetailerGroup
          ? null
          : (selectedRetailerGroup ?? this.selectedRetailerGroup),
      selectedChannel: clearSelectedChannel
          ? null
          : (selectedChannel ?? this.selectedChannel),
      selectedStore: clearSelectedStore
          ? null
          : (selectedStore ?? this.selectedStore),
    );
  }
}

class StoreFilterNotifier extends StateNotifier<StoreFilterState> {
  final StoreRepository _repo;

  StoreFilterNotifier(this._repo) : super(StoreFilterState()) {
    loadStoreSelectionData();
  }

  Future<void> loadStoreSelectionData() async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      final data = await _repo.fetchStoreSelectionData();

      final retailerGroups = data.map<DropdownItem>((e) {
        return DropdownItem(
          id: e['id'] ?? '',
          name: e['name'] ?? '',
        );
      }).toList();

      state = state.copyWith(
        isLoading: false,
        rawData: data,
        retailerGroups: retailerGroups,
        channels: [],
        filteredStores: [],
        clearSelectedRetailerGroup: true,
        clearSelectedChannel: true,
        clearSelectedStore: true,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
    }
  }

  void selectRetailerGroup(DropdownItem? value) {
    if (value == null) {
      state = state.copyWith(
        channels: [],
        filteredStores: [],
        clearSelectedRetailerGroup: true,
        clearSelectedChannel: true,
        clearSelectedStore: true,
      );
      return;
    }

    final selectedGroup = state.rawData.firstWhere(
          (e) => e['id'] == value.id,
      orElse: () => null,
    );

    if (selectedGroup == null) return;

    final channels = (selectedGroup['channels'] as List? ?? [])
        .map<DropdownItem>((c) => DropdownItem(
      id: c['id'] ?? '',
      name: c['name'] ?? '',
    ))
        .toList();

    state = state.copyWith(
      selectedRetailerGroup: value,
      channels: channels,
      filteredStores: [],
      clearSelectedChannel: true,
      clearSelectedStore: true,
    );
  }

  void selectChannel(DropdownItem? value) {
    if (value == null) {
      state = state.copyWith(
        filteredStores: [],
        clearSelectedChannel: true,
        clearSelectedStore: true,
      );
      return;
    }

    final selectedGroup = state.rawData.firstWhere(
          (e) => e['id'] == state.selectedRetailerGroup?.id,
      orElse: () => null,
    );

    if (selectedGroup == null) return;

    final selectedChannel = (selectedGroup['channels'] as List).firstWhere(
          (c) => c['id'] == value.id,
      orElse: () => null,
    );

    if (selectedChannel == null) return;

    final stores = (selectedChannel['stores'] as List? ?? [])
        .map<StoreModel>((s) => StoreModel.fromJson({
      ...s,
      "channel": value.name,
    }))
        .toList();

    state = state.copyWith(
      selectedChannel: value,
      filteredStores: stores,
      clearSelectedStore: true,
    );
  }

  void selectStore(StoreModel? value) {
    state = state.copyWith(selectedStore: value);
  }
}

final storeFilterProvider =
StateNotifierProvider<StoreFilterNotifier, StoreFilterState>((ref) {
  final repo = ref.watch(storeRepoProvider);
  return StoreFilterNotifier(repo);
});