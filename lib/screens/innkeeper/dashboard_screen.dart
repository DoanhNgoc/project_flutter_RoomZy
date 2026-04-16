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
                'Việc cần làm',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF111827)),
              ),
              const SizedBox(height: 12),
              _buildTodoCard(
                icon: Icons.check_circle_outline,
                iconBg: const Color(0xFFEFF6FF),
                iconColor: const Color(0xFF2563EB),
                title: 'Duyệt 2 hợp đồng',
                subtitle: 'Avenue Quận 7',
                actionLabel: 'Duyệt',
                actionBg: const Color(0xFF2563EB),
                actionTextColor: Colors.white,
              ),
              const SizedBox(height: 10),
              _buildTodoCard(
                icon: Icons.notifications_outlined,
                iconBg: const Color(0xFFFFF5F5),
                iconColor: const Color(0xFFEF4444),
                title: 'Nhắc nợ 3 phòng',
                subtitle: 'Quá hạn > 5 ngày',
                actionLabel: 'Gửi tin',
                actionBg: Colors.white,
                actionTextColor: const Color(0xFFEF4444),
                actionBorder: const Color(0xFFFECACA),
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

  Widget _buildTodoCard({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String title,
    required String subtitle,
    required String actionLabel,
    required Color actionBg,
    required Color actionTextColor,
    Color? actionBorder,
  }) {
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
            width: 40, height: 40,
            decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF111827))),
                const SizedBox(height: 2),
                Text(subtitle, style: const TextStyle(fontSize: 10, color: Color(0xFF9CA3AF))),
              ],
            ),
          ),
          GestureDetector(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
              decoration: BoxDecoration(
                color: actionBg,
                borderRadius: BorderRadius.circular(20),
                border: actionBorder != null ? Border.all(color: actionBorder) : null,
              ),
              child: Text(actionLabel,
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: actionTextColor)),
            ),
          ),
        ],
      ),
    );
  }
}
