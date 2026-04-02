import 'package:flutter/material.dart';
import 'package:project_thue_phong_tro/models/Users.dart';
import 'package:project_thue_phong_tro/widgets/AppBar/AppbarOwner.dart';
import 'package:project_thue_phong_tro/widgets/Footer/FooterOwner.dart';

class HomeOwner extends StatefulWidget {
  final Users user;

  const HomeOwner({super.key, required this.user});

  @override
  State<HomeOwner> createState() => _HomeOwnerState();
}

class _HomeOwnerState extends State<HomeOwner> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarOwner(name: widget.user.name),

      body: Stack(
        children: [
          // Nội dung chính
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text("Email: ${widget.user.email}"),
          ),

          // Footer
          FooterOwner(
            selectedIndex: selectedIndex,
            onTap: (index) {
              setState(() {
                selectedIndex = index;
              });
            },
          ),
        ],
      ),
    );
  }
}
