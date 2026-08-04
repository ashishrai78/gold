import 'package:flutter/material.dart';

import '../../../../../utils/constants/colors.dart';


class GoldRateCard extends StatelessWidget {
  const GoldRateCard({super.key, this.isEditAble});

  final bool? isEditAble;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xff1A1F2B),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: Colors.white10,
        ),
      ),
      child: Column(
        children: [
          /// Header
          Row(
            children: [
              Text("Gold Rate (22KT)",
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold,),
              ),

              const Spacer(),

              Text(
                "Updated 10 mins ago",
                style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey,),
              ),
            ],
          ),

          const SizedBox(height: 18),

          /// Fixed Price
          Row(
            children: [
              Text("Fixed Price",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey,),
              ),

              const SizedBox(width: 10),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(.12),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.blue.withOpacity(.35),
                  ),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.sync,size: 14, color: Colors.blue,),

                    SizedBox(width: 4),

                    Text("Auto-Synced", style: TextStyle(color: Colors.blue, fontSize: 9, fontWeight: FontWeight.w600,),)
                  ],
                ),
              )
            ],
          ),

          const SizedBox(height: 18),

          /// Gold Silver
          Row(
            children: [
              Expanded(
                child: _priceWidget(context, title: "Gold (Per Gram)", value: "₹6,172",),),

              Expanded(
                child: _priceWidget(
                  context,
                  title: "Silver (Per Kg)",
                  value: "₹75,500",
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          Divider(
            color: Colors.white.withOpacity(.08),
          ),

          const SizedBox(height: 18),

          /// Selling
          Row(
            children: [
              Text(
                "Selling Price",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey,),
              ),

              const SizedBox(width: 8),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: UColors.primary.withOpacity(.08),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: UColors.primary.withOpacity(.35),
                  ),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.edit, size: 14, color: UColors.primary,),

                    SizedBox(width: 5),

                    Text("Admin Set",
                      style: TextStyle(color: UColors.primary, fontSize: 9, fontWeight: FontWeight.w600,),
                    )
                  ],
                ),
              )
            ],
          ),

          const SizedBox(height: 18),

          Row(
            children: [
              Expanded(
                child: _priceWidget(
                  context,
                  title: "Gold (Per Gram)",
                  value: "₹6,250",
                ),
              ),

              Expanded(
                child: _priceWidget(
                  context,
                  title: "Silver (Per Kg)",
                  value: "₹76,000",
                ),
              ),
            ],
          ),

          const SizedBox(height: 25),

          ///  Edit Button
          isEditAble == true ? OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(
                double.infinity,
                52,
              ),
              side: const BorderSide(
                color: UColors.primary,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            onPressed: () {},
            icon: const Icon(
              Icons.edit,
              color: UColors.primary,
            ),
            label: const Text(
              "Set Selling Price",
              style: TextStyle(
                color: UColors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ) : SizedBox()
        ],
      ),
    );
  }

  Widget _priceWidget(
      BuildContext context, {
        required String title,
        required String value,
      }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey,),
        ),

        const SizedBox(height: 8),

        Row(
          children: [
            Text(
              value,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: UColors.primary, fontWeight: FontWeight.bold,),
            ),

            const SizedBox(width: 6),

            const Icon(
              Icons.trending_up,
              color: Colors.green,
              size: 18,
            )
          ],
        ),
      ],
    );
  }
}