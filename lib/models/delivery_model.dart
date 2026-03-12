enum DeliveryStatus {
  delivered,
  delivering,
  pending,
}

class ProductModel {
  String name;
  int trays;

  ProductModel({
    required this.name,
    required this.trays,
  });
}

class DeliveryModel {
  String number;
  String storeName;
  String address;
  int delivered;
  int total;
  int trayCollected;
  DeliveryStatus status;

  List<ProductModel> products;

  DeliveryModel({
    required this.number,
    required this.storeName,
    required this.address,
    required this.delivered,
    required this.total,
    required this.trayCollected,
    required this.status,
    required this.products,
  });
}
