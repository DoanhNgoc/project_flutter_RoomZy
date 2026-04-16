import 'package:flutter/material.dart';
import 'add_room_screen.dart';
import 'services_screen.dart';
import 'properties_list_screen.dart';

enum RoomStatus { available, rented, fixing }

class RoomModel {
  final String number;
  final String price;
  final RoomStatus status;
  const RoomModel({
    required this.number,
    required this.price,
    required this.status,
  });
}

class LandlordHousesScreen extends StatefulWidget {
  /// Nếu null => dùng như cũ (standalone), khác null => hiển thị info của dãy
  final PropertyModel? property;

  const LandlordHousesScreen({super.key, this.property});

  @override
  State<LandlordHousesScreen> createState() => _LandlordHousesScreenState();
}

class _LandlordHousesScreenState extends State<LandlordHousesScreen> {
  int _filterIndex = 0;
  final _filters = ['Tất cả', 'Tầng 1', 'Tầng 2'];

  static const _rooms = [
    RoomModel(number: '101', price: '4.5M', status: RoomStatus.available),
    RoomModel(number: '102', price: '4.8M', status: RoomStatus.rented),
    RoomModel(number: '103', price: '4.5M', status: RoomStatus.fixing),
    RoomModel(number: '104', price: '4.5M', status: RoomStatus.rented),
    RoomModel(number: '105', price: '5.2M', status: RoomStatus.available),
    RoomModel(number: '106', price: '4.5M', status: RoomStatus.rented),
    RoomModel(number: '201', price: '4.5M', status: RoomStatus.rented),
    RoomModel(number: '202', price: '4.5M', status: RoomStatus.rented),
    RoomModel(number: '203', price: '4.8M', status: RoomStatus.available),
    RoomModel(number: '204', price: '4.5M', status: RoomStatus.rented),
  ];

  List<RoomModel> get _filtered {
    if (_filterIndex == 1)
      return _rooms.where((r) => r.number.startsWith('1')).toList();
    if (_filterIndex == 2)
      return _rooms.where((r) => r.number.startsWith('2')).toList();
    return _rooms;
  }

