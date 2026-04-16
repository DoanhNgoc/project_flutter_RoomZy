import 'package:flutter/material.dart';
import 'package:project_thue_phong_tro/models/contract_model.dart';
import 'package:project_thue_phong_tro/screens/innkeeper/create_contract_screen.dart';
import 'package:project_thue_phong_tro/screens/innkeeper/search_contracts_screen.dart';

class LandlordContractsScreen extends StatefulWidget {
  const LandlordContractsScreen({super.key});
  @override
  State<LandlordContractsScreen> createState() =>
      _LandlordContractsScreenState();
}

enum ContractAction { edit, delete }

class _LandlordContractsScreenState extends State<LandlordContractsScreen> {
  int _filterIndex = 0;
  bool _isMenuOpen = false;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  final _filters = ['Tất cả', 'Sắp hết hạn', 'Mới ký', 'Đã thanh lý'];

  // Mock data hợp đồng using ContractModel
  final List<ContractModel> _contracts = [
    ContractModel(
      contractId: '1',
      roomId: '101',
      ownerId: 'owner1',
      renterId: 'renter1',
      startDate: DateTime(2024, 9, 1),
      endDate: DateTime(2024, 9, 30),
      roomPrice: 10000000,
      deposit: 3000000,
      statusId: 'active',
      roomNumber: '101',
      renterName: 'Nguyễn Văn A',
      statusText: 'Hiệu lực',
      datesFormatted: '01/09 - 30/09',
    ),
    ContractModel(
      contractId: '2',
      roomId: '102',
      ownerId: 'owner1',
      renterId: 'renter2',
      startDate: DateTime(2024, 8, 15),
      endDate: DateTime(2024, 9, 14),
      roomPrice: 8000000,
      deposit: 2500000,
      statusId: 'expiring',
      roomNumber: '102',
      renterName: 'Trần Thị B',
      statusText: 'Sắp hết hạn',
      datesFormatted: '15/08 - 14/09',
    ),
    ContractModel(
      contractId: '3',
      roomId: '103',
      ownerId: 'owner1',
      renterId: 'renter3',
      startDate: DateTime(2024, 9, 1),
      endDate: DateTime(2024, 9, 30),
      roomPrice: 12000000,
      deposit: 3500000,
      statusId: 'active',
      roomNumber: '103',
      renterName: 'Lê Văn C',
      statusText: 'Hiệu lực',
      datesFormatted: '01/09 - 30/09',
    ),
    ContractModel(
      contractId: '4',
      roomId: '104',
      ownerId: 'owner1',
      renterId: 'renter4',
      startDate: DateTime(2024, 8, 20),
      endDate: DateTime(2024, 9, 19),
      roomPrice: 9000000,
      deposit: 2800000,
      statusId: 'expiring',
      roomNumber: '104',
      renterName: 'Phạm Thị D',
      statusText: 'Sắp hết hạn',
      datesFormatted: '20/08 - 19/09',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        // Đã xóa mũi tên quay lại theo ý ní
        title: const Text(
          'Quản lý Hợp đồng',
          style: TextStyle(
            color: Color(0xFF1E3A8A),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildStatsGrid(),
                const SizedBox(height: 20),
                _buildFilterRow(),
                const SizedBox(height: 16),
                // Danh sách Card
                ..._contracts.map(_buildContractCard),
                const SizedBox(height: 80), // Cách ra để không bị nút FAB che
              ],
            ),
          ),
          // Nút bấm thêm mới nổi lên trên (FAB)
          _buildFloatingButton(),
        ],
      ),
    );
  }

  Widget _buildStatsGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.6,
      children: [
        _buildStatTile(
          '24',
          'Hợp đồng hiệu lực',
          valueColor: const Color(0xFF2563EB),
        ),
        _buildStatTile(
          '03',
          'Sắp hết hạn',
          valueColor: const Color(0xFFEF4444),
          bg: const Color(0xFFFFF5F5),
          border: const Color(0xFFFECACA),
        ),
        _buildStatTile('12', 'Mới ký (tháng)'),
        _buildStatTile(
          '98%',
          'Tỷ lệ lấp đầy',
          bg: const Color(0xFF2563EB),
          valueColor: Colors.white,
          labelColor: Colors.white70,
        ),
      ],
    );
  }

  Widget _buildStatTile(
    String value,
    String label, {
    Color valueColor = const Color(0xFF111827),
    Color labelColor = Colors.black45,
    Color bg = Colors.white,
    Color border = const Color(0xFFF1F5F9),
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bg,
        border: Border.all(color: border),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w900,
              color: valueColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: labelColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterRow() {
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _filters.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (_, i) {
          final on = i == _filterIndex;
          return GestureDetector(
            onTap: () => setState(() => _filterIndex = i),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: on ? const Color(0xFF2563EB) : const Color(0xFFE2E8F0),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Text(
                  _filters[i],
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: on ? Colors.white : Colors.black54,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _handleContractAction(ContractAction action, ContractModel contract) {
    if (action == ContractAction.edit) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => CreateContractScreen(), // Reuse for edit
        ),
      );
    } else {
      showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        builder: (context) => Container(
          padding: const EdgeInsets.all(24),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 24),
              const Icon(
                Icons.delete_forever_rounded,
                color: Color(0xFFEF4444),
                size: 48,
              ),
              const SizedBox(height: 16),
              const Text(
                'Xác nhận xóa hợp đồng?',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Dữ liệu hợp đồng của ${contract.renterName} sẽ bị xóa vĩnh viễn.',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        side: const BorderSide(color: Color(0xFFE5E7EB)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Hủy bỏ',
                        style: TextStyle(color: Colors.black87),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Đã xóa hợp đồng ${contract.renterName}',
                            ),
                            backgroundColor: Colors.red,
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFEF4444),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Xác nhận xóa',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    }
  }

  Widget _buildContractCard(ContractModel ct) {
    bool isExpiring = ct.statusId == 'expiring';

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border(
          left: BorderSide(
            color: isExpiring ? Colors.orange : Colors.blue,
            width: 4,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Phòng',
                      style: TextStyle(fontSize: 8, color: Colors.black54),
                    ),
                    Text(
                      ct.roomNumber,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ct.renterName,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          isExpiring
                              ? Icons.warning_amber_rounded
                              : Icons.calendar_today_outlined,
                          size: 12,
                          color: isExpiring ? Colors.red : Colors.black38,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          ct.datesFormatted,
                          style: TextStyle(
                            fontSize: 11,
                            color: isExpiring ? Colors.red : Colors.black38,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              PopupMenuButton<ContractAction>(
                padding: const EdgeInsets.all(4),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                offset: const Offset(0, 8),
                elevation: 8,
                shadowColor: Colors.black.withOpacity(0.2),
                icon: const Icon(
                  Icons.more_vert,
                  color: Color(0xFF94A3B8),
                  size: 20,
                ),
                onSelected: (action) => _handleContractAction(action, ct),
                itemBuilder: (context) => [
                  _buildPopupItem(
                    value: ContractAction.edit,
                    icon: Icons.edit_rounded,
                    label: 'Chỉnh sửa',
                    color: const Color(0xFF2563EB),
                  ),
                  PopupMenuDivider(),
                  _buildPopupItem(
                    value: ContractAction.delete,
                    icon: Icons.delete_outline_rounded,
                    label: 'Xóa hợp đồng',
                    color: const Color(0xFFEF4444),
                  ),
                ],
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(height: 1, color: Color(0xFFF1F5F9)),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'TIỀN CỌC',
                    style: TextStyle(
                      fontSize: 9,
                      color: Colors.black38,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '${ct.deposit.toString().replaceAllMapped(RegExp(r'(\\d{1,3})(?=(?:\\d{3})+(?!\\d))'), (Match m) => '${m[1]}.')}đ',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2563EB),
                    ),
                  ),
                ],
              ),
              Text(
                ct.statusText,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: isExpiring ? Colors.orange : const Color(0xFF16A34A),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingButton() {
    return Positioned(
      bottom: 20,
      right: 0,
      child: _buildMultiFloatingButtonContent(),
    );
  }

  Widget _buildMultiFloatingButtonContent() {
    return Padding(
      padding: const EdgeInsets.only(right: 20),
      child: Align(
        alignment: Alignment.centerRight,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // Menu items with smooth animation
            AnimatedOpacity(
              opacity: _isMenuOpen ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 300),
              child: AnimatedSlide(
                offset: _isMenuOpen ? Offset.zero : const Offset(0.2, 0),
                duration: const Duration(milliseconds: 300),
                child: _isMenuOpen
                    ? Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _buildMiniFab(
                            icon: Icons.search,
                            label: 'Tìm kiếm',
                            onTap: () {
                              setState(() => _isMenuOpen = false);
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => SearchContractsScreen(),
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 12),
                          _buildMiniFab(
                            icon: Icons.note_add_rounded,
                            label: 'Tạo mới',
                            onTap: () {
                              setState(() => _isMenuOpen = false);
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const CreateContractScreen(),
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 12),
                        ],
                      )
                    : SizedBox.shrink(),
              ),
            ),

            // Nút chính vuông bo góc
            SizedBox(
              width: 56,
              height: 56,
              child: FloatingActionButton(
                onPressed: () => setState(() => _isMenuOpen = !_isMenuOpen),
                backgroundColor: const Color(0xFF1D4ED8),
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: AnimatedRotation(
                  duration: const Duration(milliseconds: 250),
                  turns: _isMenuOpen ? 0.125 : 0,
                  child: const Icon(Icons.add, color: Colors.white, size: 30),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  PopupMenuEntry<ContractAction> _buildPopupItem({
    required ContractAction value,
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return PopupMenuItem(
      value: value,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 12),
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMiniFab({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Card(
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: Text(
              label,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: 42,
          height: 42,
          child: FloatingActionButton(
            heroTag: label,
            onPressed: onTap,
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: const Color(0xFF1D4ED8), size: 20),
          ),
        ),
      ],
    );
  }
}
