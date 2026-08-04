import 'package:flutter/material.dart';

class SignatureCard extends StatelessWidget {
  const SignatureCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xff1A1F2B),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [

          const Row(
            children: [

              Text(
                "Customer Signature",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              Spacer(),

              Icon(Icons.draw),
            ],
          ),

          const Spacer(),

          Icon(
            Icons.gesture,
            color: Colors.grey.shade500,
            size: 60,
          ),

          const SizedBox(height: 10),

          const Text(
            "Tap to Capture Signature",
            style: TextStyle(
              color: Colors.grey,
            ),
          ),

          const Spacer(),
        ],
      ),
    );
  }
}