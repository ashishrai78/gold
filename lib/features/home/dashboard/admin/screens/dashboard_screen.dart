import 'package:flutter/material.dart';
import 'package:gold/common/widgets/texts/sectionHeading_widget.dart';
import 'package:gold/utils/constants/colors.dart';
import 'package:gold/utils/constants/sizes.dart';

import '../widgets/dashboardstates_widget.dart';
import '../widgets/gold_rate_card.dart';
import '../widgets/pending_approval_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: UColors.darkerBg,
      appBar: AppBar(
        backgroundColor: UColors.darkerBg,
        centerTitle: true,
        //leading: Drawer(),
        title: Text('Dashboard', style: Theme.of(context).textTheme.headlineMedium,),
        actions: [IconButton(onPressed: (){}, icon: Icon(Icons.notifications_active_outlined))],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(USizes.md),
          child: Column(
            children: [
              SizedBox(height: USizes.spaceBtwInputFields,),
              /// Profile Icon
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: UColors.primary,
                    child: Icon(Icons.person_2_outlined, color: UColors.black,),
                  ),
                  SizedBox(width: 10,),
                  Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text('Welcome, Admin', style: Theme.of(context).textTheme.headlineSmall,),
                      Text('ORAM Gold Loan System', style: Theme.of(context).textTheme.labelSmall,),
                    ],
                  )
                ],
              ),

              /// Dashboard Status
              SizedBox(height: USizes.spaceBtwInputFields,),
              Column(
                children: [
                  Row(
                    children: [
                      /// for Appraisals
                      Expanded(
                        child: DashboardStatsWidget(
                          title: "Total Appraisals",
                          value: "1,248",
                          subtitle: "This Month",
                          valueColor: UColors.primary,
                        ),
                      ),
                      /// for Total Value
                      const SizedBox(width: 14),
                      Expanded(
                        child: DashboardStatsWidget(
                          title: "Total Value",
                          value: "₹42.85 Cr",
                          subtitle: "This Month",
                          valueColor: UColors.primary,
                        ),
                      ),
                      /// for Today info
                      const SizedBox(width: 14),
                      Expanded(
                        child: DashboardStatsWidget(
                          title: "Today's",
                          value: "24",
                          subtitle: "Today",
                          valueColor: UColors.primary,
                        ),
                      ),
                    ],
                  ),

                  /// OverRole Info - pending/paid/fail
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: DashboardStatsWidget(
                          value: "18",
                          subtitle: "Pending",
                          valueColor: Colors.orange,
                          borderColor: Colors.orange.withOpacity(.4),
                          backgroundColor: const Color(0xff2B2418),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: DashboardStatsWidget(
                          value: "985",
                          subtitle: "Paid",
                          valueColor: Colors.greenAccent,
                          borderColor: Colors.green.withOpacity(.4),
                          backgroundColor: const Color(0xff10261E),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: DashboardStatsWidget(
                          value: "07",
                          subtitle: "Failed",
                          valueColor: Colors.redAccent,
                          borderColor: Colors.red.withOpacity(.4),
                          backgroundColor: const Color(0xff2A1818),
                        ),
                      ),
                    ],
                  ),

                  /// Total Summary
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: DashboardStatsWidget(
                          title: "Active Loans",
                          value: "312",
                          subtitle: "Currently Running",
                          valueColor: UColors.primary,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: DashboardStatsWidget(
                          title: "Collection Summary",
                          value: "₹18.4 L",
                          subtitle: "Collected This Month",
                          valueColor: UColors.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              /// Gold Rate Card
              SizedBox(height: USizes.spaceBtwSections,),
              GoldRateCard(),

              /// Approvals card
              SizedBox(height: USizes.spaceBtwSections,),
              USectionHeading(title: 'Pending Approvals'),
              PendingApprovalCard(),
              SizedBox(height: 10,),
              PendingApprovalCard(),
              SizedBox(height: 10,),
              PendingApprovalCard(),
            ],
          ),
        ),
      ),
    );
  }
}
