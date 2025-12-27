import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';

/// Firebase Service - Singleton pattern
/// Quản lý kết nối Firebase và cung cấp instance của các services
class FirebaseService {
  static FirebaseService? _instance;
  static FirebaseFirestore? _firestore;

  // Private constructor
  FirebaseService._();

  /// Lấy instance của FirebaseService (Singleton)
  static FirebaseService get instance {
    _instance ??= FirebaseService._();
    return _instance!;
  }

  /// Khởi tạo Firebase
  /// Gọi hàm này trong main() trước khi chạy app
  static Future<void> initialize() async {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    _firestore = FirebaseFirestore.instance;
  }

  /// Lấy instance của Firestore
  FirebaseFirestore get firestore {
    if (_firestore == null) {
      throw Exception(
        'Firebase chưa được khởi tạo. Hãy gọi FirebaseService.initialize() trước.',
      );
    }
    return _firestore!;
  }

  /// Lấy reference đến collection
  CollectionReference<Map<String, dynamic>> collection(String path) {
    return firestore.collection(path);
  }

  /// Lấy document reference
  DocumentReference<Map<String, dynamic>> document(String path) {
    return firestore.doc(path);
  }

  /// Tạo ID mới cho document
  String generateId(String collectionPath) {
    return firestore.collection(collectionPath).doc().id;
  }

  /// Batch write - ghi nhiều documents cùng lúc
  WriteBatch batch() {
    return firestore.batch();
  }

  /// Transaction - đảm bảo tính nhất quán dữ liệu
  Future<T> runTransaction<T>(
    Future<T> Function(Transaction transaction) transactionHandler,
  ) {
    return firestore.runTransaction(transactionHandler);
  }

  /// Timestamp hiện tại
  static Timestamp get now => Timestamp.now();

  /// Chuyển DateTime sang Timestamp
  static Timestamp fromDateTime(DateTime dateTime) {
    return Timestamp.fromDate(dateTime);
  }

  /// Kiểm tra Firebase đã khởi tạo chưa
  static bool get isInitialized => _firestore != null;
}
