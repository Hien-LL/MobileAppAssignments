import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'auth_service.dart';
import 'profile_screen.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isLoading = false;

  void _handleGoogleSignIn() async {
    setState(() => _isLoading = true);

    // Gọi hàm đăng nhập từ AuthService
    User? user = await AuthService().signInWithGoogle();

    setState(() => _isLoading = false);

    if (user != null) {
      // Điều hướng sang màn hình Profile nếu thành công
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => ProfileScreen(user: user)),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Đăng nhập thất bại hoặc đã bị hủy!")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // --- Phần trên: Logo & Tên App ---
              Column(
                children: [
                  SizedBox(height: 40),
                  // Thay 'assets/logo.png' bằng đường dẫn logo trường UTH của bạn
                  Image.asset(
                    'assets/uth_logo.png',
                    height: 120,
                    errorBuilder: (context, error, stackTrace) =>
                        Icon(Icons.school, size: 100, color: Colors.blue),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "SmartTasks",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue[700],
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "A simple and efficient to-do app",
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),

              // --- Phần giữa: Welcome & Nút đăng nhập ---
              Column(
                children: [
                  Text(
                    "Welcome",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Ready to explore? Log in to get started.",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                  SizedBox(height: 30),

                  // Nút Sign in with Google
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton.icon(
                      onPressed: _isLoading ? null : _handleGoogleSignIn,
                      icon: _isLoading
                          ? SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                      // Bạn cần thêm logo google vào assets
                          : Image.asset('assets/google_icon.png', height: 24, errorBuilder: (_,__,___) => Icon(Icons.login)),
                      label: Text(
                        "SIGN IN WITH GOOGLE",
                        style: TextStyle(
                          color: Colors.blue[700],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.blue.shade100),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              // --- Phần dưới: Footer ---
              Text(
                "© UTHSmartTasks",
                style: TextStyle(color: Colors.grey[400], fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}