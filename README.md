# th3_menu_monan_htp

## Mô tả dự án

Ứng dụng Flutter hiển thị danh sách món ăn và chi tiết món ăn. Dữ liệu được tải từ API, có tìm kiếm, lọc, và lưu dấu món ăn yêu thích. Giao diện thẻ món ăn có hình ảnh, thông tin cơ bản và tag.

## Chức năng chính

- Hiển thị danh sách món ăn theo lưới
- Tìm kiếm món ăn theo tên
- Lọc món ăn theo điều kiện
- Xem chi tiết món ăn (hình ảnh, danh mục, khu vực, hướng dẫn)
- Đánh dấu món ăn yêu thích
- Kéo để tải lại dữ liệu
- Hiển thị trạng thái lỗi và thử lại

## API

Dữ liệu lấy từ TheMealDB.

- Base URL: https://www.themealdb.com/api/json/v1/1
- Endpoint: /search.php?f=b

## Cấu trúc thư mục chính

- lib/main.dart: Điểm vào ứng dụng
- lib/models: Định nghĩa model dữ liệu
- lib/services: Gọi API và xử lý dữ liệu
- lib/screens: Màn hình danh sách và chi tiết
- lib/widgets: Thẻ món ăn và các widget hỗ trợ
- android: Cấu hình build cho Android
- ios: Cấu hình build cho iOS
- web: Tài nguyên và cấu hình cho Web
- windows: Cấu hình build cho Windows
- test: Kịch bản test

## Chạy ứng dụng

1. Cài Flutter SDK và các công cụ phụ trợ
2. Chạy lệnh:

```bash
flutter pub get
flutter run
```
