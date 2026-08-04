import 'package:flutter/material.dart';

import '../../../../utils/constants/colors.dart';

class BillingCard extends StatelessWidget {
  const BillingCard({
    super.key,
    this.isPaid = true,
  });

  final bool isPaid;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xff1A1F2B),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.white10,
        ),
      ),
      child: Column(
        children: [

          ///---------------- Header ----------------

          Row(
            children: [

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      "Invoice #INV-2025-0456",
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      "Ramesh Kumar",
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: isPaid
                      ? Colors.green.withOpacity(.12)
                      : Colors.orange.withOpacity(.12),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Text(
                  isPaid ? "Paid" : "Unpaid",
                  style: TextStyle(
                    color: isPaid
                        ? Colors.green
                        : Colors.orange,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          Divider(
            color: Colors.white.withOpacity(.08),
          ),

          const SizedBox(height: 18),

          ///---------------- Details ----------------

          Row(
            children: [

              Expanded(
                child: _info(
                  context,
                  "Date",
                  "18 May 2025",
                ),
              ),

              Expanded(
                child: _info(
                  context,
                  "GST",
                  "18%",
                ),
              ),

              Expanded(
                child: _info(
                  context,
                  "Amount",
                  "₹1,51,452",
                  valueColor: UColors.primary,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          ///---------------- Buttons ----------------

          Row(
            children: [

              Expanded(
                child: _button(
                  icon: Icons.download_outlined,
                  title: "PDF",
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: _button(
                  icon: Icons.share_outlined,
                  title: "Share",
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: _button(
                  icon: Icons.print_outlined,
                  title: "Print",
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _info(
      BuildContext context,
      String title,
      String value, {
        Color? valueColor,
      }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Text(
          title,
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(
            color: Colors.grey,
          ),
        ),

        const SizedBox(height: 6),

        Text(
          value,
          style: Theme.of(context)
              .textTheme
              .titleSmall
              ?.copyWith(
            fontWeight: FontWeight.bold,
            color: valueColor,
          ),
        ),
      ],
    );
  }

  Widget _button({
    required IconData icon,
    required String title,
  }) {
    return SizedBox(
      child: OutlinedButton.icon(
        onPressed: () {},

        style: OutlinedButton.styleFrom(
          side: const BorderSide(
            color: Colors.white12,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),

        icon: Icon(
          icon,
          size: 15,
          color: UColors.primary,
        ),

        label: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}