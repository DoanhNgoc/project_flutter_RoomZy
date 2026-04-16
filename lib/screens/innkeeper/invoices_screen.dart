import 'package:flutter/material.dart';

enum InvoiceStatus { paid, pending, overdue }

class InvoiceModel {
  final String room, tenant, date, amount;
  final InvoiceStatus status;
  const InvoiceModel({required this.room, required this.tenant, required this.date, required this.amount, required this.status});
}

class LandlordInvoicesScreen extends StatefulWidget {
  const LandlordInvoicesScreen({super.key});
  @override
  State<LandlordInvoicesScreen> createState() => _LandlordInvoicesScreenState();
}

class _LandlordInvoicesScreenState extends State<LandlordInvoicesScreen> {
  int _filterIndex = 0;
  final _filters = ['Tất cả', 'Đã thanh toán', 'Chờ thanh toán', 'Quá hạn'];

  static const _invoices = [
    InvoiceModel(room: 'P102', tenant: 'Nguyễn Văn An', date: 'Hạn: 05/10/2023', amount: '1.800.000đ', status: InvoiceStatus.overdue),
    InvoiceModel(room: 'P204', tenant: 'Trần Thị Bích', date: 'Hạn: 10/10/2023', amount: '2.100.000đ', status: InvoiceStatus.pending),
    InvoiceModel(room: 'P301', tenant: 'Lê Hoàng Nam', date: 'Đã thu: 02/10/2023', amount: '3.500.000đ', status: InvoiceStatus.paid),
    InvoiceModel(room: 'P105', tenant: 'Phạm Minh Tuấn', date: 'Đã thu: 01/10/2023', amount: '1.950.000đ', status: InvoiceStatus.paid),
  ];

  List<InvoiceModel> get _filtered {
    switch (_filterIndex) {
      case 1: return _invoices.where((i) => i.status == InvoiceStatus.paid).toList();
      case 2: return _invoices.where((i) => i.status == InvoiceStatus.pending).toList();
      case 3: return _invoices.where((i) => i.status == InvoiceStatus.overdue).toList();
      default: return _invoices;
    }
  }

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
              const Text('THÁNG 10, 2023',
                  style: TextStyle(fontSize: 10, color: Color(0xFF2563EB), fontWeight: FontWeight.w700, letterSpacing: 0.5)),
              const SizedBox(height: 4),
              const Text('Quản lý Hóa đơn',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Color(0xFF111827))),
              const SizedBox(height: 4),
              const Text('Theo dõi các khoản thu từ dãy trọ của bạn.',
                  style: TextStyle(fontSize: 12, color: Color(0xFF9CA3AF))),
              const SizedBox(height: 16),
              _buildActionRow(),
              const SizedBox(height: 16),
              _buildStatsRow(),
              const SizedBox(height: 16),
              _buildFilterRow(),
              const SizedBox(height: 14),
              ..._filtered.map(_buildInvoiceCard),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionRow() {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFDBEAFE), width: 2),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.campaign_outlined, size: 18, color: Color(0xFF2563EB)),
                SizedBox(width: 6),
                Text('Nhắc nợ', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF2563EB))),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF2563EB),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: const Color(0xFF2563EB).withOpacity(0.25), blurRadius: 12, offset: const Offset(0, 4))],
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.add, size: 18, color: Colors.white),
                SizedBox(width: 6),
                Text('Tạo hàng loạt', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.white)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatsRow() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(color: Color(0xFFF3F4F6)),
          bottom: BorderSide(color: Color(0xFFF3F4F6)),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildStatCol(const Color(0xFF22C55E), 'ĐÃ THU', '12.5M', '8/12 phòng', const Color(0xFF111827)),
          _buildStatCol(const Color(0xFFF59E0B), 'CHỜ THU', '4.2M', '3 phòng', const Color(0xFF111827)),
          _buildStatCol(const Color(0xFFEF4444), 'QUÁ HẠN', '1.8M', '1 phòng', const Color(0xFFEF4444)),
        ],
      ),
    );
  }

  Widget _buildStatCol(Color dotColor, String label, String value, String sub, Color valueColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          Container(width: 7, height: 7, decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle)),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: Color(0xFF9CA3AF), letterSpacing: 0.3)),
        ]),
        const SizedBox(height: 6),
        Text(value, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: valueColor)),
        const SizedBox(height: 2),
        Text(sub, style: const TextStyle(fontSize: 9, color: Color(0xFF9CA3AF))),
      ],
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
              child: Text(_filters[i],
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700,
                      color: on ? Colors.white : const Color(0xFF6B7280))),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInvoiceCard(InvoiceModel inv) {
    Color badgeBg, badgeFg, statusColor;
    String statusText;

    switch (inv.status) {
      case InvoiceStatus.paid:
        badgeBg = const Color(0xFFDCFCE7); badgeFg = const Color(0xFF15803D);
        statusColor = const Color(0xFF16A34A); statusText = 'ĐÃ THU';
        break;
      case InvoiceStatus.pending:
        badgeBg = const Color(0xFFFEF3C7); badgeFg = const Color(0xFF92400E);
        statusColor = const Color(0xFFD97706); statusText = 'CHỜ THANH TOÁN';
        break;
      case InvoiceStatus.overdue:
        badgeBg = const Color(0xFFFEE2E2); badgeFg = const Color(0xFF991B1B);
        statusColor = const Color(0xFFDC2626); statusText = 'QUÁ HẠN';
        break;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFF0F2F5)),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 6)],
      ),
      child: Row(
        children: [
          Container(
            width: 46, height: 46,
            decoration: BoxDecoration(color: badgeBg, borderRadius: BorderRadius.circular(12)),
            alignment: Alignment.center,
            child: Text(inv.room, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: badgeFg)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(inv.tenant, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF111827))),
                const SizedBox(height: 4),
                Row(children: [
                  const Icon(Icons.calendar_today_outlined, size: 10, color: Color(0xFF9CA3AF)),
                  const SizedBox(width: 4),
                  Text(inv.date, style: const TextStyle(fontSize: 10, color: Color(0xFF9CA3AF))),
                ]),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(inv.amount, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: Color(0xFF111827))),
              const SizedBox(height: 4),
              Text(statusText, style: TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: statusColor)),
            ],
          ),
        ],
      ),
    );
  }
}
