import 'package:cloud_firestore/cloud_firestore.dart';

/// Model OrderItem - Sản phẩm trong đơn hàng
class OrderItem {
  final String productId;
  final String productName;
  final int quantity;
  final double price;

  OrderItem({
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.price,
  });

  /// Tạo OrderItem từ Map
  factory OrderItem.fromMap(Map<String, dynamic> map) {
    return OrderItem(
      productId: map['productId'] ?? '',
      productName: map['productName'] ?? '',
      quantity: map['quantity'] ?? 0,
      price: (map['price'] ?? 0).toDouble(),
    );
  }

  /// Chuyển OrderItem thành Map
  Map<String, dynamic> toMap() {
    return {
      'productId': productId,
      'productName': productName,
      'quantity': quantity,
      'price': price,
    };
  }

  /// Tính tổng tiền sản phẩm
  double get itemTotal => price * quantity;

  /// Format giá tiền
  String get formattedPrice {
    return '${price.toStringAsFixed(0).replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    )}đ';
  }

  /// Format tổng tiền
  String get formattedTotal {
    return '${itemTotal.toStringAsFixed(0).replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    )}đ';
  }
}

/// Model Order - Đơn hàng
class OrderModel {
  final String orderId;
  final String customerId;
  final List<OrderItem> items;
  final double subtotal;
  final double shippingFee;
  final double total;
  final DateTime orderDate;
  final String shippingAddress;
  final String status;
  final String paymentMethod;
  final String paymentStatus;
  final String? notes;

  OrderModel({
    required this.orderId,
    required this.customerId,
    required this.items,
    required this.subtotal,
    required this.shippingFee,
    required this.total,
    required this.orderDate,
    required this.shippingAddress,
    required this.status,
    required this.paymentMethod,
    required this.paymentStatus,
    this.notes,
  });

  /// Các trạng thái đơn hàng
  static const List<String> statuses = [
    'pending',
    'confirmed',
    'processing',
    'shipped',
    'delivered',
    'cancelled',
  ];

  /// Các phương thức thanh toán
  static const List<String> paymentMethods = [
    'cash',
    'card',
    'bank_transfer',
  ];

  /// Các trạng thái thanh toán
  static const List<String> paymentStatuses = [
    'pending',
    'paid',
    'failed',
  ];

  /// Tạo Order từ Map
  factory OrderModel.fromMap(Map<String, dynamic> map, String id) {
    return OrderModel(
      orderId: id,
      customerId: map['customerId'] ?? '',
      items: (map['items'] as List<dynamic>?)
              ?.map((item) => OrderItem.fromMap(item as Map<String, dynamic>))
              .toList() ??
          [],
      subtotal: (map['subtotal'] ?? 0).toDouble(),
      shippingFee: (map['shippingFee'] ?? 0).toDouble(),
      total: (map['total'] ?? 0).toDouble(),
      orderDate: (map['orderDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      shippingAddress: map['shippingAddress'] ?? '',
      status: map['status'] ?? 'pending',
      paymentMethod: map['paymentMethod'] ?? 'cash',
      paymentStatus: map['paymentStatus'] ?? 'pending',
      notes: map['notes'],
    );
  }

  /// Tạo Order từ Firestore DocumentSnapshot
  factory OrderModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return OrderModel.fromMap(data, doc.id);
  }

  /// Chuyển Order thành Map để lưu vào Firestore
  Map<String, dynamic> toMap() {
    return {
      'orderId': orderId,
      'customerId': customerId,
      'items': items.map((item) => item.toMap()).toList(),
      'subtotal': subtotal,
      'shippingFee': shippingFee,
      'total': total,
      'orderDate': Timestamp.fromDate(orderDate),
      'shippingAddress': shippingAddress,
      'status': status,
      'paymentMethod': paymentMethod,
      'paymentStatus': paymentStatus,
      'notes': notes,
    };
  }

  /// Copy với các giá trị mới
  OrderModel copyWith({
    String? orderId,
    String? customerId,
    List<OrderItem>? items,
    double? subtotal,
    double? shippingFee,
    double? total,
    DateTime? orderDate,
    String? shippingAddress,
    String? status,
    String? paymentMethod,
    String? paymentStatus,
    String? notes,
  }) {
    return OrderModel(
      orderId: orderId ?? this.orderId,
      customerId: customerId ?? this.customerId,
      items: items ?? this.items,
      subtotal: subtotal ?? this.subtotal,
      shippingFee: shippingFee ?? this.shippingFee,
      total: total ?? this.total,
      orderDate: orderDate ?? this.orderDate,
      shippingAddress: shippingAddress ?? this.shippingAddress,
      status: status ?? this.status,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      notes: notes ?? this.notes,
    );
  }

  /// Kiểm tra có thể hủy không
  bool get canCancel => status == 'pending';

  /// Format tổng tiền
  String get formattedTotal {
    return '${total.toStringAsFixed(0).replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    )}đ';
  }

  /// Format subtotal
  String get formattedSubtotal {
    return '${subtotal.toStringAsFixed(0).replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    )}đ';
  }

  /// Lấy tên trạng thái tiếng Việt
  String get statusText {
    switch (status) {
      case 'pending':
        return 'Chờ xác nhận';
      case 'confirmed':
        return 'Đã xác nhận';
      case 'processing':
        return 'Đang xử lý';
      case 'shipped':
        return 'Đang giao hàng';
      case 'delivered':
        return 'Đã giao hàng';
      case 'cancelled':
        return 'Đã hủy';
      default:
        return status;
    }
  }

  /// Lấy tên phương thức thanh toán tiếng Việt
  String get paymentMethodText {
    switch (paymentMethod) {
      case 'cash':
        return 'Tiền mặt';
      case 'card':
        return 'Thẻ tín dụng';
      case 'bank_transfer':
        return 'Chuyển khoản';
      default:
        return paymentMethod;
    }
  }

  /// Lấy tên trạng thái thanh toán tiếng Việt
  String get paymentStatusText {
    switch (paymentStatus) {
      case 'pending':
        return 'Chờ thanh toán';
      case 'paid':
        return 'Đã thanh toán';
      case 'failed':
        return 'Thanh toán thất bại';
      default:
        return paymentStatus;
    }
  }

  @override
  String toString() {
    return 'OrderModel(orderId: $orderId, customerId: $customerId, total: $total, status: $status)';
  }
}
