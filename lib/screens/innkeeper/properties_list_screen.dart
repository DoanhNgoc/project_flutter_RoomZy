import 'package:flutter/material.dart';
import 'houses_screen.dart';
import 'services_screen.dart';

class PropertyModel {
  final String id;
  final String name;
  final String address;
  final String description;
  final int totalRooms;
  final int rentedRooms;
  final int availableRooms;
  final String initials;

  const PropertyModel({
    required this.id,
    required this.name,
    required this.address,
    this.description = '',
    required this.totalRooms,
    required this.rentedRooms,
    required this.availableRooms,
    required this.initials,
  });

  PropertyModel copyWith({
    String? name,
    String? address,
    String? description,
    int? totalRooms,
    int? rentedRooms,
    int? availableRooms,
    String? initials,
  }) {
    return PropertyModel(
      id: id,
      name: name ?? this.name,
      address: address ?? this.address,
      description: description ?? this.description,
      totalRooms: totalRooms ?? this.totalRooms,
      rentedRooms: rentedRooms ?? this.rentedRooms,
      availableRooms: availableRooms ?? this.availableRooms,
      initials: initials ?? this.initials,
    );
  }
}

class LandlordPropertiesListScreen extends StatefulWidget {
  const LandlordPropertiesListScreen({super.key});

  @override
  State<LandlordPropertiesListScreen> createState() =>
      _LandlordPropertiesListScreenState();
}

