class UserModel {
  final String id;
  final String fullName;
  final String email;
  final DateTime createdAt;
  final bool isAdmin;

  UserModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.createdAt,
    this.isAdmin = false,
  });

  // Convert UserModel to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'fullName': fullName,
      'email': email,
      'createdAt': createdAt.toIso8601String(),
      'isAdmin': isAdmin,
    };
  }

  // Create UserModel from Firestore document
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] ?? '',
      fullName: map['fullName'] ?? '',
      email: map['email'] ?? '',
      createdAt: DateTime.parse(map['createdAt']),
      isAdmin: map['isAdmin'] ?? false,
    );
  }

  // CopyWith method for updating user data
  UserModel copyWith({
    String? id,
    String? fullName,
    String? email,
    DateTime? createdAt,
    bool? isAdmin,
  }) {
    return UserModel(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      createdAt: createdAt ?? this.createdAt,
      isAdmin: isAdmin ?? this.isAdmin,
    );
  }
}