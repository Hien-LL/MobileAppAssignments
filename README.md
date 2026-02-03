-Flutter Task Management App (Local Storage)Ứng dụng quản lý công việc (Todo List) đơn giản nhưng mạnh mẽ, được xây dựng bằng Flutter. Ứng dụng tập trung vào việc xử lý dữ liệu bền vững cục bộ và cập nhật giao diện thời gian thực bằng Pattern Provider.
Mục tiêu bài tậpPersistence: Lưu trữ dữ liệu vào bộ nhớ máy, không bị mất khi thoát ứng dụng.State Management: Sử dụng Provider để quản lý trạng thái tập trung và cập nhật UI ngay lập tức.Asynchronous Programming: Thực thi các thao tác đọc/ghi dữ liệu mà không gây giật lag giao diện (Non-blocking UI).
-Kiến trúc ứng dụngDự án được tổ chức theo mô hình phân lớp rõ rệt:Lớp (Layer)File tiêu biểuNhiệm vụModelstask.dartĐịnh nghĩa cấu trúc dữ liệu Task và chuyển đổi JSON.Servicestask_service.dartXử lý trực tiếp với shared_preferences (Đọc/Ghi vào ổ cứng).Providerstask_provider.dartGiữ danh sách Task hiện tại, gọi Service và báo UI vẽ lại.Screenstask_screen.dartHiển thị danh sách và nhận tương tác từ người dùng.
-Các tính năng chínhHiển thị danh sách: Load dữ liệu từ máy ngay khi mở app.Thêm mới (Optimistic UI): Khi nhấn lưu, Task hiện lên danh sách ngay lập tức trong khi tiến trình lưu vào máy chạy ngầm.Cập nhật trạng thái: Thay đổi tiêu đề, mô tả hoặc trạng thái (Pending/Completed).Xóa Task: Loại bỏ dữ liệu cả trên giao diện lẫn bộ nhớ cục bộ.Lưu trữ bền vững: Sử dụng JSON format để lưu Task Object vào Shared Preferences.
-Cài đặt & Sử dụng1. Thêm thư viện vào pubspec.yamlYAMLdependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.1
  shared_preferences: ^2.2.2
2. Cấu trúc dữ liệu (Model)Task được lưu trữ dưới dạng String JSON để tương thích với Local Storage:DartMap<String, dynamic> toJson() => {
  'id': id,
  'title': title,
  'dueDate': dueDate.toIso8601String(),
  'status': status,
};
-Kết quả đạt đượcHiểu rõ cách hoạt động của ChangeNotifier và Consumer/watch trong Provider.Làm chủ quy trình chuyển đổi dữ liệu từ Object <-> JSON <-> String để lưu trữ.Đảm bảo tính nhất quán của dữ liệu (Data Integrity) giữa bộ nhớ RAM và bộ nhớ máy.
