import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
// Import các màn hình của bạn
import 'login_screen.dart';
import 'profile_screen.dart';

void main() async {
  // ... (Code khởi tạo Firebase) ...
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: AuthGate(), // Thay vì gọi thẳng LoginScreen, hãy gọi Cổng kiểm soát
    );
  }
}

// Đây là "Màn hình thứ 3" (nhưng nó ẩn, chỉ làm nhiệm vụ điều hướng)
class AuthGate extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // 1. Nếu đang chờ kiểm tra (Loading)
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        // 2. Nếu đã có dữ liệu User (Đã đăng nhập) -> Vào Profile
        if (snapshot.hasData) {
          return ProfileScreen(user: snapshot.data!);
        }

        // 3. Nếu chưa có dữ liệu (Chưa đăng nhập) -> Vào Login
        return LoginScreen();
      },
    );
  }
}