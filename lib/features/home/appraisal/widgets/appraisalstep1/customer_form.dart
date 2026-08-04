import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gold/features/home/appraisal/controllers/new_appraisal_controller.dart';


class CustomerForm extends StatelessWidget {
  const CustomerForm({super.key, required this.controller});

  final NewAppraisalController controller;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xff1A1F2B),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [

          TextFormField(
            controller: controller.customerNameController,
            decoration: const InputDecoration(
              labelText: "Customer Name",
              prefixIcon: Icon(Icons.person),
            ),
          ),

          const SizedBox(height: 16),

          TextFormField(
            controller: controller.mobileController,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(
              labelText: "Mobile Number",
              prefixIcon: Icon(Icons.phone),
            ),
          ),

          const SizedBox(height: 16),

          Row(
            children: [

              Expanded(
                child: TextFormField(
                  controller: controller.aadhaarController,
                  decoration: const InputDecoration(
                    labelText: "Aadhaar",
                  ),
                ),
              ),

              const SizedBox(width: 15),

              Expanded(
                child: TextFormField(
                  controller: controller.panController,
                  decoration: const InputDecoration(
                    labelText: "PAN",
                  ),
                ),
              ),

            ],
          ),

        ],
      ),
    );
  }
}