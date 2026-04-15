import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/repositories/store_repository_impl.dart';

class FilterOption {
  final String id;
  final String name;
  final String? parentId;

  FilterOption({
    required this.id,
    required this.name,
    this.parentId,
  });

  factory FilterOption.fromJson(
      Map<String, dynamic> json, {
        String? parentKey,
      }) {
    return FilterOption(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      parentId: parentKey != null ? json[parentKey]?.toString() : null,
    );
  }
}

class ProductState {
  final List<FilterOption> businesses;
  final List<FilterOption> categories;
  final List<FilterOption> brands;
  final List<FilterOption> subBrands;

  final List<FilterOption> visibleCategories;
  final List<FilterOption> visibleBrands;
  final List<FilterOption> visibleSubBrands;

  final List<dynamic> filteredSkus;

  final FilterOption? selectedLOB;
  final FilterOption? selectedCategory;
  final FilterOption? selectedBrand;
  final FilterOption? selectedSubBrand;

  final bool isMslChecked;
  final bool isRegularSelected;
  final bool isPromoSelected;

  final bool isLoading;
  final String? errorMessage;
  final String? mslKey;

  ProductState({
    this.businesses = const [],
    this.categories = const [],
    this.brands = const [],
    this.subBrands = const [],
    this.visibleCategories = const [],
    this.visibleBrands = const [],
    this.visibleSubBrands = const [],
    this.filteredSkus = const [],
    this.selectedLOB,
    this.selectedCategory,
    this.selectedBrand,
    this.selectedSubBrand,
    this.isMslChecked = false,
    this.isRegularSelected = false,
    this.isPromoSelected = false,
    this.isLoading = false,
    this.errorMessage,
    this.mslKey,
  });

  ProductState copyWith({
    List<FilterOption>? businesses,
    List<FilterOption>? categories,
    List<FilterOption>? brands,
    List<FilterOption>? subBrands,
    List<FilterOption>? visibleCategories,
    List<FilterOption>? visibleBrands,
    List<FilterOption>? visibleSubBrands,
    List<dynamic>? filteredSkus,
    FilterOption? selectedLOB,
    FilterOption? selectedCategory,
    FilterOption? selectedBrand,
    FilterOption? selectedSubBrand,
    bool? isMslChecked,
    bool? isRegularSelected,
    bool? isPromoSelected,
    bool? isLoading,
    String? errorMessage,
    bool clearSelectedLOB = false,
    bool clearSelectedCategory = false,
    bool clearSelectedBrand = false,
    bool clearSelectedSubBrand = false,
    String? mslKey,
  }) {
    return ProductState(
      businesses: businesses ?? this.businesses,
      categories: categories ?? this.categories,
      brands: brands ?? this.brands,
      subBrands: subBrands ?? this.subBrands,
      visibleCategories: visibleCategories ?? this.visibleCategories,
      visibleBrands: visibleBrands ?? this.visibleBrands,
      visibleSubBrands: visibleSubBrands ?? this.visibleSubBrands,
      filteredSkus: filteredSkus ?? this.filteredSkus,
      selectedLOB: clearSelectedLOB ? null : (selectedLOB ?? this.selectedLOB),
      selectedCategory: clearSelectedCategory ? null : (selectedCategory ?? this.selectedCategory),
      selectedBrand: clearSelectedBrand ? null : (selectedBrand ?? this.selectedBrand),
      selectedSubBrand: clearSelectedSubBrand ? null : (selectedSubBrand ?? this.selectedSubBrand),
      isMslChecked: isMslChecked ?? this.isMslChecked,
      isRegularSelected: isRegularSelected ?? this.isRegularSelected,
      isPromoSelected: isPromoSelected ?? this.isPromoSelected,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
      mslKey: mslKey ?? this.mslKey,
    );
  }
}

class ProductNotifier extends StateNotifier<ProductState> {
  final StoreRepository _repo;
  final String mslKey;

  ProductNotifier(this._repo, this.mslKey)
      : super(ProductState(mslKey: mslKey)) {
    loadInitialData();
  }

  Future<void> loadInitialData() async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      final data = await _repo.fetchAvailabilityFilters();
      final payload = data["data"] ?? {};

      final businesses = (payload["lineOfBusiness"] as List? ?? [])
          .map((e) => FilterOption.fromJson(e))
          .toList();

