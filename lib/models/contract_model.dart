import 'package:flutter/material.dart';

enum ContractStatus { active, expiring, newSigned, terminated }

class ContractModel {
  final String contractId;
  final String roomId;
  final String ownerId;
  final String renterId;
  final DateTime startDate;
  final DateTime endDate;
  final double roomPrice;
  final double deposit;
  final String statusId;
  final String roomNumber;
  final String renterName;
  final String statusText;
  final String datesFormatted;

  // Convenience getters for UI compatibility
  String get room => roomNumber;
  String get tenant => renterName;
  String get dates => datesFormatted;
  ContractStatus get status {
    switch (statusId) {
      case 'active':
      case 'HIỆU LỰC':
        return ContractStatus.active;
      case 'expiring':
      case 'GIA HẠN':
        return ContractStatus.expiring;
      case 'newSigned':
      case 'MỚI KÝ':
        return ContractStatus.newSigned;
      default:
        return ContractStatus.terminated;
    }
  }

  String get depositFormatted =>
      '${deposit.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}đ';

  ContractModel({
    required this.contractId,
    required this.roomId,
    required this.ownerId,
    required this.renterId,
    required this.startDate,
    required this.endDate,
    required this.roomPrice,
    required this.deposit,
    required this.statusId,
    required this.roomNumber,
    required this.renterName,
    required this.statusText,
    required this.datesFormatted,
  });
}
