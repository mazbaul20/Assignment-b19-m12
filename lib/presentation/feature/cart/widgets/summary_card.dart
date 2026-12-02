import 'package:flutter/material.dart';

class SummaryCard extends StatelessWidget {
  final String totalItems;
  final String subtotal;
  final String discount;
  final String finalTotal;

  const SummaryCard({
    super.key,
    required this.totalItems,
    required this.subtotal,
    required this.discount,
    required this.finalTotal,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: Column(
        children: [
          _summaryRow('Total Items:', totalItems),
          const SizedBox(height: 6),
          _summaryRow('Subtotal:', '৳$subtotal'),
          const SizedBox(height: 6),
          _summaryRow(
            'Discount (10% above ৳2000):',
            '- ৳$discount',
            valueColor: Colors.green.shade700,
          ),
          const Divider(height: 20, thickness: 1),
          _summaryRow(
            'Final Total:',
            '৳$finalTotal',
            isBold: true,
            fontSize: 18,
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(
      String label,
      String value, {
        bool isBold = false,
        double fontSize = 15,
        Color? valueColor,
      }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
            color: valueColor,
          ),
        ),
      ],
    );
  }
}
