import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/delivery_model.dart';

class DeliveryController extends GetxController {

  var name = "Rajesh Kumar".obs;
  var vehicleNumber = "TN22CB2871".obs;

  var deliveries = <DeliveryModel>[

    DeliveryModel(
      number: "01",
      storeName: "Balaji Stores",
      address: "No.21 AA Block 3rd St, Anna Nagar",
      delivered: 20,
      total: 20,
      trayCollected: 20,
      status: DeliveryStatus.delivered,
      products: [
        ProductModel(name: "Milk (250ml)", trays: 8),
        ProductModel(name: "Milk (500ml)", trays: 10),
        ProductModel(name: "Curd (500ml)", trays: 4),
      ],
    ),

    DeliveryModel(
      number: "02",
      storeName: "Sivanesh Stores",
      address: "No.21 AA Block 3rd St, Anna Nagar",
      delivered: 0,
      total: 20,
      trayCollected: 0,
      status: DeliveryStatus.delivering,
      products: [
        ProductModel(name: "Milk (250ml)", trays: 6),
        ProductModel(name: "Milk (500ml)", trays: 8),
        ProductModel(name: "Curd (500ml)", trays: 2),
      ],
    ),

    DeliveryModel(
      number: "03",
      storeName: "Kishore Stall",
      address: "No.21 AA Block 3rd St, Anna Nagar",
      delivered: 0,
      total: 20,
      trayCollected: 0,
      status: DeliveryStatus.pending,
      products: [
        ProductModel(name: "Milk (250ml)", trays: 5),
        ProductModel(name: "Milk (500ml)", trays: 6),
      ],
    ),

    DeliveryModel(
      number: "04",
      storeName: "Murugan Stores",
      address: "No.21 AA Block 3rd St, Anna Nagar",
      delivered: 0,
      total: 20,
      trayCollected: 0,
      status: DeliveryStatus.pending,
      products: [
        ProductModel(name: "Milk (250ml)", trays: 7),
        ProductModel(name: "Milk (500ml)", trays: 9),
        ProductModel(name: "Curd (500ml)", trays: 3),
      ],
    ),
  ].obs;

  /// Navigate to Store Details
  void openStoreDetails(DeliveryModel store) {
    Get.toNamed('/store-details', arguments: store);
  }

  /// Open Google Maps
  void openMap() async {

    final url = Uri.parse(
      "https://www.google.com/maps/search/?api=1&query=Anna+Nagar",
    );

    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  /// MARK STORE AS DELIVERED
  void markDelivered(DeliveryModel store) {

    store.status = DeliveryStatus.delivered;

    deliveries.refresh();

    Get.snackbar(
      "Delivery Complete",
      "${store.storeName} marked as delivered",
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
