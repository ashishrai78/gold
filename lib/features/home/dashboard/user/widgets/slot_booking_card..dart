import 'package:flutter/material.dart';


class SlotBookingCard extends StatelessWidget {
  const SlotBookingCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 14,
      ),
      decoration: BoxDecoration(
        color: const Color(0xff1A1F2B),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.white10,
        ),
      ),
      child: Column(
        children: const [

          _EmployeeTile(
            name: "Ramesh Kumar",
            time: "11:00 AM",
          ),

          Divider(
            color: Colors.white10,
            height: 24,
          ),

          _EmployeeTile(
            name: "Seetha Devi",
            time: "02:30 PM",
          ),
        ],
      ),
    );
  }
}

class _EmployeeTile extends StatelessWidget {
  const _EmployeeTile({
    required this.name,
    required this.time,
  });

  final String name;
  final String time;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [

        /// Calendar Icon
        Container(
          height: 34,
          width: 34,
          decoration: BoxDecoration(
            color: Colors.blue.withOpacity(.15),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.calendar_today_rounded,
            size: 16,
            color: Colors.blue,
          ),
        ),

        const SizedBox(width: 12),

        /// Name & Time
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(
                name,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                time,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),

        /// Check In Button
        SizedBox(
          height: 34,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              elevation: 0,
              backgroundColor: const Color(0xff103927),
              foregroundColor: Colors.greenAccent,
              padding: const EdgeInsets.symmetric(horizontal: 18),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: () {},
            child: const Text(
              "Check In",
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
        ),
      ],
    );
  }
}