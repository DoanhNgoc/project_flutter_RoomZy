import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

enum ServiceUnit { kwh, m3, month, person }

class ServiceModel {
  final String id;
  final String name;
  final String price;
  final ServiceUnit unit;
  final IconData icon;
  bool isActive;

  ServiceModel({
    required this.id,
    required this.name,
    required this.price,
    required this.unit,
    required this.icon,
    this.isActive = true,
  });

  ServiceModel copyWith({
    String? name,
    String? price,
    ServiceUnit? unit,
    IconData? icon,
    bool? isActive,
  }) {
    return ServiceModel(
      id: id,
      name: name ?? this.name,
      price: price ?? this.price,
      unit: unit ?? this.unit,
      icon: icon ?? this.icon,
      isActive: isActive ?? this.isActive,
    );
  }
}

String _unitLabel(ServiceUnit u) {
  switch (u) {
    case ServiceUnit.kwh:
      return 'đ/kWh';
    case ServiceUnit.m3:
      return 'đ/m³';
    case ServiceUnit.month:
      return 'đ/tháng';
    case ServiceUnit.person:
      return 'đ/người';
  }
}

String _unitShort(ServiceUnit u) {
  switch (u) {
    case ServiceUnit.kwh:
      return 'kWh';
    case ServiceUnit.m3:
      return 'm³';
    case ServiceUnit.month:
      return 'Tháng';
    case ServiceUnit.person:
      return 'Người';
  }
}

class LandlordServicesScreen extends StatefulWidget {
  const LandlordServicesScreen({super.key});

  @override
  State<LandlordServicesScreen> createState() =>
      _LandlordServicesScreenState();
}

class _LandlordServicesScreenState extends State<LandlordServicesScreen> {
  final List<ServiceModel> _services = [
    ServiceModel(
      id: '1',
      name: 'Điện',
      price: '3,500',
      unit: ServiceUnit.kwh,
      icon: Icons.bolt_rounded,
      isActive: true,
    ),
    ServiceModel(
      id: '2',
      name: 'Nước',
      price: '20,000',
      unit: ServiceUnit.m3,
      icon: Icons.water_drop_outlined,
      isActive: true,
    ),
    ServiceModel(
      id: '3',
      name: 'Internet',
      price: '100,000',
      unit: ServiceUnit.month,
      icon: Icons.wifi_rounded,
      isActive: true,
    ),
    ServiceModel(
      id: '4',
      name: 'Rác',
      price: '30,000',
      unit: ServiceUnit.month,
      icon: Icons.delete_outline_rounded,
      isActive: true,
    ),
    ServiceModel(
      id: '5',
      name: 'Trông xe',
      price: '100,000',
      unit: ServiceUnit.person,
      icon: Icons.local_parking_outlined,
      isActive: false,
    ),
  ];

  // Danh sách icon gợi ý
  static const _iconOptions = [
    Icons.bolt_rounded,
    Icons.water_drop_outlined,
    Icons.wifi_rounded,
    Icons.delete_outline_rounded,
    Icons.local_parking_outlined,
    Icons.cleaning_services_outlined,
    Icons.security_outlined,
    Icons.elevator_outlined,
    Icons.fitness_center_outlined,
    Icons.pool_outlined,
    Icons.camera_alt_outlined,
    Icons.local_fire_department_outlined,
  ];

