import 'package:flutter/material.dart';

import '../../../../../utils/constants/colors.dart';

class DashboardStatsWidget extends StatelessWidget {
  const DashboardStatsWidget({
    super.key,
    this.title,
    required this.value,
    required this.subtitle,
    required this.valueColor,
    this.borderColor,
    this.backgroundColor
  });

  final String? title;
  final String value;
  final String subtitle;
  final Color valueColor;
  final Color? borderColor;
  final Color? backgroundColor;


  @override
  Widget build(BuildContext context) {
    return Container(
      height: 130,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor ?? const Color(0xff1A1F2B),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: borderColor ?? Colors.white10,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          title != null ?
          Text(title!, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey,)): SizedBox(),

         //const Spacer(),

          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: valueColor,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: valueColor == UColors.primary
                  ? Colors.grey
                  : valueColor,
            ),
          ),
        ],
      ),
    );
  }

}

