import 'package:flutter/material.dart';

class BuildOrderItem extends StatelessWidget {
  final Map<String, dynamic> order ;
  final bool isDarkMode ;
  const BuildOrderItem({super.key, required this.order,  this.isDarkMode= false});

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    IconData statusIcon;

    switch (order['status']) {
      case -1: // awaitingApproval
        statusColor = Colors.orange;
        statusIcon = Icons.hourglass_empty;
        break;

      case 0: // inProgress
        statusColor = Colors.blue;
        statusIcon = Icons.autorenew;
        break;

      case 1: // inTheWay
        statusColor = Colors.purple;
        statusIcon = Icons.local_shipping;
        break;

      case 2: // wasReceived
        statusColor = Colors.green;
        statusIcon = Icons.check_circle;
        break;

      case 3: // Cancelled
        statusColor = Colors.red;
        statusIcon = Icons.cancel;
        break;

      default:
        statusColor = Colors.grey;
        statusIcon = Icons.help_outline;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.grey[700] : Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              statusIcon,
              color: statusColor,
              size: 20,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  order['id'],
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isDarkMode ? Colors.white : Colors.grey[800],
                  ),
                ),
                Text(
                  order['customer'],
                  style: TextStyle(
                    fontSize: 12,
                    color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '\$${order['amount']}',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? Colors.white : Colors.grey[800],
                ),
              ),
              Text(
                order['date'],
                style: TextStyle(
                  fontSize: 11,
                  color: isDarkMode ? Colors.grey[500] : Colors.grey[500],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