class _LandlordPropertiesListScreenState
    extends State<LandlordPropertiesListScreen> {
  final List<PropertyModel> _properties = [
    const PropertyModel(
      id: '1',
      name: 'Chung cư mini B – Bình Thạnh',
      address: '24/10 Điện Biên Phủ, Bình Thạnh',
      description: 'Chung cư mini tiện nghi, gần trung tâm.',
      totalRooms: 24,
      rentedRooms: 18,
      availableRooms: 4,
      initials: 'B',
    ),
  ];

  void _openAddDialog({PropertyModel? editing}) {
    final nameCtrl = TextEditingController(text: editing?.name ?? '');
    final addressCtrl = TextEditingController(text: editing?.address ?? '');
    final descCtrl = TextEditingController(text: editing?.description ?? '');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Container(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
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
              const SizedBox(height: 20),
              Text(
                editing == null ? 'Thêm dãy trọ mới' : 'Chỉnh sửa dãy trọ',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 20),
              _buildSheetField('TÊN DÃY TRỌ', 'VD: Chung cư mini A', nameCtrl),
              const SizedBox(height: 12),
              _buildSheetField(
                'ĐỊA CHỈ',
                'VD: 24/10 Điện Biên Phủ',
                addressCtrl,
              ),
              const SizedBox(height: 12),
              _buildSheetField(
                'MÔ TẢ',
                'Mô tả ngắn về dãy trọ (tùy chọn)',
                descCtrl,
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
                        _properties.add(
                          PropertyModel(
                            id: DateTime.now().millisecondsSinceEpoch
                                .toString(),
                            name: nameCtrl.text.trim(),
                            address: addressCtrl.text.trim(),
                            description: descCtrl.text.trim(),
                            totalRooms: 0,
                            rentedRooms: 0,
                            availableRooms: 0,
                            initials: nameCtrl.text.trim().isNotEmpty
                                ? nameCtrl.text.trim()[0].toUpperCase()
                                : '?',
                          ),
                        );
                      } else {
                        final idx = _properties.indexWhere(
                          (p) => p.id == editing.id,
                        );
                        if (idx != -1) {
                          _properties[idx] = editing.copyWith(
                            name: nameCtrl.text.trim(),
                            address: addressCtrl.text.trim(),
                            description: descCtrl.text.trim(),
                            initials: nameCtrl.text.trim().isNotEmpty
                                ? nameCtrl.text.trim()[0].toUpperCase()
                                : editing.initials,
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
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(
                    editing == null ? 'Thêm dãy trọ' : 'Lưu thay đổi',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSheetField(
    String label,
    String hint,
    TextEditingController ctrl,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            color: Color(0xFF9CA3AF),
            letterSpacing: 0.8,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: ctrl,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Color(0xFF111827),
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(fontSize: 13, color: Color(0xFFD1D5DB)),
            filled: true,
            fillColor: const Color(0xFFF9FAFB),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 14,
            ),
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
              borderSide: const BorderSide(
                color: Color(0xFF2563EB),
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _confirmDelete(PropertyModel p) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'Xóa dãy trọ?',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
        content: Text(
          'Bạn có chắc muốn xóa "${p.name}" không? Hành động này không thể hoàn tác.',
          style: const TextStyle(fontSize: 13, color: Color(0xFF6B7280)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Hủy',
              style: TextStyle(color: Color(0xFF6B7280)),
            ),
          ),
          TextButton(
            onPressed: () {
              setState(() => _properties.removeWhere((x) => x.id == p.id));
              Navigator.pop(context);
            },
            child: const Text(
              'Xóa',
              style: TextStyle(
                color: Color(0xFFEF4444),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'QUẢN LÝ',
                        style: TextStyle(
                          fontSize: 10,
                          color: Color(0xFF9CA3AF),
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.5,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Dãy trọ của tôi',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF111827),
                        ),
                      ),
                    ],
                  ),
                  // Nút Dịch vụ
                  GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const LandlordServicesScreen(),
                      ),
                    ),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: const Color(0xFFDBEAFE)),
                      ),
                      child: const Row(
                        children: [
                          Icon(
                            Icons.bolt_rounded,
                            size: 15,
                            color: Color(0xFF2563EB),
                          ),
                          SizedBox(width: 5),
                          Text(
                            'Dịch vụ',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF2563EB),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                '${_properties.length} dãy trọ đang quản lý',
                style: const TextStyle(fontSize: 12, color: Color(0xFF9CA3AF)),
              ),
              const SizedBox(height: 20),

              // Danh sách dãy trọ
              ..._properties.map((p) => _buildPropertyCard(p)),

              // Nút thêm dãy trọ
              const SizedBox(height: 4),
              GestureDetector(
                onTap: () => _openAddDialog(),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: const Color(0xFFD1D5DB),
                      width: 1.5,
                    ),
                  ),
                  child: const Column(
                    children: [
                      Icon(
                        Icons.add_circle_outline,
                        size: 26,
                        color: Color(0xFF9CA3AF),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Thêm dãy trọ mới',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF9CA3AF),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPropertyCard(PropertyModel p) {
    final occupancyPct = p.totalRooms > 0 ? p.rentedRooms / p.totalRooms : 0.0;

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => LandlordHousesScreen(property: p)),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFEFF6FF),
          border: Border.all(color: const Color(0xFFBFDBFE)),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Row(
              children: [
                // Avatar initials
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFF2563EB),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Center(
                    child: Text(
                      p.initials,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        p.name,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1E3A8A),
                        ),
                      ),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          const Icon(
                            Icons.location_on_outlined,
                            size: 11,
                            color: Color(0xFF3B82F6),
                          ),
                          const SizedBox(width: 3),
                          Expanded(
                            child: Text(
                              p.address,
                              style: const TextStyle(
                                fontSize: 10,
                                color: Color(0xFF3B82F6),
                                fontWeight: FontWeight.w600,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      if (p.description.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          p.description,
                          style: const TextStyle(
                            fontSize: 11,
                            color: Color(0xFF6B7280),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
                // Menu 3 chấm
                PopupMenuButton<String>(
                  icon: const Icon(
                    Icons.more_vert,
                    color: Color(0xFF3B82F6),
                    size: 20,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  onSelected: (val) {
                    if (val == 'edit') _openAddDialog(editing: p);
                    if (val == 'delete') _confirmDelete(p);
                  },
                  itemBuilder: (_) => [
                    const PopupMenuItem(
                      value: 'edit',
                      child: Row(
                        children: [
                          Icon(
                            Icons.edit_outlined,
                            size: 16,
                            color: Color(0xFF2563EB),
                          ),
                          SizedBox(width: 8),
                          Text('Chỉnh sửa', style: TextStyle(fontSize: 13)),
                        ],
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Row(
                        children: [
                          Icon(
                            Icons.delete_outline,
                            size: 16,
                            color: Color(0xFFEF4444),
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Xóa dãy trọ',
                            style: TextStyle(
                              fontSize: 13,
                              color: Color(0xFFEF4444),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 14),
            // Stats bar
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFF0F2F5)),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      _buildHouseStat(
                        'Tổng phòng',
                        p.totalRooms.toString(),
                        const Color(0xFF111827),
                      ),
                      _buildHouseStat(
                        'Đang thuê',
                        p.rentedRooms.toString(),
                        const Color(0xFF2563EB),
                      ),
                      _buildHouseStat(
                        'Trống',
                        p.availableRooms.toString(),
                        const Color(0xFF22C55E),
                        isLast: true,
                      ),
                    ],
                  ),
                  if (p.totalRooms > 0) ...[
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: occupancyPct,
                        minHeight: 5,
                        backgroundColor: const Color(0xFFE5E7EB),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          Color(0xFF2563EB),
                        ),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        'Tỷ lệ lấp đầy ${(occupancyPct * 100).toStringAsFixed(0)}%',
                        style: const TextStyle(
                          fontSize: 9,
                          color: Color(0xFF9CA3AF),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHouseStat(
    String label,
    String value,
    Color valueColor, {
    bool isLast = false,
  }) {
    return Expanded(
      child: Container(
        decoration: isLast
            ? null
            : const BoxDecoration(
                border: Border(right: BorderSide(color: Color(0xFFF0F2F5))),
              ),
        child: Column(
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 9,
                color: Color(0xFF9CA3AF),
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: valueColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
