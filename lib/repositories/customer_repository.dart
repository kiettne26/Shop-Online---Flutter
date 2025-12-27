import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/customer.dart';

/// Repository quản lý Customer trong Firestore
class CustomerRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = 'customers';

  /// Thêm Customer mới
  Future<void> addCustomer(Customer customer) async {
    await _firestore
        .collection(_collection)
        .doc(customer.customerId)
        .set(customer.toMap());
  }

  /// Lấy Customer theo ID
  Future<Customer?> getCustomerById(String customerId) async {
    final doc = await _firestore.collection(_collection).doc(customerId).get();
    if (doc.exists) {
      return Customer.fromFirestore(doc);
    }
    return null;
  }

  /// Lấy Customer theo Email (để đăng nhập)
  Future<Customer?> getCustomerByEmail(String email) async {
    final querySnapshot = await _firestore
        .collection(_collection)
        .where('email', isEqualTo: email)
        .limit(1)
        .get();

    if (querySnapshot.docs.isNotEmpty) {
      return Customer.fromFirestore(querySnapshot.docs.first);
    }
    return null;
  }

  /// Lấy tất cả Customers
  Future<List<Customer>> getAllCustomers() async {
    final querySnapshot = await _firestore.collection(_collection).get();
    return querySnapshot.docs
        .map((doc) => Customer.fromFirestore(doc))
        .toList();
  }

  /// Stream tất cả Customers (real-time)
  Stream<List<Customer>> streamAllCustomers() {
    return _firestore.collection(_collection).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => Customer.fromFirestore(doc)).toList();
    });
  }

  /// Cập nhật Customer
  Future<void> updateCustomer(Customer customer) async {
    await _firestore
        .collection(_collection)
        .doc(customer.customerId)
        .update(customer.toMap());
  }

  /// Xóa Customer (kiểm tra có đơn hàng đang xử lý không)
  Future<bool> deleteCustomer(String customerId) async {
    // Kiểm tra có đơn hàng đang xử lý không
    final ordersSnapshot = await _firestore
        .collection('orders')
        .where('customerId', isEqualTo: customerId)
        .where('status', whereIn: ['pending', 'confirmed', 'processing', 'shipped'])
        .get();

    if (ordersSnapshot.docs.isNotEmpty) {
      // Không thể xóa vì còn đơn hàng đang xử lý
      return false;
    }

    await _firestore.collection(_collection).doc(customerId).delete();
    return true;
  }

  /// Kiểm tra email đã tồn tại chưa
  Future<bool> isEmailExists(String email) async {
    final querySnapshot = await _firestore
        .collection(_collection)
        .where('email', isEqualTo: email)
        .limit(1)
        .get();

    return querySnapshot.docs.isNotEmpty;
  }

  /// Tạo ID mới cho Customer
  String generateCustomerId() {
    return _firestore.collection(_collection).doc().id;
  }
}
