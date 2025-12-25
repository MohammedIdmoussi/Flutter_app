import 'package:cloud_firestore/cloud_firestore.dart';

class Booking {
  final String id;
  final String carId;
  final String userId;
  final String userName;
  final String userEmail;
  final String carBrand;
  final String carModel;
  final String licensePlate;
  final double pricePerDay;
  final DateTime startDate;
  final DateTime endDate;
  final double totalPrice;
  final String status; // 'active', 'completed', 'cancelled'
  final DateTime createdAt;

  Booking({
    required this.id,
    required this.carId,
    required this.userId,
    required this.userName,
    required this.userEmail,
    required this.carBrand,
    required this.carModel,
    required this.licensePlate,
    required this.pricePerDay,
    required this.startDate,
    required this.endDate,
    required this.totalPrice,
    required this.status,
    required this.createdAt,
  });

  // Convert Booking to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'carId': carId,
      'userId': userId,
      'userName': userName,
      'userEmail': userEmail,
      'carBrand': carBrand,
      'carModel': carModel,
      'licensePlate': licensePlate,
      'pricePerDay': pricePerDay,
      'startDate': Timestamp.fromDate(startDate),
      'endDate': Timestamp.fromDate(endDate),
      'totalPrice': totalPrice,
      'status': status,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  // Create Booking from Firestore document
  factory Booking.fromMap(Map<String, dynamic> map) {
    return Booking(
      id: map['id'] ?? '',
      carId: map['carId'] ?? '',
      userId: map['userId'] ?? '',
      userName: map['userName'] ?? '',
      userEmail: map['userEmail'] ?? '',
      carBrand: map['carBrand'] ?? '',
      carModel: map['carModel'] ?? '',
      licensePlate: map['licensePlate'] ?? '',
      pricePerDay: (map['pricePerDay'] ?? 0).toDouble(),
      startDate: (map['startDate'] as Timestamp).toDate(),
      endDate: (map['endDate'] as Timestamp).toDate(),
      totalPrice: (map['totalPrice'] ?? 0).toDouble(),
      status: map['status'] ?? 'active',
      createdAt: (map['createdAt'] as Timestamp).toDate(),
    );
  }

  // Calculate number of rental days
  int get rentalDays {
    return endDate.difference(startDate).inDays + 1;
  }

  // Check if booking is active
  bool get isActive {
    return status == 'active' && DateTime.now().isBefore(endDate);
  }
}