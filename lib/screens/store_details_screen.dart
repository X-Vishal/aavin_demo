import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/delivery_controller.dart';
import '../models/delivery_model.dart';

class StoreDetailsScreen extends GetView<DeliveryController> {
  const StoreDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final DeliveryModel store = Get.arguments;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: Column(
        children: [

          /// HEADER
          Container(
            height: 220,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color(0xff1DA6C9),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [

                    GestureDetector(
                      onTap: () => Get.back(),
                      child: const CircleAvatar(
                        backgroundColor: Colors.white,
                        child: Icon(Icons.arrow_back),
                      ),
                    ),

                    const Spacer(),

                    const Text(
                      "aavin",
                      style: TextStyle(
                        fontSize: 28,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const Spacer(),

                    const Icon(Icons.location_on, color: Colors.white)
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          /// STORE CARD
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Colors.white,
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Row(
                children: [

                  /// STORE ICON BOX
                  Container(
                    height: 70,
                    width: 70,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.blue.shade50,
                      border: Border.all(color: Colors.blue),
                    ),
                    child: const Icon(
                      Icons.store,
                      size: 40,
                      color: Colors.blue,
                    ),
                  ),

                  const SizedBox(width: 12),

                  /// STORE INFO
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Text(
                          store.storeName,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          store.address,
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(6)),
                    child: Text("ID: ${store.number}"),
                  )
                ],
              ),
            ),
          ),

          const SizedBox(height: 25),

          /// PRODUCTS
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Text(
                  "Products to Deliver",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                /// TABLE HEADER
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Item",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "Trays",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),

                const Divider(),

                /// PRODUCT LIST
                ...store.products.map(
                      (product) => productRow(
                    product.name,
                    product.trays.toString(),
                  ),
                ),

                const SizedBox(height: 20),

                /// TOTAL TRAYS
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    "Total Trays to Deliver ${store.products.fold(0, (sum, item) => sum + item.trays)}",
                    style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue),
                  ),
                ),

                const SizedBox(height: 30),

                /// GET DIRECTIONS
                /// GET DIRECTIONS
                GestureDetector(
                  onTap: controller.openMap,
                  child: Container(
                    width: double.infinity,
                    height: 48,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.blue),
                      color: Colors.blue.shade50,
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.navigation,
                          color: Colors.blue,
                          size: 22,
                        ),
                        SizedBox(width: 8),
                        Text(
                          "Get Directions",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.blue,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                /// MARK DELIVERED
                GestureDetector(
                  onTap: () {
                    controller.markDelivered(store);
                    Get.back();
                  },
                  child: Container(
                    width: double.infinity,
                    height: 48,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.green),
                      color: Colors.green.shade50,
                    ),
                    child: const Text(
                      "Mark as Delivered",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.green,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

              ],
            ),
          )
        ],
      ),
    );
  }

  Widget productRow(String name, String trays) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name),
          Text(
            trays,
            style: const TextStyle(fontWeight: FontWeight.bold),
          )
        ],
      ),
    );
  }
}
