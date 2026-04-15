import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../sources/api_service.dart';

final apiServiceProvider = Provider((ref) => ApiService());

class StoreRepository {
  final ApiService _apiService;
  StoreRepository(this._apiService);

  Future<List<dynamic>> fetchStoreSelectionData() async {
    final response = await _apiService.get(
      "store-selection/selection-data",
      isAuth: true,
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      return data['data'] ?? [];
    } else {
      throw Exception("Failed to load store selection data");
    }
  }


  Future<Map<String, dynamic>> fetchAvailabilityFilters() async {
    final response = await _apiService.get(
      "masters/availability-filters",
      isAuth: true,
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Failed to load availability filters");
    }
  }

  Future<List<dynamic>> fetchFilteredSkus({
    String? lobId,
    String? categoryId,
    String? brandId,
    String? subBrandId,
    bool? isMSL,
    String? skuType,
    String? mslKey,
  }) async {
    final response = await _apiService.post(
      "sku/filter",
      {
        "lobId": lobId,
        "categoryId": categoryId,
        "brandId": brandId,
        "subBrandId": subBrandId,
        "isMSL": isMSL,
        "skuType": skuType,
        "mslKey": mslKey,
      },
      isAuth: true,
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      return data["data"] ?? [];
    } else {
      throw Exception("Failed to load filtered SKUs");
    }
  }
}

final storeRepoProvider = Provider((ref) {
  final apiService = ref.watch(apiServiceProvider);
  return StoreRepository(apiService);
});