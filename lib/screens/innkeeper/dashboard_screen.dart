import 'package:flutter/material.dart';

class LandlordDashboardScreen extends StatelessWidget {
  const LandlordDashboardScreen({super.key});

  static const _revenueData = [
    {'month': 'T1', 'value': 180},
    {'month': 'T2', 'value': 190},
    {'month': 'T3', 'value': 185},
    {'month': 'T4', 'value': 210},
    {'month': 'T5', 'value': 220},
    {'month': 'T6', 'value': 250},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildRevenueCard(),
              const SizedBox(height: 16),
              _buildStatsGrid(),
              const SizedBox(height: 16),
              _buildChartCard(),
              const SizedBox(height: 20),
              const Text(
                'Danh sách dãy trọ',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF111827)),
              ),
              const SizedBox(height: 12),
              _buildRoomBlock(
                name: 'Dãy trọ Quận 7',
                address: '12 Nguyễn Thị Thập, Q.7',
                total: 20,
                occupied: 17,
                color: const Color(0xFF2563EB),
              ),
              const SizedBox(height: 10),
              _buildRoomBlock(
                name: 'Nhà trọ Bình Thạnh',
                address: '45 Đinh Tiên Hoàng, BT',
                total: 15,
                occupied: 10,
                color: const Color(0xFF10B981),
              ),
              const SizedBox(height: 10),
              _buildRoomBlock(
                name: 'Khu trọ Gò Vấp',
                address: '8 Lê Đức Thọ, Gò Vấp',
                total: 12,
                occupied: 8,
                color: const Color(0xFFF59E0B),
              ),
              const SizedBox(height: 20),
              const Text(
                'Đánh giá từ khách hàng',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF111827)),
              ),
              const SizedBox(height: 12),
              _buildReviewCard(
                name: 'Nguyễn Văn An',
                room: 'Phòng 101 - Quận 7',
                stars: 5,
                comment: 'Phòng sạch sẽ, thoáng mát. Chủ nhà nhiệt tình, hỗ trợ nhanh chóng!',
                timeAgo: '2 giờ trước',
                avatarColor: const Color(0xFF2563EB),
                initials: 'AN',
              ),
              const SizedBox(height: 10),
              _buildReviewCard(
                name: 'Trần Thị Lan',
                room: 'Phòng 205 - Bình Thạnh',
                stars: 4,
                comment: 'Giá hợp lý, vị trí tiện lợi. Wifi hơi chậm nhưng nhìn chung ổn.',
                timeAgo: '1 ngày trước',
                avatarColor: const Color(0xFF10B981),
                initials: 'LT',
              ),
              const SizedBox(height: 10),
              _buildReviewCard(
                name: 'Lê Minh Khoa',
                room: 'Phòng 08 - Gò Vấp',
                stars: 5,
                comment: 'Môi trường yên tĩnh, phù hợp để học và làm việc. Rất hài lòng!',
                timeAgo: '3 ngày trước',
                avatarColor: const Color(0xFFF59E0B),
                initials: 'KL',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRevenueCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF2563EB),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: const Color(0xFF2563EB).withOpacity(0.25), blurRadius: 20, offset: const Offset(0, 6)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'TỔNG DOANH THU THÁNG NÀY',
            style: TextStyle(fontSize: 10, color: Color(0xBFFFFFFF), letterSpacing: 1.2, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('250.000.000đ',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: Colors.white, letterSpacing: -0.5)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text('+12.5%',
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.white)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid() {
    return Row(
      children: [
        Expanded(child: _buildStatCard('Phòng trống', '12', '/85', const Color(0xFF111827), const Color(0xFF9CA3AF))),
        const SizedBox(width: 10),
        Expanded(child: _buildStatCard('Hợp đồng', '5', ' mới', const Color(0xFF2563EB), const Color(0xFF3B82F6))),
        const SizedBox(width: 10),
        Expanded(child: _buildStatCard('Chưa thu', '8', ' bill', const Color(0xFFEF4444), const Color(0xFFF87171))),
      ],
    );
  }

  Widget _buildStatCard(String label, String value, String sub, Color valueColor, Color subColor) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF0F2F5)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 6)],
      ),
      child: Column(
        children: [
          Text(label, style: const TextStyle(fontSize: 9, color: Color(0xFF9CA3AF), fontWeight: FontWeight.w700, letterSpacing: 0.5), textAlign: TextAlign.center),
          const SizedBox(height: 6),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(text: value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: valueColor)),
                TextSpan(text: sub, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: subColor)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChartCard() {
    const maxVal = 250.0;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF0F2F5)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 8)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Doanh thu 6 tháng',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF111827))),
              Text('Chi tiết',
                  style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF2563EB))),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 80,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: _revenueData.map((d) {
                final isLast = d['month'] == 'T6';
                final pct = (d['value'] as int) / maxVal;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Flexible(
                          child: FractionallySizedBox(
                            heightFactor: pct,
                            alignment: Alignment.bottomCenter,
                            child: Container(
                              decoration: BoxDecoration(
                                color: isLast ? const Color(0xFF2563EB) : const Color(0xFFBFDBFE),
                                borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(d['month'] as String,
                            style: const TextStyle(fontSize: 9, color: Color(0xFF9CA3AF), fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRoomBlock({
    required String name,
    required String address,
    required int total,
    required int occupied,
    required Color color,
  }) {
    final pct = occupied / total;
    final empty = total - occupied;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF0F2F5)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 6)],
      ),
      child: Row(
        children: [
          Container(
            width: 44, height: 44,
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
            child: Icon(Icons.apartment_rounded, color: color, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF111827))),
                const SizedBox(height: 2),
                Text(address, style: const TextStyle(fontSize: 10, color: Color(0xFF9CA3AF))),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: pct,
                    minHeight: 5,
                    backgroundColor: const Color(0xFFF0F2F5),
                    valueColor: AlwaysStoppedAnimation<Color>(color),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('$occupied/$total', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: color)),
              const SizedBox(height: 2),
              Text('$empty trống', style: const TextStyle(fontSize: 10, color: Color(0xFF9CA3AF))),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildReviewCard({
    required String name,
    required String room,
    required int stars,
    required String comment,
    required String timeAgo,
    required Color avatarColor,
    required String initials,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF0F2F5)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 6)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 38, height: 38,
                decoration: BoxDecoration(color: avatarColor, shape: BoxShape.circle),
                child: Center(child: Text(initials, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white))),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF111827))),
                    Text(room, style: const TextStyle(fontSize: 10, color: Color(0xFF9CA3AF))),
                  ],
                ),
              ),
              Text(timeAgo, style: const TextStyle(fontSize: 10, color: Color(0xFF9CA3AF))),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: List.generate(5, (i) => Icon(
              i < stars ? Icons.star_rounded : Icons.star_outline_rounded,
              size: 14,
              color: const Color(0xFFF59E0B),
            )),
          ),
          const SizedBox(height: 6),
          Text(comment, style: const TextStyle(fontSize: 12, color: Color(0xFF374151), height: 1.5)),
        ],
      ),
    );
  }
}
