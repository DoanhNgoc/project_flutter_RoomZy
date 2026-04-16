import 'package:flutter/material.dart';
import 'package:project_thue_phong_tro/models/contract_model.dart';
// import '../contracts_screen.dart';

class SearchContractsScreen extends StatefulWidget {
  const SearchContractsScreen({super.key});

  @override
  State<SearchContractsScreen> createState() => _SearchContractsScreenState();
}

class _SearchContractsScreenState extends State<SearchContractsScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<ContractModel> allContracts = [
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
    // Copy all mock contracts from contracts_screen.dart...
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

  List<ContractModel> get _filteredContracts {
    final query = _controller.text.toLowerCase();
    if (query.isEmpty) return allContracts;
    return allContracts
        .where(
          (contract) =>
              contract.tenant.toLowerCase().contains(query) ||
              contract.room.toLowerCase().contains(query) ||
              contract.statusText.toLowerCase().contains(query),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tìm kiếm hợp đồng'),
        actions: [
          IconButton(
            icon: const Icon(Icons.clear),
            onPressed: () {
              _controller.clear();
              setState(() {});
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: 'Tìm theo tên khách, phòng, trạng thái...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _controller.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _controller.clear();
                          setState(() {});
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) => setState(() {}),
            ),
          ),
          Expanded(
            child: _controller.text.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.search, size: 64, color: Colors.grey),
                        SizedBox(height: 16),
                        Text(
                          'Nhập từ khóa để tìm hợp đồng',
                          style: TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: _filteredContracts.length,
                    itemBuilder: (context, index) => ListTile(
                      leading: CircleAvatar(
                        child: Text(_filteredContracts[index].room),
                      ),
                      title: Text(_filteredContracts[index].tenant),
                      subtitle: Text(_filteredContracts[index].dates),
                      trailing: Text(_filteredContracts[index].statusText),
                      onTap: () => Navigator.pop(context),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
