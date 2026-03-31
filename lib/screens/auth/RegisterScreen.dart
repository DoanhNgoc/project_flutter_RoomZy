import 'package:flutter/material.dart';
import 'package:project_thue_phong_tro/widgets/Footer/RegisterFooter.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
      ),

      // 👇 BODY SCROLL
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Tạo tài khoản",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text(
              "Bắt đầu quản lý phòng trọ của bạn",
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 20),

            // Toggle
            Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Center(child: Text("Người thuê")),
                    ),
                  ),
                  Expanded(child: Center(child: Text("Chủ cho thuê"))),
                ],
              ),
            ),

            const SizedBox(height: 20),

            buildInput("Họ và tên"),
            buildInput("Email"),
            buildInput("Số điện thoại"),
            buildInput("Mật khẩu", isPassword: true),
          ],
        ),
      ),
      // 👇 Footer
      bottomNavigationBar: RegisterFooter(),
    );
  }

  Widget buildInput(String label, {bool isPassword = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        obscureText: isPassword,
        decoration: InputDecoration(
          hintText: label,
          filled: true,
          fillColor: Colors.grey.shade100,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          suffixIcon: isPassword ? const Icon(Icons.visibility_off) : null,
        ),
      ),
    );
  }
}
