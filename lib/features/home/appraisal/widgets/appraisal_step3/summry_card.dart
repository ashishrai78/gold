import 'package:flutter/material.dart';

import '../../../../../utils/constants/colors.dart';

class SummaryCard extends StatelessWidget {
  const SummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xff1A1F2B),
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Column(
        children: [

          _SummaryTile(
            title: "Customer",
            value: "Rahul Sharma",
          ),

          Divider(),

          _SummaryTile(
            title: "Items",
            value: "3",
          ),

          Divider(),

          _SummaryTile(
            title: "Market Value",
            value: "₹2,45,000",
          ),

          Divider(),

          _SummaryTile(
            title: "Eligible Loan",
            value: "₹1,83,750",
            valueColor: UColors.primary,
          ),
        ],
      ),
    );
  }
}

class _SummaryTile extends StatelessWidget {
  final String title;
  final String value;
  final Color valueColor;

  const _SummaryTile({
    required this.title,
    required this.value,
    this.valueColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
      const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [

          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.grey,
              ),
            ),
          ),

          Text(
            value,
            style: TextStyle(
              color: valueColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}