import 'package:flutter/material.dart';

class CustomerSearchCard extends StatelessWidget {
  const CustomerSearchCard({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: const Color(0xff1A1F2B),
          borderRadius: BorderRadius.circular(18),
        ),
        child: const Row(
          children: [

            Icon(Icons.search),

            SizedBox(width: 12),

            Expanded(
              child: Text(
                "Search Existing Customer",
              ),
            ),

            Icon(Icons.arrow_forward_ios,size: 16),

          ],
        ),
      ),
    );
  }
}