# 🛒 Shop Online - Flutter E-Commerce App

> **MSSV:** 2251172397  
> **Môn học:** Lập trình di động  
> **Công nghệ:** Flutter + Firebase Firestore

---

## 📱 Giới thiệu

Ứng dụng cửa hàng trực tuyến được xây dựng bằng Flutter và Firebase Firestore. Cho phép người dùng xem sản phẩm, thêm vào giỏ hàng, đặt hàng và quản lý đơn hàng.

## ✨ Tính năng

### 🔐 Xác thực
- Đăng nhập bằng email
- Đăng ký tài khoản mới
- Lưu phiên đăng nhập (SharedPreferences)

### 📦 Sản phẩm
- Xem danh sách sản phẩm (real-time)
- Tìm kiếm sản phẩm
- Lọc theo danh mục (Electronics, Clothing, Food, Books, Toys)
- Xem chi tiết sản phẩm
- Hiển thị badge "Hết hàng"

### 🛒 Giỏ hàng
- Thêm sản phẩm vào giỏ hàng
- Tăng/giảm số lượng
- Xóa sản phẩm
- Tính tổng tiền tự động

### 📋 Đơn hàng
- Đặt hàng với địa chỉ tự động điền
- Chọn phương thức thanh toán
- Xem danh sách đơn hàng (real-time)
- Xem chi tiết đơn hàng
- Hủy đơn hàng (trạng thái pending)

## 🏗️ Cấu trúc dự án

```
lib/
├── main.dart                      # Entry point
├── firebase_options.dart          # Firebase config
│
├── models/                        # Data models
│   ├── customer.dart
│   ├── product.dart
│   └── order.dart
│
├── repositories/                  # Firestore CRUD
│   ├── customer_repository.dart
│   ├── product_repository.dart
│   └── order_repository.dart
│
├── services/
│   └── firebase_service.dart
│
├── screens/
│   ├── auth/                      # Login, Register
│   ├── home/                      # Main screen with tabs
│   ├── product/                   # Product list & detail
│   ├── cart/                      # Cart & checkout
│   └── order/                     # Order list & detail
│
└── seeder/
    └── firestore_seeder.dart      # Sample data generator
```

## 🔥 Firebase Collections

| Collection | Mô tả |
|------------|-------|
| `customers` | Thông tin khách hàng |
| `products` | Danh sách sản phẩm |
| `orders` | Đơn hàng (chứa array items) |

## 🚀 Cài đặt & Chạy

### Yêu cầu
- Flutter SDK >= 3.0.0
- Dart SDK >= 3.0.0
- Firebase project đã cấu hình

### Bước 1: Clone & cài đặt dependencies
```bash
flutter pub get
```

### Bước 2: Chạy ứng dụng
```bash
# Trên Android
flutter run -d <device_id>

# Trên Windows
flutter run -d windows
```

### Bước 3: Seed dữ liệu mẫu (tùy chọn)
```bash
flutter run -t lib/seeder/firestore_seeder.dart
```

## 📂 Dependencies

```yaml
dependencies:
  firebase_core: ^3.12.1
  cloud_firestore: ^5.6.6
  shared_preferences: ^2.5.3
```

## 🎨 Screenshots

| Đăng nhập | Danh sách sản phẩm | Chi tiết sản phẩm |
|-----------|-------------------|------------------|
| Login với email | Tìm kiếm & lọc | Chọn số lượng |

| Giỏ hàng | Đặt hàng | Danh sách đơn |
|----------|----------|--------------|
| Quản lý số lượng | Địa chỉ tự động điền | Trạng thái màu sắc |

## 📝 Tài khoản test

Sau khi chạy seeder, bạn có thể đăng nhập với các email sau:
- `nguyenvana@email.com`
- `tranvanb@email.com`
- `lehongc@email.com`
- `phamthid@email.com`
- `vominh@email.com`

## 🔧 Công nghệ sử dụng

- **Flutter** - Cross-platform UI framework
- **Firebase Firestore** - NoSQL cloud database
- **SharedPreferences** - Local storage
- **StreamBuilder** - Real-time updates
- **Repository Pattern** - Data layer abstraction


**MSSV:** 2251172397

