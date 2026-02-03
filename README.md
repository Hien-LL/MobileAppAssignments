##UTH smart task

Ứng dụng quản lý công việc (Todo List) được xây dựng bằng Flutter, tập trung vào việc xử lý dữ liệu bền vững cục bộ và cập nhật giao diện thời gian thực.

---

##Mục tiêu bài tập
* **Persistence:** Dữ liệu được lưu trữ an toàn trong bộ nhớ máy, không bị mất khi khởi động lại ứng dụng.
* **State Management:** Sử dụng `Provider` để quản lý trạng thái tập trung, giúp code sạch và dễ bảo trì.
* **Optimistic UI:** Cập nhật giao diện ngay lập tức khi người dùng thao tác (Thêm/Sửa/Xóa) để tạo trải nghiệm mượt mà.

---

##Kiến trúc ứng dụng

Dự án tuân thủ mô hình phân lớp (Layered Architecture) giúp tách biệt logic nghiệp vụ và giao diện:

| Lớp (Layer) | Thành phần | Nhiệm vụ chính |
| :--- | :--- | :--- |
| **Models** | `task.dart` | Định nghĩa cấu trúc dữ liệu và logic chuyển đổi JSON. |
| **Services** | `task_service.dart` | Giao tiếp trực tiếp với `shared_preferences` để đọc/ghi dữ liệu. |
| **Providers** | `task_provider.dart` | Trung gian điều phối dữ liệu giữa Service và giao diện (UI). |
| **UI Layers** | `screens/` | Hiển thị dữ liệu và nhận tương tác từ người dùng. |

[Image of Flutter Provider architecture with local storage interaction]

---

## Các tính năng cốt lõi

### 1. Lưu trữ dữ liệu bền vững
Sử dụng `shared_preferences` để lưu danh sách công việc dưới dạng chuỗi JSON. Điều này giúp ứng dụng ghi nhớ mọi thay đổi ngay cả khi tắt nguồn.

### 2. Cập nhật giao diện tức thì
Nhờ cơ chế `notifyListeners()` trong Provider, danh sách công việc sẽ được vẽ lại ngay khi có thay đổi mà không cần tải lại toàn bộ trang.

### 3. Xử lý dữ liệu thông minh
* Tự động khởi tạo và tải dữ liệu cũ khi ứng dụng vừa mở.
* Xử lý lỗi linh hoạt khi dữ liệu JSON bị trống hoặc sai định dạng.

---

## Cài đặt thư viện

Để ứng dụng chạy đúng, hãy đảm bảo file `pubspec.yaml` của bạn có các thư viện sau:

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.1
  shared_preferences: ^2.2.2
