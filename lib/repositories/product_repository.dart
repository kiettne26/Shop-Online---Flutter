import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product.dart';

/// Repository quản lý Product trong Firestore
class ProductRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = 'products';

  /// Thêm Product mới
  Future<void> addProduct(Product product) async {
    await _firestore
        .collection(_collection)
        .doc(product.productId)
        .set(product.toMap());
  }

  /// Lấy Product theo ID
  Future<Product?> getProductById(String productId) async {
    final doc = await _firestore.collection(_collection).doc(productId).get();
    if (doc.exists) {
      return Product.fromFirestore(doc);
    }
    return null;
  }

  /// Lấy tất cả Products
  Future<List<Product>> getAllProducts() async {
    final querySnapshot = await _firestore
        .collection(_collection)
        .orderBy('createdAt', descending: true)
        .get();
    return querySnapshot.docs
        .map((doc) => Product.fromFirestore(doc))
        .toList();
  }

  /// Stream tất cả Products (real-time)
  Stream<List<Product>> streamAllProducts() {
    return _firestore
        .collection(_collection)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => Product.fromFirestore(doc)).toList();
    });
  }

  /// Tìm kiếm Products theo name, description, brand
  Future<List<Product>> searchProducts(String query) async {
    if (query.isEmpty) {
      return getAllProducts();
    }

    // Firestore không hỗ trợ full-text search nên phải lấy tất cả và filter
    final allProducts = await getAllProducts();
    final queryLower = query.toLowerCase();

    return allProducts.where((product) {
      return product.name.toLowerCase().contains(queryLower) ||
          product.description.toLowerCase().contains(queryLower) ||
          product.brand.toLowerCase().contains(queryLower);
    }).toList();
  }

  /// Lọc Products theo Category
  Future<List<Product>> getProductsByCategory(String category) async {
    final querySnapshot = await _firestore
        .collection(_collection)
        .where('category', isEqualTo: category)
        .orderBy('createdAt', descending: true)
        .get();

    return querySnapshot.docs
        .map((doc) => Product.fromFirestore(doc))
        .toList();
  }

  /// Stream Products theo Category (real-time)
  Stream<List<Product>> streamProductsByCategory(String category) {
    return _firestore
        .collection(_collection)
        .where('category', isEqualTo: category)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => Product.fromFirestore(doc)).toList();
    });
  }

  /// Lọc Products theo giá
  Future<List<Product>> getProductsByPriceRange(
      double minPrice, double maxPrice) async {
    final querySnapshot = await _firestore
        .collection(_collection)
        .where('price', isGreaterThanOrEqualTo: minPrice)
        .where('price', isLessThanOrEqualTo: maxPrice)
        .get();

    return querySnapshot.docs
        .map((doc) => Product.fromFirestore(doc))
        .toList();
  }

  /// Cập nhật Product
  Future<void> updateProduct(Product product) async {
    await _firestore
        .collection(_collection)
        .doc(product.productId)
        .update(product.toMap());
  }

  /// Cập nhật Stock
  Future<void> updateStock(String productId, int newStock) async {
    await _firestore.collection(_collection).doc(productId).update({
      'stock': newStock,
      'isAvailable': newStock > 0,
    });
  }

  /// Giảm Stock (khi đặt hàng)
  Future<bool> decreaseStock(String productId, int quantity) async {
    final product = await getProductById(productId);
    if (product == null || product.stock < quantity) {
      return false;
    }

    await updateStock(productId, product.stock - quantity);
    return true;
  }

  /// Tăng Stock (khi hủy đơn hàng)
  Future<void> increaseStock(String productId, int quantity) async {
    final product = await getProductById(productId);
    if (product != null) {
      await updateStock(productId, product.stock + quantity);
    }
  }

  /// Xóa Product
  Future<void> deleteProduct(String productId) async {
    await _firestore.collection(_collection).doc(productId).delete();
  }

  /// Tạo ID mới cho Product
  String generateProductId() {
    return _firestore.collection(_collection).doc().id;
  }
}
