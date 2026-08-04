import 'package:flutter/material.dart';

class PhotoCard extends StatelessWidget {
  final int index;

  const PhotoCard({
    super.key,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // Image Picker Later
      },
      borderRadius: BorderRadius.circular(18),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xff1A1F2B),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: Colors.white12,
          ),
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Icon(
              Icons.camera_alt_outlined,
              size: 42,
              color: Colors.grey,
            ),

            SizedBox(height: 12),

            Text(
              "Add Photo",
              style: TextStyle(
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}