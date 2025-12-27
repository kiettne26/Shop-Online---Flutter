import 'package:cloud_firestore/cloud_firestore.dart';

/// Model Customer - Khách hàng
class Customer {
  final String customerId;
  final String email;
  final String fullName;
  final String phoneNumber;
  final String address;
  final String city;
  final String postalCode;
  final DateTime createdAt;
  final bool isActive;

  Customer({
    required this.customerId,
    required this.email,
    required this.fullName,
    required this.phoneNumber,
    required this.address,
    required this.city,
    required this.postalCode,
    required this.createdAt,
    required this.isActive,
  });

  /// Tạo Customer từ Map
  factory Customer.fromMap(Map<String, dynamic> map, String id) {
    return Customer(
      customerId: id,
      email: map['email'] ?? '',
      fullName: map['fullName'] ?? '',
      phoneNumber: map['phoneNumber'] ?? '',
      address: map['address'] ?? '',
      city: map['city'] ?? '',
      postalCode: map['postalCode'] ?? '',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      isActive: map['isActive'] ?? true,
    );
  }

  /// Tạo Customer từ Firestore DocumentSnapshot
  factory Customer.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Customer.fromMap(data, doc.id);
  }

  /// Chuyển Customer thành Map để lưu vào Firestore
  Map<String, dynamic> toMap() {
    return {
      'customerId': customerId,
      'email': email,
      'fullName': fullName,
      'phoneNumber': phoneNumber,
      'address': address,
      'city': city,
      'postalCode': postalCode,
      'createdAt': Timestamp.fromDate(createdAt),
      'isActive': isActive,
    };
  }

  /// Copy với các giá trị mới
  Customer copyWith({
    String? customerId,
    String? email,
    String? fullName,
    String? phoneNumber,
    String? address,
    String? city,
    String? postalCode,
    DateTime? createdAt,
    bool? isActive,
  }) {
    return Customer(
      customerId: customerId ?? this.customerId,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      address: address ?? this.address,
      city: city ?? this.city,
      postalCode: postalCode ?? this.postalCode,
      createdAt: createdAt ?? this.createdAt,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  String toString() {
    return 'Customer(customerId: $customerId, email: $email, fullName: $fullName)';
  }
}
