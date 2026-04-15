// State Class to hold everything
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/store_model.dart';
import '../../data/repositories/store_repository_impl.dart';

// class StoreFilterState {
//   final List<StoreModel> allStores;
//   final String? selectedCountry;
//   final String? selectedCity;
//   final StoreModel? selectedStore;
//   final bool isLoading;
//
//   StoreFilterState({
//     this.allStores = const [],
//     this.selectedCountry,
//     this.selectedCity,
//     this.selectedStore,
//     this.isLoading = false,
//   });
//
//   // CopyWith method for immutability
//   StoreFilterState copyWith({
//     List<StoreModel>? allStores,
//     String? selectedCountry,
//     String? selectedCity,
//     StoreModel? selectedStore,
//     bool? isLoading,
//   }) {
//     return StoreFilterState(
//       allStores: allStores ?? this.allStores,
//       selectedCountry: selectedCountry ?? this.selectedCountry,
//       selectedCity: selectedCity ?? this.selectedCity,
//       selectedStore: selectedStore ?? this.selectedStore,
//       isLoading: isLoading ?? this.isLoading,
//     );
//   }
// }


class StoreFilterState {
  final bool isLoading;
  final String? errorMessage; // Error handling ke liye

  // Dropdown Lists (API se aayengi)
  final List<String> countries;
  final List<String> cities;
  final List<String> channels;
  final List<String> distributors;
  final List<StoreModel> filteredStores;

  // Selections
  final String? selectedCountry;
  final String? selectedCity;
  final String? selectedChannel;
  final String? selectedDistributor;
  final StoreModel? selectedStore;

  StoreFilterState({
    this.isLoading = false,
    this.errorMessage,
    this.countries = const [],
    this.cities = const [],
    this.channels = const [],
    this.distributors = const [],
    this.filteredStores = const [],
    this.selectedCountry,
    this.selectedCity,
    this.selectedChannel,
    this.selectedDistributor,
    this.selectedStore,
  });

  StoreFilterState copyWith({
    bool? isLoading,
    String? errorMessage,
    List<String>? countries,
    List<String>? cities,
    List<String>? channels,
    List<String>? distributors,
    List<StoreModel>? filteredStores,
    String? selectedCountry,
    String? selectedCity,
    String? selectedChannel,
    String? selectedDistributor,
    StoreModel? selectedStore,
  }) {
    return StoreFilterState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage, // Reset error if not provided
      countries: countries ?? this.countries,
      cities: cities ?? this.cities,
      channels: channels ?? this.channels,
      distributors: distributors ?? this.distributors,
      filteredStores: filteredStores ?? this.filteredStores,
      selectedCountry: selectedCountry ?? this.selectedCountry,
      selectedCity: selectedCity ?? this.selectedCity,
      selectedChannel: selectedChannel ?? this.selectedChannel,
      selectedDistributor: selectedDistributor ?? this.selectedDistributor,
      selectedStore: selectedStore ?? this.selectedStore,
    );
  }
}
// ViewModel (Notifier)
class StoreFilterNotifier extends StateNotifier<StoreFilterState> {
  final StoreRepository _repo;

  StoreFilterNotifier(this._repo) : super(StoreFilterState()) {
    //initFilters();
  }

  // Pehle saare filter options load karo
  // Future<void> initFilters() async {
  //   state = state.copyWith(isLoading: true, errorMessage: null);
  //   try {
  //     final data = await _repo.fetchFilterOptions();
  //
  //     // Helper to extract labels
  //     List<String> getLabels(String key) =>
  //         (data[key] as List?)?.map((e) => e['label'].toString()).toList() ?? [];
  //
  //     state = state.copyWith(
  //       isLoading: false,
  //       countries: getLabels('countries'),
  //       cities: getLabels('cities'),
  //       channels: getLabels('line_of_businesses'), // Mapped to channel
  //       distributors: getLabels('distributors'),
  //       // API se stores bhi aa rhe hain toh initial stores set kar sakte hain
  //       filteredStores: (data['stores'] as List?)?.map((e) => StoreModel.fromJson(e)).toList() ?? [],
  //     );
  //   } catch (e) {
  //     state = state.copyWith(isLoading: false, errorMessage: e.toString());
  //   }
  // }

  // Jab Country change ho
  void selectCountry(String? v) {
    state = state.copyWith(selectedCountry: v, selectedCity: null, selectedStore: null);
   // _applyRemoteFilter();
  }

  void selectCity(String? v) {
    state = state.copyWith(selectedCity: v, selectedStore: null);
  //  _applyRemoteFilter();
  }

  void selectDistributor(String? v) {
    state = state.copyWith(selectedDistributor: v, selectedStore: null);
   // _applyRemoteFilter();
  }

  // API se filtered stores mangwane ka function
//   Future<void> _applyRemoteFilter() async {
//     state = state.copyWith(isLoading: true);
//     try {
//       final stores = await _repo.fetchAllStores(
//         country: state.selectedCountry,
//         city: state.selectedCity,
//         distributor: state.selectedDistributor,
//       );
//       state = state.copyWith(isLoading: false, filteredStores: stores);
//     } catch (e) {
//       state = state.copyWith(isLoading: false, errorMessage: "Filter failed: $e");
//     }
//   }
//
//   void selectStore(StoreModel? v) => state = state.copyWith(selectedStore: v);
}