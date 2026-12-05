import 'package:flutter/material.dart';
import 'package:tusky/features/view_task/presentation/screens/view_task_screen.dart';

class ItemCard extends StatelessWidget {
  final String title;
  final String description;
  final VoidCallback onTap;

  const ItemCard({super.key, required this.title, required this.description, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 14),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontFamily: "Inter",
                          fontSize: 17,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        description,
                        style: TextStyle(fontSize: 13, color: Colors.black),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                const Icon(Icons.arrow_forward_ios, size: 14),
              ],
            ),
            Divider(thickness: 1, color: Colors.black),
          ],
        ),
      ),
    );
  }
}
