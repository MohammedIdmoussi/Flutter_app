import 'package:cloud_firestore/cloud_firestore.dart';

class CarModel {
  final String id;
  final String brand;
  final String model;
  final int year;
  final String color;
  final double pricePerDay;
  final String licensePlate;
  final bool isAvailable;
  final String? imageUrl;
  final DateTime createdAt;

  CarModel({
    required this.id,
    required this.brand,
    required this.model,
    required this.year,
    required this.color,
    required this.pricePerDay,
    required this.licensePlate,
    this.isAvailable = true,
    this.imageUrl,
    required this.createdAt,
  });

  // Convert CarModel to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'brand': brand,
      'model': model,
      'year': year,
      'color': color,
      'pricePerDay': pricePerDay,
      'licensePlate': licensePlate,
      'isAvailable': isAvailable,
      'imageUrl': imageUrl,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  // Create CarModel from Firestore Map
  factory CarModel.fromMap(Map<String, dynamic> map) {
    return CarModel(
      id: map['id'] ?? '',
      brand: map['brand'] ?? '',
      model: map['model'] ?? '',
      year: map['year'] ?? 0,
      color: map['color'] ?? '',
      pricePerDay: (map['pricePerDay'] ?? 0).toDouble(),
      licensePlate: map['licensePlate'] ?? '',
      isAvailable: map['isAvailable'] ?? true,
      imageUrl: map['imageUrl'],
      createdAt: (map['createdAt'] as Timestamp).toDate(),
    );
  }

  // Create a copy with updated fields
  CarModel copyWith({
    String? id,
    String? brand,
    String? model,
    int? year,
    String? color,
    double? pricePerDay,
    String? licensePlate,
    bool? isAvailable,
    String? imageUrl,
    DateTime? createdAt,
  }) {
    return CarModel(
      id: id ?? this.id,
      brand: brand ?? this.brand,
      model: model ?? this.model,
      year: year ?? this.year,
      color: color ?? this.color,
      pricePerDay: pricePerDay ?? this.pricePerDay,
      licensePlate: licensePlate ?? this.licensePlate,
      isAvailable: isAvailable ?? this.isAvailable,
      imageUrl: imageUrl ?? this.imageUrl,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}