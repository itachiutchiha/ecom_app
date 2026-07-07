import 'package:ecommerce_app/controller/cubit/order_cubit.dart';
import 'package:ecommerce_app/models/order_model.dart';
import 'package:ecommerce_app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrderPageView extends StatelessWidget {
  const OrderPageView({super.key});

  final List<String> orderStatus = const [
    "Delivered",
    "Processing",
    "Cancelled",
  ];
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: RefreshIndicator(
        onRefresh: () async {
          await context.read<OrderCubit>().refreshOrders();
        },
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              // Search Icon Row
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  icon: const Icon(Icons.search, size: 28),
                  onPressed: () {},
                ),
              ),
              const Text(
                'My Orders',
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 24),
              // SizedBox(
              //   height: 30,
              //   child: ListView.builder(
              //     itemCount: 4,
              //     itemBuilder: (context, index) {
              //       return Text("");
              //     },
              //   ),
              // ),
              OrderFilterBar(),
              const SizedBox(height: 24),
              BlocBuilder<OrderCubit, OrderState>(
                builder: (context, state) {
                  if (state is OrderLoadingState) {
                    return Expanded(
                      child: Center(
                        child: CircularProgressIndicator(color: Colors.red),
                      ),
                    );
                  }
                  if (state is OrderFailurelState) {
                    return Expanded(
                      child: Center(child: Text(state.errorMessage)),
                    );
                  }
                  if (state is OrderLoadedState) {
                    if (state.orders.isEmpty) {
                      return Expanded(
                        child: Center(
                          child: Text(
                            'There Is No Order',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      );
                    }
                    return Expanded(
                      child: ListView.builder(
                        // padding: const EdgeInsets.all(16),
                        itemCount: state.filterdOrders.length,
                        itemBuilder: (context, index) =>
                            OrderCard(order: state.filterdOrders[index]),
                      ),
                    );
                  }
                  return SizedBox();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OrderCard extends StatelessWidget {
  final OrderModel order;
  const OrderCard({required this.order});
  Color get _statusColor {
    switch (order.status) {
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

  IconData get _statusIcon {
    switch (order.status) {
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

  String get _formattedDate {
    return '${order.createdAt.day.toString().padLeft(2, '0')}-'
        '${order.createdAt.month.toString().padLeft(2, '0')}-'
        '${order.createdAt.year}';
  }

  int get _totalQuantity =>
      order.items.fold(0, (sum, item) => sum + item.quantity);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // top row — order id + date
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Order №${order.id.substring(0, 7)}',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                _formattedDate,
                style: TextStyle(fontSize: 12, color: Colors.grey[400]),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // tracking number
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Tracking number:',
                style: TextStyle(fontSize: 13, color: Colors.grey[500]),
              ),
              Text(
                order.id.toUpperCase().substring(0, 10),
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),

          // quantity + total
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    'Quantity: ',
                    style: TextStyle(fontSize: 13, color: Colors.grey[500]),
                  ),
                  Text(
                    '$_totalQuantity',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    'Total amount: ',
                    style: TextStyle(fontSize: 13, color: Colors.grey[500]),
                  ),
                  Text(
                    '\$${order.totalPrice.toStringAsFixed(0)}',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 14),

          // bottom row — details button + status
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              OutlinedButton(
                //=> Navigator.pushNamed(
                //   context,
                //   AppRoutes.orderStatusRoute,
                //   arguments: order.id,
                // ),
                onPressed: () {
                  Navigator.of(context, rootNavigator: true).pushNamed(
                    AppRoutes.orderDetailsPageRoute,
                    arguments: order,
                  );
                },
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  side: BorderSide(color: Colors.grey[300]!),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                ),
                child: const Text('Details', style: TextStyle(fontSize: 13)),
              ),

              Row(
                children: [
                  Icon(_statusIcon, size: 16, color: _statusColor),
                  const SizedBox(width: 5),
                  Text(
                    order.status[0].toUpperCase() + order.status.substring(1),
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: _statusColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class OrderFilterBar extends StatefulWidget {
  const OrderFilterBar({Key? key}) : super(key: key);

  @override
  State<OrderFilterBar> createState() => _OrderFilterBarState();
}

class _OrderFilterBarState extends State<OrderFilterBar> {
  // Local list of your order statuses
  final List<String> statuses = ["All", "Delivered", "Processing", "Cancelled"];
  String selectedStatus =
      "All"; // Default selected value matching your screenshot

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 30, // Matches the vertical constraint of the pills
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: statuses.length,
        // padding: const EdgeInsets.symmetric(horizontal: 16),
        itemBuilder: (context, index) {
          final status = statuses[index];
          return Padding(
            padding: const EdgeInsets.only(
              right: 12,
            ), // Spacing between capsule buttons
            child: StatusFilterPill(
              label: status,
              isSelected: selectedStatus == status,
              onTap: () {
                setState(() {
                  selectedStatus = status;
                });
                print('woooooooow');
                context.read<OrderCubit>().filterOrders(status);
              },
            ),
          );
        },
      ),
    );
  }
}

class StatusFilterPill extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const StatusFilterPill({
    Key? key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        height: 30,
        width: 100,
        duration: const Duration(milliseconds: 200),
        // padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
        decoration: BoxDecoration(
          // Active state uses the deep matte black from your screenshot, inactive uses a light gray
          color: isSelected ? const Color(0xFF1E1E1E) : const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(30), // Perfect capsule shape
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              // Switch text color dynamically
              color: isSelected ? Colors.white : Colors.black87,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
