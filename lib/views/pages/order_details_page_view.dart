import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/models/order_model.dart';
import 'package:flutter/material.dart';

class OrderDetailsPage extends StatelessWidget {
  final OrderModel order;
  const OrderDetailsPage(this.order);

  String get _formattedDate {
    return '${order.createdAt.day.toString().padLeft(2, '0')}-'
        '${order.createdAt.month.toString().padLeft(2, '0')}-'
        '${order.createdAt.year}';
  }

  int get _totalItems =>
      order.items.fold(0, (sum, item) => sum + item.quantity);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
        title: const Text(
          'Order Details',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
        actions: [IconButton(icon: const Icon(Icons.search), onPressed: () {})],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        children: [
          const SizedBox(height: 8),

          // order number + date
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Order №${order.id.substring(0, 7)}',
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                _formattedDate,
                style: TextStyle(fontSize: 13, color: Colors.grey[400]),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // tracking number + status
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    'Tracking number: ',
                    style: TextStyle(fontSize: 13, color: Colors.grey[500]),
                  ),
                  Text(
                    order.id.toUpperCase().substring(0, 10),
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Text(
                order.status[0].toUpperCase() + order.status.substring(1),
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: statusColor(order.status),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Text(
            '${order.items.length} items',
            style: TextStyle(fontSize: 13, color: Color(0XFF222222)),
          ),

          const SizedBox(height: 14),

          // items list
          ...order.items.map(
            (item) => Container(
              margin: const EdgeInsets.only(bottom: 24),
              height: 115,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.grey[200]!),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.horizontal(
                      left: Radius.circular(8),
                    ),
                    child: CachedNetworkImage(
                      imageUrl: item.imageUrl,
                      width: 105,
                      fit: BoxFit.cover,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.title,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            // item.brand ?? '',
                            'Brand',
                            style: TextStyle(
                              fontSize: 11,
                              color: const Color(0XFF9B9B9B),
                            ),
                          ),

                          const SizedBox(height: 5),
                          Row(
                            children: [
                              Text(
                                'Color: ',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[500],
                                ),
                              ),
                              Text(
                                // item.color ?? 'Green',
                                'Green',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Text(
                                'Size: ',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[500],
                                ),
                              ),
                              Text(
                                item.size,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 5),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    'Units: ',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey[500],
                                    ),
                                  ),
                                  Text(
                                    '${item.quantity}',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.only(right: 12),
                                child: Text(
                                  '\$${item.price.toStringAsFixed(0)}',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

Color statusColor(String orderStatus) {
  switch (orderStatus) {
    case 'Delivered':
      return const Color(0xFF2AA952);
    case 'Cancelled':
      return Colors.red[600]!;
    case 'Processing':
      return const Color(0xFF854F0B);
    default:
      return Colors.grey[600]!;
  }
}

IconData statusIcon(String orderStatus) {
  switch (orderStatus) {
    case 'Delivered':
      return Icons.check_circle_outline;
    case 'Cancelled':
      return Icons.cancel_outlined;
    case 'processing':
      return Icons.autorenew;
    default:
      return Icons.access_time;
  }
}
