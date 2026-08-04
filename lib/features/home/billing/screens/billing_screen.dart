import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gold/common/widgets/appbar/appbar.dart';
import 'package:gold/common/widgets/buttons/back_button.dart';
import 'package:gold/features/home/billing/controllers/billing_controller.dart';
import '../../../../utils/constants/colors.dart';
import '../widgets/billing_card.dart';
import '../widgets/billing_filter_widget.dart';
import '../widgets/billing_summary.dart';

class BillingScreen extends StatelessWidget{
  const BillingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BillingController());
    return Scaffold(
      backgroundColor: const Color(0xff0F141C),
      appBar: UAppBar(
        leadingWidget: UBackButton(),
        title: 'Billing',
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: InkWell(
              onTap: (){},
              child: Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  color: UColors.primaryLight,
                  borderRadius: BorderRadius.circular(12)
                ),
                child: Icon(Icons.add),
              ),
            ),
          )
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Filter
              const BillingFilterWidget(),
              const SizedBox(height: 20),
              // Summary
              const BillingSummary(),
              const SizedBox(height: 20),
              
              // Invoice List

              Obx(() {
                switch (controller.selectedFilter.value) {
                  case BillingFilter.all:
                    return const Column(
                      children: [BillingCard(isPaid: true,),
                        BillingCard(isPaid: false,),
                        BillingCard(isPaid: true,),
                      ],
                    );

                  case BillingFilter.paid:
                    return const Column(
                      children: [
                        BillingCard(isPaid: true,),
                        BillingCard(isPaid: true,),
                      ],
                    );

                  case BillingFilter.unpaid:

                    return const Column(
                      children: [
                        BillingCard(isPaid: false,),
                        BillingCard(isPaid: false,),
                      ],
                    );

                  case BillingFilter.refunded:

                    return Container(
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(
                        vertical: 70,
                      ),
                      child: Column(
                        children: [
                          Icon(
                            Icons.receipt_long_outlined,
                            size: 70,
                            color: Colors.grey.shade600,
                          ),

                          const SizedBox(height: 20),

                          Text(
                            "No Refunded Invoices",
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            "Refunded invoices will appear here.",
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    );
                }
              }),
            ],
          ),
        ),
      ),
    );
  }
}