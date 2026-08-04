import 'package:flutter/material.dart';

import '../../../../utils/constants/colors.dart';

class VendorCard extends StatelessWidget {
  const VendorCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0xff1A1F2B),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.white10,
        ),
      ),
      child: Row(
        children: [
          ///================ Vendor Icon =================
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.orange.withOpacity(.12),
              borderRadius: BorderRadius.circular(13)
            ),
            child: const Icon(
              Icons.people_alt_outlined,
              color: Colors.orange,
              size: 23,
            ),
          ),

          const SizedBox(width: 16),

          ///================ Details =================

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Srinivasa Jewellers", style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold,),
                ),
                const SizedBox(height: 2),
                Text("Koramangala, Bangalore", style: Theme.of(context).textTheme.labelMedium?.copyWith(color: Colors.grey,)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.workspace_premium_outlined, color: Colors.grey, size: 16,),
                    const SizedBox(width: 5),
                    Text(
                      "Gold Appraisal Partner",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey,),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                Row(
                  mainAxisSize: .max,
                  children: [
                    /// Commission Badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: UColors.primary.withOpacity(.10),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: const Text(
                        "2.5% Commission",
                        style: TextStyle(
                          color: UColors.primary,
                          fontWeight: FontWeight.w600,
                          fontSize: 10,
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    /// Transactions

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(.10),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: const Row(
                        children: [
                          Icon(
                            Icons.swap_horiz,
                            color: Colors.green,
                            size: 13,
                          ),

                          SizedBox(width: 4),

                          Text(
                            "340 Transactions",
                            style: TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.w600,
                              fontSize: 10,
                              overflow: TextOverflow.ellipsis
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 10),

          ///================ Arrow =================

          Container(
            width: 25,
            height: 25,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.05),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.arrow_forward_ios,
              color: Colors.white,
              size: 12,
            ),
          ),
        ],
      ),
    );
  }
}