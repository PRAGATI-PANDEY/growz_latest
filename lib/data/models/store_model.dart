class StoreModel {
  final String id;
  final String storeName;
  final String? storeCode;
  final String? city;
  final String? distributor;
  final String channel;

  StoreModel({
    required this.id,
    required this.storeName,
    this.storeCode,
    this.city,
    this.distributor,
    required this.channel,
  });

  factory StoreModel.fromJson(Map<String, dynamic> json) {
    return StoreModel(
      id: json['id'] ?? '',
      storeName: json['storeName'] ?? '',
      storeCode: json['storeCode'],
      city: json['city'],
      distributor: json['distributor'],
      channel: json['channel'] ?? '',
    );
  }
}