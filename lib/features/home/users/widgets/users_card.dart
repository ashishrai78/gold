import 'package:flutter/material.dart';

import '../../../../utils/constants/colors.dart';

enum UserType {
  superAdmin,
  admin,
  branch,
  appraiser,
}

class UserCard extends StatelessWidget {
  const UserCard({
    super.key,
    required this.name,
    required this.initials,
    required this.role,
    required this.lastActive,
    required this.appraisals,
  });

  final String name;
  final String initials;
  final UserType role;
  final String lastActive;
  final int appraisals;

  @override
  Widget build(BuildContext context) {
    final roleData = _roleData(role);

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xff1A1F2B),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.white10,
        ),
      ),
      child: Row(
        children: [

          /// Avatar
          CircleAvatar(
            radius: 24,
            backgroundColor: roleData.avatarColor.withOpacity(.18),
            child: Text(
              initials,
              style: TextStyle(
                color: roleData.avatarColor,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ),

          const SizedBox(width: 14),

          /// User Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  name,
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: roleData.badgeColor.withOpacity(.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    roleData.title,
                    style: TextStyle(
                      color: roleData.badgeColor,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  "Last active : $lastActive",
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          /// Right Side
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [

              Text(
                "Appraisals",
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                "$appraisals",
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 14),

              InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: () {},
                child: Container(
                  height: 34,
                  width: 34,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(.05),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.more_horiz,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  _RoleData _roleData(UserType role) {
    switch (role) {
      case UserType.superAdmin:
        return const _RoleData(
          title: "Super Admin",
          avatarColor: Color(0xffD4AF37),
          badgeColor: Color(0xffD4AF37),
        );

      case UserType.admin:
        return const _RoleData(
          title: "Admin",
          avatarColor: Colors.blue,
          badgeColor: Colors.blue,
        );

      case UserType.branch:
        return const _RoleData(
          title: "Branch",
          avatarColor: Colors.teal,
          badgeColor: Colors.teal,
        );

      case UserType.appraiser:
        return const _RoleData(
          title: "Appraiser",
          avatarColor: Colors.grey,
          badgeColor: Colors.grey,
        );
    }
  }
}

class _RoleData {
  final String title;
  final Color avatarColor;
  final Color badgeColor;

  const _RoleData({
    required this.title,
    required this.avatarColor,
    required this.badgeColor,
  });
}