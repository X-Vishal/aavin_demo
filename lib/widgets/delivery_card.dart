import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:khel_suchna/models/delivery_model.dart';
import '../controllers/delivery_controller.dart';

class DeliveryCard extends StatelessWidget {
  final String number;
  final String storeName;
  final String address;
  final int delivered;
  final int total;
  final int trayCollected;
  final DeliveryStatus status;

  const DeliveryCard({
    super.key,
    required this.number,
    required this.storeName,
    required this.address,
    required this.delivered,
    required this.total,
    required this.trayCollected,
    required this.status,
  });

  bool get isDelivered => status == DeliveryStatus.delivered;
  bool get isCurrent => status == DeliveryStatus.delivering;

  Color getStatusColor() {
    switch (status) {
      case DeliveryStatus.delivered:
        return Colors.green;
      case DeliveryStatus.delivering:
        return Colors.blue;
      case DeliveryStatus.pending:
        return Colors.grey;
    }
  }

  String getStatusText() {
    switch (status) {
      case DeliveryStatus.delivered:
        return "Delivered";
      case DeliveryStatus.delivering:
        return "To Deliver";
      case DeliveryStatus.pending:
        return "Pending";
    }
  }

  Color getCardColor() {
    if (status == DeliveryStatus.delivering) return Colors.blue.shade50;
    if (status == DeliveryStatus.pending) return Colors.grey.shade200;
    return Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<DeliveryController>();

    return GestureDetector(
      onTap: () {
        final store = controller.deliveries.firstWhere(
              (element) => element.number == number,
        );

        controller.openStoreDetails(store);
      },

      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: getCardColor(),
          borderRadius: BorderRadius.circular(16),
          border: isCurrent ? Border.all(color: Colors.blue, width: 1.5) : null,
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 6,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// TOP ROW
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// NUMBER BOX
                Container(
                  height: 60,
                  width: 60,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: getStatusColor(),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    number,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 28,
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                /// STORE INFO
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              storeName,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 22,
                                color: Colors.black,
                              ),
                            ),
                          ),

                          Container(
                            height: 26,
                            width: 26,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isDelivered
                                  ? Colors.green
                                  : Colors.grey.shade300,
                            ),
                            child: Icon(
                              Icons.check,
                              size: 18,
                              color: isDelivered ? Colors.white : Colors.grey,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 4),

                      Text(
                        address,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            Divider(
              thickness: 1,
              color: Colors.grey.shade300,
            ),

            const SizedBox(height: 14),

            /// DELIVERY ROW
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.local_shipping,
                      size: 18,
                      color: isDelivered || isCurrent ? Colors.blue : Colors.grey,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      "Delivery",
                      style: TextStyle(
                        color: !isDelivered && !isCurrent ? Colors.grey : Colors.black,
                      ),
                    ),
                  ],
                ),
                Text(
                  "$delivered/$total",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: !isDelivered && !isCurrent ? Colors.grey : Colors.black,
                  ),
                )
              ],
            ),

            const SizedBox(height: 8),

            /// TRAY COLLECT
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.inventory_2,
                      size: 18,
                      color: isDelivered || isCurrent ? Colors.orange : Colors.grey,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      "Tray Collect",
                      style: TextStyle(
                        color: !isDelivered && !isCurrent ? Colors.grey : Colors.black,
                      ),
                    ),
                  ],
                ),
                Text(
                  "$trayCollected/$total",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: !isDelivered && !isCurrent ? Colors.grey : Colors.black,
                  ),
                )
              ],
            ),

            const SizedBox(height: 18),

            /// STATUS + DIRECTIONS
            Row(
              children: [

                Container(
                  height: 24,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: getStatusColor().withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    getStatusText(),
                    style: TextStyle(
                      color: getStatusColor(),
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),

                const Spacer(),

                GestureDetector(
                  onTap: isCurrent || isDelivered ? controller.openMap : null,
                  child: Container(
                    height: 30,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: getStatusColor().withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.directions, size: 18, color: getStatusColor()),
                        const SizedBox(width: 6),
                        Text(
                          "Directions",
                          style: TextStyle(
                            color: getStatusColor(),
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
