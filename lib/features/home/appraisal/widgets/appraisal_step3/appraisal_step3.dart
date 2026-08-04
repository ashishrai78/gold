import 'package:flutter/material.dart';
import 'package:gold/features/home/appraisal/widgets/appraisal_step3/photo_grid.dart';
import 'package:gold/features/home/appraisal/widgets/appraisal_step3/signature_card.dart';
import 'package:gold/features/home/appraisal/widgets/appraisal_step3/summry_card.dart';

import 'action_buttons.dart';


class AppraisalStep3 extends StatelessWidget {
  const AppraisalStep3({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [

        PhotoGrid(),

        SizedBox(height: 20),

        SignatureCard(),

        SizedBox(height: 20),

        SummaryCard(),

        SizedBox(height: 25),

        ActionButtons(),

      ],
    );
  }
}