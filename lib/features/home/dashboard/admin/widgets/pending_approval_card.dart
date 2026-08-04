import 'package:flutter/material.dart';

import '../../../../../utils/constants/colors.dart';

class PendingApprovalCard extends StatelessWidget {
  const PendingApprovalCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xff1A1F2B),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: Colors.white10,
            ),
          ),
          child: Row(
            children: [
              ///================ Left =================
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Ref ORAM123456791",
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700,),
                    ),

                    const SizedBox(height: 6),

                    RichText(text: TextSpan(style: Theme.of(context).textTheme.bodyMedium,
                        children: const [
                          TextSpan(text: "Ramesh Kumar - ", style: TextStyle(color: Colors.grey,),),

                          TextSpan(text: "₹1,05,000",
                            style: TextStyle(color: UColors.primary, fontWeight: FontWeight.bold,),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 12),

              ///================ Buttons =================


              Column(
                children: [

                  _actionButton(
                    title: "Approve",
                    icon: Icons.check,
                    color: Colors.green,
                    onTap: () {},
                  ),

                  const SizedBox(height: 10),

                  _actionButton(
                    title: "Reject",
                    icon: Icons.close,
                    color: Colors.red,
                    onTap: () {},
                  ),
                ],
              )
            ],
          ),
        ),
      ],
    );
  }

  Widget _actionButton({
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      height: 38,
      width: 130,
      child: OutlinedButton.icon(
        style: OutlinedButton.styleFrom(
          foregroundColor: color,
          side: BorderSide(
            color: color.withOpacity(.5),
          ),
          backgroundColor: color.withOpacity(.08),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
          ),
        ),
        onPressed: onTap,
        icon: Icon(
          icon,
          size: 16,
        ),
        label: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}