      final categories = (payload["categories"] as List? ?? [])
          .map((e) => FilterOption.fromJson(e, parentKey: "lobId"))
          .toList();

      final brands = (payload["brands"] as List? ?? [])
          .map((e) => FilterOption.fromJson(e, parentKey: "categoryId"))
          .toList();

      final subBrands = (payload["subBrands"] as List? ?? [])
          .map((e) => FilterOption.fromJson(e, parentKey: "brandId"))
          .toList();

      state = state.copyWith(
        isLoading: false,
        businesses: businesses,
        categories: categories,
        brands: brands,
        subBrands: subBrands,
        visibleCategories: [],
        visibleBrands: [],
        visibleSubBrands: [],
        filteredSkus: [],
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> selectLOB(FilterOption? value) async {
    if (value == null) {
      state = state.copyWith(
        visibleCategories: [],
        visibleBrands: [],
        visibleSubBrands: [],
        filteredSkus: [],
        clearSelectedLOB: true,
        clearSelectedCategory: true,
        clearSelectedBrand: true,
        clearSelectedSubBrand: true,
      );
      await applyFilter();
      return;
    }

    final visibleCategories =
    state.categories.where((c) => c.parentId == value.id).toList();

    state = state.copyWith(
      selectedLOB: value,
      visibleCategories: visibleCategories,
      visibleBrands: [],
      visibleSubBrands: [],
      clearSelectedCategory: true,
      clearSelectedBrand: true,
      clearSelectedSubBrand: true,
      filteredSkus: [],
    );

    await applyFilter();
  }

  Future<void> selectCategory(FilterOption? value) async {
    if (value == null) {
      state = state.copyWith(
        visibleBrands: [],
        visibleSubBrands: [],
        filteredSkus: [],
        clearSelectedCategory: true,
        clearSelectedBrand: true,
        clearSelectedSubBrand: true,
      );
      await applyFilter();
      return;
    }

    final visibleBrands =
    state.brands.where((b) => b.parentId == value.id).toList();

    state = state.copyWith(
      selectedCategory: value,
      visibleBrands: visibleBrands,
      visibleSubBrands: [],
      clearSelectedBrand: true,
      clearSelectedSubBrand: true,
      filteredSkus: [],
    );

    await applyFilter();
  }

  Future<void> selectBrand(FilterOption? value) async {
    if (value == null) {
      state = state.copyWith(
        visibleSubBrands: [],
        filteredSkus: [],
        clearSelectedBrand: true,
        clearSelectedSubBrand: true,
      );
      await applyFilter();
      return;
    }

    final visibleSubBrands =
    state.subBrands.where((s) => s.parentId == value.id).toList();

    state = state.copyWith(
      selectedBrand: value,
      visibleSubBrands: visibleSubBrands,
      clearSelectedSubBrand: true,
      filteredSkus: [],
    );

    await applyFilter();
  }

  Future<void> selectSubBrand(FilterOption? value) async {
    state = state.copyWith(
      selectedSubBrand: value,
    );
    await applyFilter();
  }

  Future<void> toggleMSL(bool value) async {
    state = state.copyWith(isMslChecked: value);
    await applyFilter();
  }

  Future<void> toggleRegular(bool value) async {
    state = state.copyWith(
      isRegularSelected: value,
      isPromoSelected: value ? false : state.isPromoSelected,
    );
    await applyFilter();
  }

  Future<void> togglePromo(bool value) async {
    state = state.copyWith(
      isPromoSelected: value,
      isRegularSelected: value ? false : state.isRegularSelected,
    );
    await applyFilter();
  }

  Future<void> applyFilter() async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      String? skuType;
      if (state.isRegularSelected) {
        skuType = "REGULAR";
      } else if (state.isPromoSelected) {
        skuType = "PROMO";
      }

      final skus = await _repo.fetchFilteredSkus(
        lobId: state.selectedLOB?.id,
        categoryId: state.selectedCategory?.id,
        brandId: state.selectedBrand?.id,
        subBrandId: state.selectedSubBrand?.id,
        isMSL: state.isMslChecked,
        skuType: skuType,
        mslKey: state.mslKey,
      );

      state = state.copyWith(
        isLoading: false,
        filteredSkus: skus,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
    }
  }
}

final productProvider = StateNotifierProvider.family<ProductNotifier, ProductState, String>((ref, mslKey) {
  return ProductNotifier(ref.watch(storeRepoProvider), mslKey);
});