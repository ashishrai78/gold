import 'package:flutter/material.dart';
import 'package:gold/features/home/appraisal/controllers/new_appraisal_controller.dart';
import 'package:gold/features/home/appraisal/widgets/appraisal_step2/purity_card.dart';
import 'package:gold/features/home/appraisal/widgets/appraisal_step2/weight_card.dart';

import 'hallmark_card.dart';
import 'market_value_card.dart';


class AppraisalStep2 extends StatelessWidget {
  const AppraisalStep2({super.key, required this.controller});

  final NewAppraisalController controller;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        WeightCard(controller: controller,),

        SizedBox(height: 18),

        HallmarkCard(controller: controller,),

        SizedBox(height: 18),

        MarketValueCard(controller: controller,),

      ],
    );
  }
}