import 'package:flutter/material.dart';
import 'package:gold/common/widgets/texts/sectionHeading_widget.dart';
import 'package:gold/features/home/dashboard/user/widgets/slot_booking_card..dart';
import 'package:gold/utils/constants/colors.dart';
import 'package:gold/utils/constants/sizes.dart';

import '../../admin/widgets/dashboardstates_widget.dart';
import '../../admin/widgets/gold_rate_card.dart';


class UserDashboardScreen extends StatelessWidget {
  const UserDashboardScreen({super.key});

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
                      title: "Today",
                      value: "24",
                      subtitle: "Appraisals done",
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
                      subtitle: "Completed",
                      valueColor: Colors.greenAccent,
                      borderColor: Colors.green.withOpacity(.4),
                      backgroundColor: const Color(0xff10261E),
                    ),
                  ),
                ],
              ),
            ],
          ),

              /// Gold Rate Card
              SizedBox(height: USizes.spaceBtwSections,),
              GoldRateCard(isEditAble: false),

              /// Approvals card
              SizedBox(height: USizes.spaceBtwSections,),
              USectionHeading(title: 'My Slot Bookings Today', showActionButton: false,),
              SizedBox(height: USizes.spaceBtwInputFields,),
              SlotBookingCard()

            ],
          ),
        ),
      ),
    );
  }
}
