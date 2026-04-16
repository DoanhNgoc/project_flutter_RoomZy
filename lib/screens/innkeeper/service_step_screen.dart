import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class LandlordServiceStepScreen extends StatefulWidget {
  const LandlordServiceStepScreen({super.key});

  @override
  State<LandlordServiceStepScreen> createState() => _LandlordServiceStepScreenState();
}

class _LandlordServiceStepScreenState extends State<LandlordServiceStepScreen> {
  // Controller cho các dịch vụ
  final _dienController = TextEditingController(text: '3,500');
  final _nuocController = TextEditingController(text: '20,000');
  final _internetController = TextEditingController(text: '100,000');
  final _racController = TextEditingController(text: '30,000');

  // Danh sách quy định
  final List<Map<String, dynamic>> _rules = [
    {'label': 'Không hút thuốc', 'icon': Icons.no_drinks_outlined, 'selected': false},
    {'label': 'Không thú cưng', 'icon': Icons.pets_outlined, 'selected': true},
    {'label': 'Giới hạn người', 'icon': Icons.people_outline, 'selected': false},
    {'label': 'Giờ giấc tự do', 'icon': Icons.access_time, 'selected': true},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black87),
        title: const Text(
          'Thêm phòng: Dịch vụ',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            _buildHeader(),
            const SizedBox(height: 30),
            
            _buildSectionTitle(Icons.bolt, 'CẤU HÌNH DỊCH VỤ'),
            const SizedBox(height: 16),
            _buildServiceField('ĐIỆN (VNĐ/KWH)', '3,500', 'kWh', _dienController),
            _buildServiceField('NƯỚC (VNĐ/M³)', '20,000', 'm³', _nuocController),
            _buildServiceField('INTERNET (VNĐ/THÁNG)', '100,000', 'Tháng', _internetController),
            _buildServiceField('RÁC (VNĐ/THÁNG)', '30,000', 'Tháng', _racController),
            
            const SizedBox(height: 24),
            _buildSectionTitle(Icons.gavel_outlined, 'QUY ĐỊNH PHÒNG'),
            const SizedBox(height: 16),
            _buildRulesWrap(),
            
            const SizedBox(height: 16),
            _buildAddMoreRule(),
            
            const SizedBox(height: 30),
            _buildInfoBox(),
            const SizedBox(height: 40),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomButtons(),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('BƯỚC 2/2', style: TextStyle(color: Color(0xFF2563EB), fontWeight: FontWeight.bold, fontSize: 12)),
            SizedBox(height: 4),
            Text('Dịch vụ & Quy định', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
          ],
        ),
        Row(
          children: [
            Container(width: 24, height: 4, decoration: BoxDecoration(color: Colors.blue.withOpacity(0.2), borderRadius: BorderRadius.circular(2))),
            const SizedBox(width: 4),
            Container(width: 40, height: 4, decoration: BoxDecoration(color: const Color(0xFF2563EB), borderRadius: BorderRadius.circular(2))),
          ],
        )
      ],
    );
  }

  Widget _buildSectionTitle(IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, size: 18, color: const Color(0xFF2563EB)),
        const SizedBox(width: 8),
        Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFF1E3A8A), letterSpacing: 0.5)),
      ],
    );
  }

  Widget _buildServiceField(String label, String hint, String unit, TextEditingController controller) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFF64748B))),
                TextField(
                  controller: controller,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    isDense: true,
                    border: InputBorder.none,
                    hintText: hint,
                    hintStyle: const TextStyle(color: Color(0xFFCBD5E1)),
                  ),
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          Text(unit, style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildRulesWrap() {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: _rules.map((rule) {
        bool selected = rule['selected'];
        return FilterChip(
          label: Text(rule['label']),
          avatar: Icon(rule['icon'], size: 16, color: selected ? Colors.white : Colors.black54),
          selected: selected,
          onSelected: (val) => setState(() => rule['selected'] = val),
          backgroundColor: const Color(0xFFF8FAFC),
          selectedColor: const Color(0xFF2563EB),
          checkmarkColor: Colors.white,
          labelStyle: TextStyle(
            color: selected ? Colors.white : Colors.black87,
            fontWeight: selected ? FontWeight.bold : FontWeight.normal,
            fontSize: 13,
          ),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8), side: BorderSide(color: selected ? Colors.transparent : const Color(0xFFE2E8F0))),
        );
      }).toList(),
    );
  }

  Widget _buildAddMoreRule() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: const TextField(
        decoration: InputDecoration(
          hintText: 'Thêm quy định khác...',
          hintStyle: TextStyle(fontSize: 13, color: Color(0xFF94A3B8)),
          border: InputBorder.none,
          suffixIcon: Icon(Icons.add_circle, color: Color(0xFF2563EB), size: 20),
        ),
      ),
    );
  }

  Widget _buildInfoBox() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF6FF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info, color: Color(0xFF3B82F6), size: 20),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'Thông tin này giúp khách thuê dễ dàng ra quyết định và giảm thiểu các thắc mắc không cần thiết.',
              style: TextStyle(color: Color(0xFF1E40AF), fontSize: 12, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomButtons() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 30),
      decoration: const BoxDecoration(color: Colors.white),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFF1F5F9),
                foregroundColor: Colors.black87,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Quay lại', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 2,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2563EB),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Hoàn tất', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}