import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import '../firebase_options.dart';

/// Firebase Firestore Seeder
/// Tạo dữ liệu mẫu cho 3 collections: customers, products, orders
/// 
/// Chạy ứng dụng này để seed dữ liệu vào Firestore

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  runApp(const SeederApp());
}

class SeederApp extends StatelessWidget {
  const SeederApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Firestore Seeder',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const SeederScreen(),
    );
  }
}

class SeederScreen extends StatefulWidget {
  const SeederScreen({super.key});

  @override
  State<SeederScreen> createState() => _SeederScreenState();
}

class _SeederScreenState extends State<SeederScreen> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  String _status = 'Nhấn nút để bắt đầu seed dữ liệu';
  bool _isLoading = false;
  final List<String> _logs = [];

  void _log(String message) {
    setState(() {
      _logs.add(message);
    });
  }

  Future<void> _seedData() async {
    setState(() {
      _isLoading = true;
      _status = 'Đang seed dữ liệu...';
      _logs.clear();
    });

    try {
      // Seed Customers
      _log('📋 Đang tạo customers...');
      await _seedCustomers();
      _log('✅ Đã tạo 5 customers');

      // Seed Products
      _log('📦 Đang tạo products...');
      await _seedProducts();
      _log('✅ Đã tạo 15 products');

      // Seed Orders
      _log('🛒 Đang tạo orders...');
      await _seedOrders();
      _log('✅ Đã tạo 8 orders');

      setState(() {
        _status = '🎉 Hoàn thành! Đã seed tất cả dữ liệu.';
      });
    } catch (e) {
      setState(() {
        _status = '❌ Lỗi: $e';
      });
      _log('❌ Lỗi: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _seedCustomers() async {
    final customers = [
      {
        'customerId': 'CUS001',
        'email': 'nguyenvana@email.com',
        'fullName': 'Nguyễn Văn A',
        'phoneNumber': '0901234567',
        'address': '123 Nguyễn Huệ, Quận 1',
        'city': 'Hồ Chí Minh',
        'postalCode': '700000',
        'createdAt': Timestamp.now(),
        'isActive': true,
      },
      {
        'customerId': 'CUS002',
        'email': 'tranthib@email.com',
        'fullName': 'Trần Thị B',
        'phoneNumber': '0912345678',
        'address': '456 Lê Lợi, Quận 3',
        'city': 'Hồ Chí Minh',
        'postalCode': '700000',
        'createdAt': Timestamp.now(),
        'isActive': true,
      },
      {
        'customerId': 'CUS003',
        'email': 'levanc@email.com',
        'fullName': 'Lê Văn C',
        'phoneNumber': '0923456789',
        'address': '789 Trần Phú, Ba Đình',
        'city': 'Hà Nội',
        'postalCode': '100000',
        'createdAt': Timestamp.now(),
        'isActive': true,
      },
      {
        'customerId': 'CUS004',
        'email': 'phamthid@email.com',
        'fullName': 'Phạm Thị D',
        'phoneNumber': '0934567890',
        'address': '321 Bạch Đằng',
        'city': 'Đà Nẵng',
        'postalCode': '550000',
        'createdAt': Timestamp.now(),
        'isActive': true,
      },
      {
        'customerId': 'CUS005',
        'email': 'hoangvane@email.com',
        'fullName': 'Hoàng Văn E',
        'phoneNumber': '0945678901',
        'address': '654 Hùng Vương',
        'city': 'Cần Thơ',
        'postalCode': '900000',
        'createdAt': Timestamp.now(),
        'isActive': false,
      },
    ];

    for (var customer in customers) {
      await _firestore
          .collection('customers')
          .doc(customer['customerId'] as String)
          .set(customer);
    }
  }

  Future<void> _seedProducts() async {
    final products = [
      // Electronics (3 sản phẩm)
      {
        'productId': 'PRD001',
        'name': 'iPhone 15 Pro Max',
        'description': 'Điện thoại Apple iPhone 15 Pro Max 256GB',
        'price': 34990000.0,
        'category': 'Electronics',
        'brand': 'Apple',
        'stock': 50,
        'imageUrl': 'https://example.com/iphone15.jpg',
        'rating': 4.8,
        'reviewCount': 156,
        'isAvailable': true,
        'createdAt': Timestamp.now(),
      },
      {
        'productId': 'PRD002',
        'name': 'Samsung Galaxy S24 Ultra',
        'description': 'Điện thoại Samsung Galaxy S24 Ultra 512GB',
        'price': 32990000.0,
        'category': 'Electronics',
        'brand': 'Samsung',
        'stock': 35,
        'imageUrl': 'https://example.com/s24ultra.jpg',
        'rating': 4.7,
        'reviewCount': 98,
        'isAvailable': true,
        'createdAt': Timestamp.now(),
      },
      {
        'productId': 'PRD003',
        'name': 'MacBook Pro M3',
        'description': 'Laptop Apple MacBook Pro 14 inch M3 Pro',
        'price': 49990000.0,
        'category': 'Electronics',
        'brand': 'Apple',
        'stock': 20,
        'imageUrl': 'https://example.com/macbook.jpg',
        'rating': 4.9,
        'reviewCount': 45,
        'isAvailable': true,
        'createdAt': Timestamp.now(),
      },
      // Clothing (3 sản phẩm)
      {
        'productId': 'PRD004',
        'name': 'Áo Polo Nam',
        'description': 'Áo Polo nam cotton cao cấp, form regular fit',
        'price': 450000.0,
        'category': 'Clothing',
        'brand': 'Uniqlo',
        'stock': 100,
        'imageUrl': 'https://example.com/polo.jpg',
        'rating': 4.5,
        'reviewCount': 234,
        'isAvailable': true,
        'createdAt': Timestamp.now(),
      },
      {
        'productId': 'PRD005',
        'name': 'Quần Jeans Nữ',
        'description': 'Quần jeans nữ ống rộng, chất liệu denim',
        'price': 650000.0,
        'category': 'Clothing',
        'brand': 'Levis',
        'stock': 80,
        'imageUrl': 'https://example.com/jeans.jpg',
        'rating': 4.3,
        'reviewCount': 167,
        'isAvailable': true,
        'createdAt': Timestamp.now(),
      },
      {
        'productId': 'PRD006',
        'name': 'Áo Khoác Hoodie',
        'description': 'Áo khoác hoodie unisex, chất nỉ dày dặn',
        'price': 550000.0,
        'category': 'Clothing',
        'brand': 'Zara',
        'stock': 0,
        'imageUrl': 'https://example.com/hoodie.jpg',
        'rating': 4.6,
        'reviewCount': 89,
        'isAvailable': false,
        'createdAt': Timestamp.now(),
      },
      // Food (3 sản phẩm)
      {
        'productId': 'PRD007',
        'name': 'Cà Phê Rang Xay',
        'description': 'Cà phê rang xay nguyên chất Đà Lạt 500g',
        'price': 180000.0,
        'category': 'Food',
        'brand': 'Trung Nguyên',
        'stock': 200,
        'imageUrl': 'https://example.com/coffee.jpg',
        'rating': 4.7,
        'reviewCount': 312,
        'isAvailable': true,
        'createdAt': Timestamp.now(),
      },
      {
        'productId': 'PRD008',
        'name': 'Hạt Điều Rang Muối',
        'description': 'Hạt điều rang muối Bình Phước 1kg',
        'price': 350000.0,
        'category': 'Food',
        'brand': 'Lafooco',
        'stock': 150,
        'imageUrl': 'https://example.com/cashew.jpg',
        'rating': 4.8,
        'reviewCount': 178,
        'isAvailable': true,
        'createdAt': Timestamp.now(),
      },
      {
        'productId': 'PRD009',
        'name': 'Mật Ong Nguyên Chất',
        'description': 'Mật ong hoa cà phê nguyên chất 500ml',
        'price': 250000.0,
        'category': 'Food',
        'brand': 'Honeymart',
        'stock': 75,
        'imageUrl': 'https://example.com/honey.jpg',
        'rating': 4.4,
        'reviewCount': 92,
        'isAvailable': true,
        'createdAt': Timestamp.now(),
      },
      // Books (3 sản phẩm)
      {
        'productId': 'PRD010',
        'name': 'Đắc Nhân Tâm',
        'description': 'Sách Đắc Nhân Tâm - Dale Carnegie',
        'price': 88000.0,
        'category': 'Books',
        'brand': 'NXB Trẻ',
        'stock': 500,
        'imageUrl': 'https://example.com/dacnhantam.jpg',
        'rating': 4.9,
        'reviewCount': 1024,
        'isAvailable': true,
        'createdAt': Timestamp.now(),
      },
      {
        'productId': 'PRD011',
        'name': 'Nhà Giả Kim',
        'description': 'Sách Nhà Giả Kim - Paulo Coelho',
        'price': 79000.0,
        'category': 'Books',
        'brand': 'NXB Hội Nhà Văn',
        'stock': 350,
        'imageUrl': 'https://example.com/nhagiakim.jpg',
        'rating': 4.8,
        'reviewCount': 876,
        'isAvailable': true,
        'createdAt': Timestamp.now(),
      },
      {
        'productId': 'PRD012',
        'name': 'Clean Code',
        'description': 'Clean Code: A Handbook of Agile Software Craftsmanship',
        'price': 650000.0,
        'category': 'Books',
        'brand': 'Pearson',
        'stock': 45,
        'imageUrl': 'https://example.com/cleancode.jpg',
        'rating': 4.9,
        'reviewCount': 234,
        'isAvailable': true,
        'createdAt': Timestamp.now(),
      },
      // Toys (3 sản phẩm)
      {
        'productId': 'PRD013',
        'name': 'Lego City Police',
        'description': 'Bộ Lego City Police Station 743 mảnh ghép',
        'price': 1290000.0,
        'category': 'Toys',
        'brand': 'Lego',
        'stock': 30,
        'imageUrl': 'https://example.com/lego.jpg',
        'rating': 4.8,
        'reviewCount': 67,
        'isAvailable': true,
        'createdAt': Timestamp.now(),
      },
      {
        'productId': 'PRD014',
        'name': 'Rubik 3x3',
        'description': 'Rubik 3x3 GAN 356 M chính hãng',
        'price': 450000.0,
        'category': 'Toys',
        'brand': 'GAN',
        'stock': 60,
        'imageUrl': 'https://example.com/rubik.jpg',
        'rating': 4.6,
        'reviewCount': 123,
        'isAvailable': true,
        'createdAt': Timestamp.now(),
      },
      {
        'productId': 'PRD015',
        'name': 'Gấu Bông Teddy',
        'description': 'Gấu bông Teddy size lớn 80cm',
        'price': 350000.0,
        'category': 'Toys',
        'brand': 'TeddyLand',
        'stock': 40,
        'imageUrl': 'https://example.com/teddy.jpg',
        'rating': 4.5,
        'reviewCount': 89,
        'isAvailable': true,
        'createdAt': Timestamp.now(),
      },
    ];

    for (var product in products) {
      await _firestore
          .collection('products')
          .doc(product['productId'] as String)
          .set(product);
    }
  }

  Future<void> _seedOrders() async {
    final orders = [
      // Order 1: pending
      {
        'orderId': 'ORD001',
        'customerId': 'CUS001',
        'items': [
          {
            'productId': 'PRD001',
            'productName': 'iPhone 15 Pro Max',
            'quantity': 1,
            'price': 34990000.0,
          },
          {
            'productId': 'PRD010',
            'productName': 'Đắc Nhân Tâm',
            'quantity': 2,
            'price': 88000.0,
          },
        ],
        'subtotal': 35166000.0,
        'shippingFee': 30000.0,
        'total': 35196000.0,
        'orderDate': Timestamp.now(),
        'shippingAddress': '123 Nguyễn Huệ, Quận 1, Hồ Chí Minh',
        'status': 'pending',
        'paymentMethod': 'card',
        'paymentStatus': 'pending',
        'notes': 'Giao hàng giờ hành chính',
      },
      // Order 2: confirmed
      {
        'orderId': 'ORD002',
        'customerId': 'CUS002',
        'items': [
          {
            'productId': 'PRD004',
            'productName': 'Áo Polo Nam',
            'quantity': 3,
            'price': 450000.0,
          },
          {
            'productId': 'PRD005',
            'productName': 'Quần Jeans Nữ',
            'quantity': 2,
            'price': 650000.0,
          },
        ],
        'subtotal': 2650000.0,
        'shippingFee': 30000.0,
        'total': 2680000.0,
        'orderDate': Timestamp.now(),
        'shippingAddress': '456 Lê Lợi, Quận 3, Hồ Chí Minh',
        'status': 'confirmed',
        'paymentMethod': 'cash',
        'paymentStatus': 'pending',
        'notes': null,
      },
      // Order 3: processing
      {
        'orderId': 'ORD003',
        'customerId': 'CUS003',
        'items': [
          {
            'productId': 'PRD007',
            'productName': 'Cà Phê Rang Xay',
            'quantity': 5,
            'price': 180000.0,
          },
          {
            'productId': 'PRD008',
            'productName': 'Hạt Điều Rang Muối',
            'quantity': 2,
            'price': 350000.0,
          },
        ],
        'subtotal': 1600000.0,
        'shippingFee': 30000.0,
        'total': 1630000.0,
        'orderDate': Timestamp.now(),
        'shippingAddress': '789 Trần Phú, Ba Đình, Hà Nội',
        'status': 'processing',
        'paymentMethod': 'bank_transfer',
        'paymentStatus': 'paid',
        'notes': 'Đóng gói cẩn thận',
      },
      // Order 4: shipped
      {
        'orderId': 'ORD004',
        'customerId': 'CUS004',
        'items': [
          {
            'productId': 'PRD013',
            'productName': 'Lego City Police',
            'quantity': 1,
            'price': 1290000.0,
          },
          {
            'productId': 'PRD015',
            'productName': 'Gấu Bông Teddy',
            'quantity': 2,
            'price': 350000.0,
          },
        ],
        'subtotal': 1990000.0,
        'shippingFee': 30000.0,
        'total': 2020000.0,
        'orderDate': Timestamp.now(),
        'shippingAddress': '321 Bạch Đằng, Đà Nẵng',
        'status': 'shipped',
        'paymentMethod': 'card',
        'paymentStatus': 'paid',
        'notes': 'Quà tặng sinh nhật',
      },
      // Order 5: delivered
      {
        'orderId': 'ORD005',
        'customerId': 'CUS001',
        'items': [
          {
            'productId': 'PRD002',
            'productName': 'Samsung Galaxy S24 Ultra',
            'quantity': 1,
            'price': 32990000.0,
          },
        ],
        'subtotal': 32990000.0,
        'shippingFee': 30000.0,
        'total': 33020000.0,
        'orderDate': Timestamp.now(),
        'shippingAddress': '123 Nguyễn Huệ, Quận 1, Hồ Chí Minh',
        'status': 'delivered',
        'paymentMethod': 'card',
        'paymentStatus': 'paid',
        'notes': null,
      },
      // Order 6: cancelled
      {
        'orderId': 'ORD006',
        'customerId': 'CUS002',
        'items': [
          {
            'productId': 'PRD003',
            'productName': 'MacBook Pro M3',
            'quantity': 1,
            'price': 49990000.0,
          },
        ],
        'subtotal': 49990000.0,
        'shippingFee': 30000.0,
        'total': 50020000.0,
        'orderDate': Timestamp.now(),
        'shippingAddress': '456 Lê Lợi, Quận 3, Hồ Chí Minh',
        'status': 'cancelled',
        'paymentMethod': 'bank_transfer',
        'paymentStatus': 'failed',
        'notes': 'Khách hàng hủy do đổi ý',
      },
      // Order 7: delivered
      {
        'orderId': 'ORD007',
        'customerId': 'CUS003',
        'items': [
          {
            'productId': 'PRD011',
            'productName': 'Nhà Giả Kim',
            'quantity': 1,
            'price': 79000.0,
          },
          {
            'productId': 'PRD012',
            'productName': 'Clean Code',
            'quantity': 1,
            'price': 650000.0,
          },
          {
            'productId': 'PRD010',
            'productName': 'Đắc Nhân Tâm',
            'quantity': 3,
            'price': 88000.0,
          },
        ],
        'subtotal': 993000.0,
        'shippingFee': 30000.0,
        'total': 1023000.0,
        'orderDate': Timestamp.now(),
        'shippingAddress': '789 Trần Phú, Ba Đình, Hà Nội',
        'status': 'delivered',
        'paymentMethod': 'cash',
        'paymentStatus': 'paid',
        'notes': null,
      },
      // Order 8: pending
      {
        'orderId': 'ORD008',
        'customerId': 'CUS004',
        'items': [
          {
            'productId': 'PRD014',
            'productName': 'Rubik 3x3',
            'quantity': 2,
            'price': 450000.0,
          },
          {
            'productId': 'PRD009',
            'productName': 'Mật Ong Nguyên Chất',
            'quantity': 1,
            'price': 250000.0,
          },
        ],
        'subtotal': 1150000.0,
        'shippingFee': 30000.0,
        'total': 1180000.0,
        'orderDate': Timestamp.now(),
        'shippingAddress': '321 Bạch Đằng, Đà Nẵng',
        'status': 'pending',
        'paymentMethod': 'cash',
        'paymentStatus': 'pending',
        'notes': 'Gọi trước khi giao',
      },
    ];

    for (var order in orders) {
      await _firestore
          .collection('orders')
          .doc(order['orderId'] as String)
          .set(order);
    }
  }

  Future<void> _clearAllData() async {
    setState(() {
      _isLoading = true;
      _status = 'Đang xóa dữ liệu cũ...';
      _logs.clear();
    });

    try {
      _log('🗑 Đang xóa customers...');
      var customers = await _firestore.collection('customers').get();
      for (var doc in customers.docs) {
        await doc.reference.delete();
      }
      _log('✅ Đã xóa ${customers.docs.length} customers');

      _log('🗑 Đang xóa products...');
      var products = await _firestore.collection('products').get();
      for (var doc in products.docs) {
        await doc.reference.delete();
      }
      _log('✅ Đã xóa ${products.docs.length} products');

      _log('🗑 Đang xóa orders...');
      var orders = await _firestore.collection('orders').get();
      for (var doc in orders.docs) {
        await doc.reference.delete();
      }
      _log('✅ Đã xóa ${orders.docs.length} orders');

      setState(() {
        _status = '🎉 Đã xóa tất cả dữ liệu!';
      });
    } catch (e) {
      setState(() {
        _status = '❌ Lỗi: $e';
      });
      _log('❌ Lỗi: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Firestore Seeder - 2251172397'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const Icon(Icons.cloud_upload, size: 48, color: Colors.blue),
                    const SizedBox(height: 8),
                    Text(
                      _status,
                      style: const TextStyle(fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                    if (_isLoading) ...[
                      const SizedBox(height: 16),
                      const CircularProgressIndicator(),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _isLoading ? null : _seedData,
                    icon: const Icon(Icons.add_circle),
                    label: const Text('Seed Dữ Liệu'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.all(16),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _isLoading ? null : _clearAllData,
                    icon: const Icon(Icons.delete),
                    label: const Text('Xóa Tất Cả'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.all(16),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'Dữ liệu sẽ được tạo:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('• 5 customers (khách hàng)'),
                    Text('• 15 products (sản phẩm - 3 mỗi category)'),
                    Text('  - Electronics, Clothing, Food, Books, Toys'),
                    Text('• 8 orders (đơn hàng)'),
                    Text('  - pending, confirmed, processing, shipped'),
                    Text('  - delivered, cancelled'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Logs:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: Card(
                child: ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: _logs.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Text(_logs[index]),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
