import 'package:flutter/material.dart';

class AppbarOwner extends StatelessWidget implements PreferredSizeWidget {
  final String name;

  const AppbarOwner({super.key, required this.name});

  @override
  Size get preferredSize => const Size.fromHeight(100); // chiều cao appbar

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      flexibleSpace: Padding(
        padding: const EdgeInsets.fromLTRB(24, 50, 24, 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.blueAccent[700],
                    borderRadius: BorderRadius.circular(12),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.blueAccent,
                        blurRadius: 6,
                        offset: const Offset(0, 2.5),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.home_outlined, color: Colors.white),
                ),
                const SizedBox(width: 12),
                const Text(
                  "RoomZy",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            Text(name, style: const TextStyle(color: Colors.black)),
          ],
        ),
      ),
    );
  }
}
