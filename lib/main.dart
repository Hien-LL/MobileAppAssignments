import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'UTH SmartTasks',
      theme: ThemeData(
        primaryColor: const Color(0xFF2196F3),
        scaffoldBackgroundColor: Colors.white,
      ),
      // Bắt đầu app không có dữ liệu gì cả
      home: const ForgetPasswordScreen(),
    );
  }
}

// ================= WIDGET DÙNG CHUNG =================
class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        Icon(Icons.account_balance, size: 60, color: Color(0xFF00695C)),
        SizedBox(height: 10),
        Text(
          "UTH",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF00695C)),
        ),
        Text(
          "UNIVERSITY\nOF TRANSPORT\nHOCHIMINH CITY",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 10, color: Colors.red, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 20),
        Text(
          "SmartTasks",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blue),
        ),
        SizedBox(height: 30),
      ],
    );
  }
}

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  const CustomButton({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25))),
        onPressed: onPressed,
        child: Text(text, style: const TextStyle(fontSize: 16, color: Colors.white)),
      ),
    );
  }
}

// ================= MÀN HÌNH 1 =================

class ForgetPasswordScreen extends StatefulWidget {
  final String? confirmedEmail;
  final String? confirmedOtp;
  final String? confirmedPassword;

  const ForgetPasswordScreen({
    super.key,
    this.confirmedEmail,
    this.confirmedOtp,
    this.confirmedPassword,
  });

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    bool isCompleted = widget.confirmedPassword != null;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                const HeaderWidget(),

                // Thay đổi tiêu đề dựa trên trạng thái
                Text(
                  isCompleted ? "Confirm" : "Forget Password?",
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Text(
                  isCompleted
                      ? "We are here to help you!"
                      : "Enter your Email, we will send you a verification code.",
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 30),

                if (isCompleted) ...[
                  _buildReadOnlyField(Icons.person_outline, widget.confirmedEmail ?? ""),
                  const SizedBox(height: 15),
                  _buildReadOnlyField(Icons.check_circle_outline, widget.confirmedOtp ?? ""),
                  const SizedBox(height: 15),
                  TextField(
                    readOnly: true,
                    obscureText: true,
                    controller: TextEditingController(text: widget.confirmedPassword),
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.lock_outline),
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: 40),
                  CustomButton(
                    text: "Summit",
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Flow hoàn tất!")));
                    },
                  ),
                ]

                // NẾU CHƯA HOÀN THÀNH (SHOW GIAO DIỆN NHẬP EMAIL)
                else ...[
                  TextField(
                    controller: _emailController,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.email_outlined),
                      hintText: "Your Email",
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: 40), // Tăng khoảng cách thay vì Spacer để tránh lỗi layout
                  CustomButton(
                    text: "Next",
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => VerificationScreen(email: _emailController.text),
                        ),
                      );
                    },
                  ),
                ],

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildReadOnlyField(IconData icon, String value) {
    return TextField(
      readOnly: true,
      controller: TextEditingController(text: value),
      decoration: InputDecoration(
        prefixIcon: Icon(icon),
        filled: true,
        fillColor: Colors.grey[100],
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
      ),
    );
  }
}

// ================= MÀN HÌNH 2: VERIFICATION =================

class VerificationScreen extends StatelessWidget {
  final String email;
  VerificationScreen({super.key, required this.email});

  final TextEditingController _otpController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios, color: Colors.blue), onPressed: () => Navigator.pop(context)),
        backgroundColor: Colors.transparent, elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              const HeaderWidget(),
              const Text("Verify Code", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 30),
              // Fake 5 ô input
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(5, (index) => Container(
                  width: 50, height: 50,
                  decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(10)),
                  child: const Center(child: Text("*", style: TextStyle(fontSize: 24))),
                )),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: TextField(controller: _otpController, textAlign: TextAlign.center, decoration: const InputDecoration(hintText: "Nhập OTP demo (vd: 123456)")),
              ),
              const SizedBox(height: 40),
              CustomButton(
                text: "Next",
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ResetPasswordScreen(
                          email: email,
                          otp: _otpController.text.isEmpty ? "123456" : _otpController.text
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= MÀN HÌNH 3: RESET PASSWORD =================

class ResetPasswordScreen extends StatelessWidget {
  final String email;
  final String otp;
  ResetPasswordScreen({super.key, required this.email, required this.otp});

  final TextEditingController _passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios, color: Colors.blue), onPressed: () => Navigator.pop(context)),
        backgroundColor: Colors.transparent, elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              const HeaderWidget(),
              const Text("Create new password", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 30),
              TextField(
                controller: _passController, obscureText: true,
                decoration: InputDecoration(prefixIcon: const Icon(Icons.lock_outline), hintText: "Password", filled: true, fillColor: Colors.grey[100], border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none)),
              ),
              const SizedBox(height: 15),
              TextField(
                obscureText: true,
                decoration: InputDecoration(prefixIcon: const Icon(Icons.lock_outline), hintText: "Confirm Password", filled: true, fillColor: Colors.grey[100], border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none)),
              ),
              const SizedBox(height: 40),
              CustomButton(
                text: "Next",
                onPressed: () {
                  // ============ KEY LOGIC Ở ĐÂY ============
                  // Xóa hết stack cũ và quay về Màn hình 1 nhưng kèm theo dữ liệu
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ForgetPasswordScreen(
                        confirmedEmail: email,
                        confirmedOtp: otp,
                        confirmedPassword: _passController.text,
                      ),
                    ),
                        (route) => false,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}