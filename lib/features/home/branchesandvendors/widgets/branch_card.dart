import 'package:flutter/material.dart';

import '../../../../utils/constants/colors.dart';

class BranchCard extends StatelessWidget {
  const BranchCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xff1A1F2B),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.white10,
        ),
      ),
      child: Row(
        children: [
          ///================ Icon =================
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(.12),
              borderRadius: BorderRadius.circular(13)
            ),
            child: const Icon(
              Icons.route_outlined,
              color: Colors.blue,
              size: 24,
            ),
          ),

          const SizedBox(width: 16),
          ///================ Details =================
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Main Branch",
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold,),
                ),

                const SizedBox(height: 5),

                Text(
                  "12 MG Road, Bangalore",
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(color: Colors.grey,),
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    const Icon(Icons.person_outline, size: 16, color: Colors.grey,),

                    const SizedBox(width: 5),

                    Text(
                      "Manager : Suresh Patel",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey,),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                Row(
                  children: [
                    /// Appraisal Badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(.12),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: const Text(
                        "128 Appraisals",
                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    /// Growth
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(.12),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.trending_up, color: Colors.green, size: 15,),

                          SizedBox(width: 4),

                          Text(
                            "+12%",
                            style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 12,),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 12),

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
              size: 12,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}