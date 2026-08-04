import 'package:flutter/material.dart';

import '../../../../utils/constants/colors.dart';

class BillingSummary extends StatelessWidget {
  const BillingSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      decoration: const BoxDecoration(
        color: Color(0xff1A1F2B),
        border: Border(
          top: BorderSide(color: Colors.white10),
          bottom: BorderSide(color: Colors.white10),
        ),
      ),
      child: Row(
        children: const [

          Expanded(
            child: _SummaryItem(
              value: "₹3.88 L",
              title: "Total Billed",
            ),
          ),

          Expanded(
            child: _SummaryItem(
              value: "₹2.48 L",
              title: "Collected",
            ),
          ),

          Expanded(
            child: _SummaryItem(
              value: "₹87.5 K",
              title: "Pending",
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  const _SummaryItem({
    required this.value,
    required this.title,
  });

  final String value;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [

        Text(
          value,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: UColors.primary,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 6),

        Text(
          title,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}