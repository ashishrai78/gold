import 'package:flutter/material.dart';

import '../../../../../utils/constants/colors.dart';
import '../../models/ornament_model.dart';

class OrnamentTile extends StatelessWidget {
  final OrnamentModel ornament;
  final VoidCallback onDelete;

  const OrnamentTile({
    super.key,
    required this.ornament,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xff1A1F2B),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.white10,
        ),
      ),

      child: Row(
        children: [
          Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              color: UColors.primary.withOpacity(.10),
              borderRadius: BorderRadius.circular(12),
            ),

            child: const Icon(
              Icons.diamond_outlined,
              color: UColors.primary,
            ),

          ),

          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  ornament.category,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),

                ),

                const SizedBox(height: 5),

                Text("Weight: ${ornament.weight}g • ${ornament.purity}",
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          InkWell(
            onTap: onDelete,
            borderRadius: BorderRadius.circular(30),

            child: Container(
              height: 34,
              width: 34,
              decoration: const BoxDecoration(
                color: Color(0xff492727),
                shape: BoxShape.circle,
              ),

              child: const Icon(
                Icons.close,
                color: Colors.red,
                size: 18,
              ),
            ),
          ),
        ],
      ),
    );

  }

}