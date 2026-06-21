import 'package:ecommerce_app/controller/cubit/order_cubit.dart';
import 'package:ecommerce_app/models/order_model.dart';
import 'package:ecommerce_app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrderPageView extends StatelessWidget {
  const OrderPageView({super.key});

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
                    print('i am heree hahah');
                    return Expanded(
                      child: ListView.builder(
                        // padding: const EdgeInsets.all(16),
                        itemCount: state.orders.length,
                        itemBuilder: (context, index) =>
                            OrderCard(order: state.orders[index]),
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
      case 'delivered':
        return const Color(0xFF2AA952);
      case 'shipped':
        return const Color(0xFF0C447C);
      case 'processing':
        return const Color(0xFF854F0B);
      default:
        return Colors.grey[600]!;
    }
  }

  IconData get _statusIcon {
    switch (order.status) {
      case 'delivered':
        return Icons.check_circle_outline;
      case 'shipped':
        return Icons.local_shipping_outlined;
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