  void _openServiceSheet({ServiceModel? editing}) {
    final nameCtrl = TextEditingController(text: editing?.name ?? '');
    final priceCtrl = TextEditingController(text: editing?.price ?? '');
    ServiceUnit selectedUnit = editing?.unit ?? ServiceUnit.month;
    IconData selectedIcon =
        editing?.icon ?? Icons.bolt_rounded;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => StatefulBuilder(
        builder: (ctx, setSheetState) => Padding(
          padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom),
          child: Container(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius:
                  BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE5E7EB),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  editing == null ? 'Thêm dịch vụ mới' : 'Chỉnh sửa dịch vụ',
                  style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF111827)),
                ),
                const SizedBox(height: 20),

                // Chọn icon
                const Text(
                  'BIỂU TƯỢNG',
                  style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF9CA3AF),
                      letterSpacing: 0.8),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 52,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _iconOptions.length,
                    separatorBuilder: (_, __) =>
                        const SizedBox(width: 8),
                    itemBuilder: (_, i) {
                      final ic = _iconOptions[i];
                      final isSelected = ic == selectedIcon;
                      return GestureDetector(
                        onTap: () =>
                            setSheetState(() => selectedIcon = ic),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFF2563EB)
                                : const Color(0xFFF3F4F6),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(ic,
                              size: 22,
                              color: isSelected
                                  ? Colors.white
                                  : const Color(0xFF9CA3AF)),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),

                // Tên dịch vụ
                _buildSheetField(
                    'TÊN DỊCH VỤ', 'VD: Điện, Nước, Internet...', nameCtrl),
                const SizedBox(height: 12),

                // Đơn giá và đơn vị
                Row(
                  children: [
                    Expanded(
                      child: _buildSheetField(
                          'ĐƠN GIÁ (VNĐ)', '0', priceCtrl,
                          isNumber: true),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'ĐƠN VỊ TÍNH',
                            style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF9CA3AF),
                                letterSpacing: 0.8),
                          ),
                          const SizedBox(height: 6),
                          Container(
                            height: 50,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF9FAFB),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                  color: const Color(0xFFE5E7EB)),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<ServiceUnit>(
                                value: selectedUnit,
                                isExpanded: true,
                                style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF111827)),
                                onChanged: (v) {
                                  if (v != null)
                                    setSheetState(
                                        () => selectedUnit = v);
                                },
                                items: ServiceUnit.values
                                    .map((u) => DropdownMenuItem(
                                          value: u,
                                          child: Text(_unitShort(u)),
                                        ))
                                    .toList(),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () {
                      if (nameCtrl.text.trim().isEmpty) return;
                      setState(() {
                        if (editing == null) {
                          _services.add(ServiceModel(
                            id: DateTime.now()
                                .millisecondsSinceEpoch
                                .toString(),
                            name: nameCtrl.text.trim(),
                            price: priceCtrl.text.trim(),
                            unit: selectedUnit,
                            icon: selectedIcon,
                            isActive: true,
                          ));
                        } else {
                          final idx = _services
                              .indexWhere((s) => s.id == editing.id);
                          if (idx != -1) {
                            _services[idx] = editing.copyWith(
                              name: nameCtrl.text.trim(),
                              price: priceCtrl.text.trim(),
                              unit: selectedUnit,
                              icon: selectedIcon,
                            );
                          }
                        }
                      });
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2563EB),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                    child: Text(
                      editing == null ? 'Thêm dịch vụ' : 'Lưu thay đổi',
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSheetField(
      String label, String hint, TextEditingController ctrl,
      {bool isNumber = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: Color(0xFF9CA3AF),
                letterSpacing: 0.8)),
        const SizedBox(height: 6),
        TextField(
          controller: ctrl,
          keyboardType:
              isNumber ? TextInputType.number : TextInputType.text,
          inputFormatters:
              isNumber ? [FilteringTextInputFormatter.allow(RegExp(r'[0-9,]'))] : null,
          style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(0xFF111827)),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle:
                const TextStyle(fontSize: 13, color: Color(0xFFD1D5DB)),
            filled: true,
            fillColor: const Color(0xFFF9FAFB),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide:
                  const BorderSide(color: Color(0xFF2563EB), width: 1.5),
            ),
          ),
        ),
      ],
    );
  }

  void _confirmDelete(ServiceModel s) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Xóa dịch vụ?',
            style:
                TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
        content: Text(
          'Bạn có chắc muốn xóa dịch vụ "${s.name}" không?',
          style:
              const TextStyle(fontSize: 13, color: Color(0xFF6B7280)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Hủy',
                style: TextStyle(color: Color(0xFF6B7280))),
          ),
          TextButton(
            onPressed: () {
              setState(() => _services.removeWhere((x) => x.id == s.id));
              Navigator.pop(context);
            },
            child: const Text('Xóa',
                style: TextStyle(
                    color: Color(0xFFEF4444),
                    fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final activeServices =
        _services.where((s) => s.isActive).toList();
    final inactiveServices =
        _services.where((s) => !s.isActive).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Color(0xFF111827)),
        title: const Text(
          'Quản lý Dịch vụ',
          style: TextStyle(
            color: Color(0xFF1E3A8A),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: GestureDetector(
              onTap: () => _openServiceSheet(),
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFF2563EB),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.add, color: Colors.white, size: 14),
                    SizedBox(width: 4),
                    Text(
                      'Thêm',
                      style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Banner tóm tắt
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF2563EB),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF2563EB).withOpacity(0.25),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                children: [
                  _buildSummaryTile(
                      '${_services.length}', 'Tổng dịch vụ'),
                  _buildDivider(),
                  _buildSummaryTile(
                      '${activeServices.length}', 'Đang bật'),
                  _buildDivider(),
                  _buildSummaryTile(
                      '${inactiveServices.length}', 'Đã tắt'),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Dịch vụ đang bật
            if (activeServices.isNotEmpty) ...[
              _buildSectionHeader(
                  Icons.check_circle_outline, 'ĐANG HOẠT ĐỘNG',
                  color: const Color(0xFF16A34A)),
              const SizedBox(height: 10),
              ...activeServices.map((s) => _buildServiceCard(s)),
              const SizedBox(height: 8),
            ],

            // Dịch vụ đã tắt
            if (inactiveServices.isNotEmpty) ...[
              _buildSectionHeader(
                  Icons.pause_circle_outline, 'ĐÃ TẮT',
                  color: const Color(0xFF9CA3AF)),
              const SizedBox(height: 10),
              ...inactiveServices.map((s) => _buildServiceCard(s)),
            ],

            // Thông tin gợi ý
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF6FF),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline,
                      color: Color(0xFF3B82F6), size: 18),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Dịch vụ đã tắt sẽ không xuất hiện trong hóa đơn mới. Bật/tắt bằng toggle bên phải mỗi dịch vụ.',
                      style: TextStyle(
                          color: Color(0xFF1E40AF),
                          fontSize: 12,
                          height: 1.5),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryTile(String value, String label) {
    return Expanded(
      child: Column(
        children: [
          Text(value,
              style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: Colors.white)),
          const SizedBox(height: 2),
          Text(label,
              style: const TextStyle(
                  fontSize: 10,
                  color: Colors.white70,
                  fontWeight: FontWeight.w600),
              textAlign: TextAlign.center),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      width: 1,
      height: 36,
      color: Colors.white.withOpacity(0.25),
      margin: const EdgeInsets.symmetric(horizontal: 8),
    );
  }

  Widget _buildSectionHeader(IconData icon, String title,
      {required Color color}) {
    return Row(
      children: [
        Icon(icon, size: 15, color: color),
        const SizedBox(width: 6),
        Text(
          title,
          style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: color,
              letterSpacing: 0.5),
        ),
      ],
    );
  }

  Widget _buildServiceCard(ServiceModel s) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: s.isActive ? Colors.white : const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: s.isActive
              ? const Color(0xFFF0F2F5)
              : const Color(0xFFE5E7EB),
        ),
        boxShadow: s.isActive
            ? [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 8,
                )
              ]
            : [],
      ),
      child: Row(
        children: [
          // Icon dịch vụ
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: s.isActive
                  ? const Color(0xFFEFF6FF)
                  : const Color(0xFFF3F4F6),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              s.icon,
              size: 22,
              color: s.isActive
                  ? const Color(0xFF2563EB)
                  : const Color(0xFFD1D5DB),
            ),
          ),
          const SizedBox(width: 12),

          // Tên và đơn giá
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  s.name,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: s.isActive
                        ? const Color(0xFF111827)
                        : const Color(0xFF9CA3AF),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '${s.price} ${_unitLabel(s.unit)}',
                  style: TextStyle(
                    fontSize: 11,
                    color: s.isActive
                        ? const Color(0xFF2563EB)
                        : const Color(0xFFD1D5DB),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          // Nút sửa
          GestureDetector(
            onTap: () => _openServiceSheet(editing: s),
            child: Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: const Color(0xFFF3F4F6),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.edit_outlined,
                  size: 16, color: Color(0xFF6B7280)),
            ),
          ),
          const SizedBox(width: 8),

          // Nút xóa
          GestureDetector(
            onTap: () => _confirmDelete(s),
            child: Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: const Color(0xFFFEF2F2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.delete_outline,
                  size: 16, color: Color(0xFFEF4444)),
            ),
          ),
          const SizedBox(width: 8),

          // Toggle bật/tắt
          Switch(
            value: s.isActive,
            onChanged: (val) {
              setState(() => s.isActive = val);
            },
            activeColor: const Color(0xFF2563EB),
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ],
      ),
    );
  }
}
