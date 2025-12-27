import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/order.dart';
import 'product_repository.dart';

/// Repository quản lý Order trong Firestore
class OrderRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = 'orders';
  final ProductRepository _productRepository = ProductRepository();

  /// Tạo đơn hàng mới
  /// Kiểm tra stock, tính toán subtotal/total, giảm stock
  Future<String?> createOrder({
    required String customerId,
    required List<OrderItem> items,
    required String shippingAddress,
    required String paymentMethod,
    String? notes,
    double shippingFee = 30000,
  }) async {
    // 1. Kiểm tra stock cho tất cả items
    for (var item in items) {
      final product = await _productRepository.getProductById(item.productId);
      if (product == null) {
        throw Exception('Sản phẩm ${item.productName} không tồn tại');
      }
      if (product.stock < item.quantity) {
        throw Exception(
          'Sản phẩm ${item.productName} chỉ còn ${product.stock} trong kho',
        );
      }
    }

    // 2. Tính subtotal
    double subtotal = 0;
    for (var item in items) {
      subtotal += item.price * item.quantity;
    }

    // 3. Tính total
    double total = subtotal + shippingFee;

    // 4. Tạo order ID
    String orderId = _firestore.collection(_collection).doc().id;

    // 5. Tạo order
    final order = OrderModel(
      orderId: orderId,
      customerId: customerId,
      items: items,
      subtotal: subtotal,
      shippingFee: shippingFee,
      total: total,
      orderDate: DateTime.now(),
      shippingAddress: shippingAddress,
      status: 'pending',
      paymentMethod: paymentMethod,
      paymentStatus: 'pending',
      notes: notes,
    );

    // 6. Lưu order vào Firestore
    await _firestore.collection(_collection).doc(orderId).set(order.toMap());

    // 7. Giảm stock cho từng sản phẩm
    for (var item in items) {
      await _productRepository.decreaseStock(item.productId, item.quantity);
    }

    return orderId;
  }

  /// Cập nhật trạng thái đơn hàng
  /// Nếu hủy đơn: hoàn lại stock
  Future<void> updateOrderStatus(String orderId, String newStatus) async {
    final order = await getOrderById(orderId);
    if (order == null) {
      throw Exception('Đơn hàng không tồn tại');
    }

    // Nếu hủy đơn, tăng stock lại
    if (newStatus == 'cancelled' && order.status != 'cancelled') {
      for (var item in order.items) {
        await _productRepository.increaseStock(item.productId, item.quantity);
      }
    }

    // Cập nhật paymentStatus nếu delivered
    Map<String, dynamic> updates = {'status': newStatus};
    if (newStatus == 'delivered') {
      updates['paymentStatus'] = 'paid';
    } else if (newStatus == 'cancelled') {
      updates['paymentStatus'] = 'failed';
    }

    await _firestore.collection(_collection).doc(orderId).update(updates);
  }

  /// Lấy đơn hàng theo ID
  Future<OrderModel?> getOrderById(String orderId) async {
    final doc = await _firestore.collection(_collection).doc(orderId).get();
    if (doc.exists) {
      return OrderModel.fromFirestore(doc);
    }
    return null;
  }

  /// Lấy đơn hàng của Customer (sắp xếp theo ngày giảm dần)
  Future<List<OrderModel>> getOrdersByCustomer(String customerId) async {
    final querySnapshot = await _firestore
        .collection(_collection)
        .where('customerId', isEqualTo: customerId)
        .get();

    final orders = querySnapshot.docs
        .map((doc) => OrderModel.fromFirestore(doc))
        .toList();

    // Sort client-side để tránh cần composite index
    orders.sort((a, b) => b.orderDate.compareTo(a.orderDate));
    return orders;
  }

  /// Stream đơn hàng của Customer (real-time)
  Stream<List<OrderModel>> streamOrdersByCustomer(String customerId) {
    return _firestore
        .collection(_collection)
        .where('customerId', isEqualTo: customerId)
        .snapshots()
        .map((snapshot) {
          final orders = snapshot.docs
              .map((doc) => OrderModel.fromFirestore(doc))
              .toList();
          // Sort client-side để tránh cần composite index
          orders.sort((a, b) => b.orderDate.compareTo(a.orderDate));
          return orders;
        });
  }

  /// Lấy đơn hàng theo trạng thái
  Future<List<OrderModel>> getOrdersByStatus(String status) async {
    final querySnapshot = await _firestore
        .collection(_collection)
        .where('status', isEqualTo: status)
        .get();

    final orders = querySnapshot.docs
        .map((doc) => OrderModel.fromFirestore(doc))
        .toList();

    // Sort client-side để tránh cần composite index
    orders.sort((a, b) => b.orderDate.compareTo(a.orderDate));
    return orders;
  }

  /// Stream tất cả đơn hàng (real-time)
  Stream<List<OrderModel>> streamAllOrders() {
    return _firestore
        .collection(_collection)
        .orderBy('orderDate', descending: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs
              .map((doc) => OrderModel.fromFirestore(doc))
              .toList();
        });
  }

  /// Hủy đơn hàng
  Future<bool> cancelOrder(String orderId) async {
    final order = await getOrderById(orderId);
    if (order == null) {
      throw Exception('Đơn hàng không tồn tại');
    }

    if (!order.canCancel) {
      throw Exception(
        'Không thể hủy đơn hàng ở trạng thái ${order.statusText}',
      );
    }

    await updateOrderStatus(orderId, 'cancelled');
    return true;
  }
}