  // Có property truyền vào => hiển thị AppBar có nút back
  bool get _isFromList => widget.property != null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: _isFromList
          ? AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              leading: const BackButton(color: Color(0xFF111827)),
              title: Text(
                widget.property!.name,
                style: const TextStyle(
                  color: Color(0xFF1E3A8A),
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              actions: [
                // Nút Dịch vụ trên AppBar
                Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const LandlordServicesScreen(),
                      ),
                    ),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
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
                            size: 14,
                            color: Color(0xFF2563EB),
                          ),
                          SizedBox(width: 4),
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
                ),
              ],
            )
          : null,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Khi standalone (tab Houses) vẫn giữ header cũ + nút dịch vụ
              if (!_isFromList) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'QUẢN LÝ DÃY TRỌ',
                          style: TextStyle(
                            fontSize: 10,
                            color: Color(0xFF9CA3AF),
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.5,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Danh sách phòng',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF111827),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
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
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: const Color(0xFFDBEAFE),
                              ),
                            ),
                            child: const Row(
                              children: [
                                Icon(
                                  Icons.bolt_rounded,
                                  size: 14,
                                  color: Color(0xFF2563EB),
                                ),
                                SizedBox(width: 4),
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
                        const SizedBox(width: 8),
                        _buildAddBtn(),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),
              ] else ...[
                const SizedBox(height: 4),
              ],

              _buildFilterRow(),
              const SizedBox(height: 14),
              _buildHouseCard(),
              const SizedBox(height: 14),
              _buildLegend(),
              const SizedBox(height: 12),
              _buildRoomGrid(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAddBtn() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF2563EB),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Row(
        children: [
          Icon(Icons.add, color: Colors.white, size: 14),
          SizedBox(width: 4),
          Text(
            'Thêm dãy',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterRow() {
    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) {
          final on = i == _filterIndex;
          return GestureDetector(
            onTap: () => setState(() => _filterIndex = i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              decoration: BoxDecoration(
                color: on ? const Color(0xFF2563EB) : const Color(0xFFF3F4F6),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                _filters[i],
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: on ? Colors.white : const Color(0xFF6B7280),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHouseCard() {
    final p = widget.property;
    return Container(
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
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFF2563EB),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    p?.initials ?? 'MĐ',
                    style: TextStyle(
                      fontSize: p != null ? 20 : 9,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p?.name ?? 'Chung cư mini B – Bình Thạnh',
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
                          size: 12,
                          color: Color(0xFF3B82F6),
                        ),
                        const SizedBox(width: 3),
                        Expanded(
                          child: Text(
                            p?.address ?? '24/10 Điện Biên Phủ, Bình Thạnh',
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
                  ],
                ),
              ),
              const Icon(
                Icons.keyboard_arrow_down,
                color: Color(0xFF3B82F6),
                size: 20,
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFF0F2F5)),
            ),
            child: Row(
              children: [
                _buildHouseStat(
                  'Tổng phòng',
                  p?.totalRooms.toString() ?? '24',
                  const Color(0xFF111827),
                ),
                _buildHouseStat(
                  'Đang thuê',
                  p?.rentedRooms.toString() ?? '18',
                  const Color(0xFF2563EB),
                ),
                _buildHouseStat(
                  'Trống',
                  p?.availableRooms.toString() ?? '4',
                  const Color(0xFF22C55E),
                  isLast: true,
                ),
              ],
            ),
          ),
        ],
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

  Widget _buildLegend() {
    return Row(
      children: [
        _legendItem(const Color(0xFF22C55E), 'Trống'),
        const SizedBox(width: 20),
        _legendItem(const Color(0xFF2563EB), 'Đã thuê'),
        const SizedBox(width: 20),
        _legendItem(const Color(0xFFEF4444), 'Sửa chữa'),
      ],
    );
  }

  Widget _legendItem(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: const TextStyle(
            fontSize: 9,
            color: Color(0xFF6B7280),
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _buildRoomGrid() {
    final rooms = _filtered;
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1.5,
      ),
      itemCount: rooms.length + 1,
      itemBuilder: (_, i) {
        if (i == 0) return _buildAddRoomTile();
        return _buildRoomCard(rooms[i - 1]);
      },
    );
  }

  Widget _buildAddRoomTile() {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const LandlordAddRoomScreen()),
      ),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: const Color(0xFFD1D5DB),
            width: 2,
            style: BorderStyle.solid,
          ),
          borderRadius: BorderRadius.circular(18),
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add, size: 22, color: Color(0xFF9CA3AF)),
            SizedBox(height: 6),
            Text(
              'THÊM',
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.w700,
                color: Color(0xFF9CA3AF),
                letterSpacing: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRoomCard(RoomModel room) {
    Color dotColor;
    Color borderColor;
    Color bgColor;
    Widget statusIcon;

    switch (room.status) {
      case RoomStatus.rented:
        dotColor = const Color(0xFF2563EB);
        borderColor = const Color(0xFFBFDBFE);
        bgColor = const Color(0xFFEFF6FF);
        statusIcon = const Icon(
          Icons.person_outline,
          size: 16,
          color: Color(0xFF3B82F6),
        );
        break;
      case RoomStatus.fixing:
        dotColor = const Color(0xFFEF4444);
        borderColor = const Color(0xFFE5E7EB);
        bgColor = Colors.white;
        statusIcon = const Icon(
          Icons.build_outlined,
          size: 16,
          color: Color(0xFFEF4444),
        );
        break;
      case RoomStatus.available:
        dotColor = const Color(0xFF22C55E);
        borderColor = const Color(0xFFE5E7EB);
        bgColor = Colors.white;
        statusIcon = const SizedBox.shrink();
        break;
    }

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bgColor,
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                room.number,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF111827),
                ),
              ),
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: dotColor,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'GIÁ THUÊ',
                    style: TextStyle(
                      fontSize: 8,
                      color: Color(0xFF9CA3AF),
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    room.price,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF111827),
                    ),
                  ),
                ],
              ),
              statusIcon,
            ],
          ),
        ],
      ),
    );
  }
}
