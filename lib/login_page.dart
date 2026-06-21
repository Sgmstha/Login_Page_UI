import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _isLoading = false;
  bool _isPasswordVisible = false;

  //color
  final Color _primaryColor = const Color(0xFF4F46E4);
  final Color _darkTextColor = const Color(0xFF0F172A);
  final Color _bodyTetxColor = const Color(0xFF475569);
  final Color _borderColor = const Color(0xFFE2E8F0);
  final Color _bgLight = const Color(0xFFF8FAFC);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      body: Stack(
        children: [
          _Backgrounddecoration(color: _primaryColor),
          SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    physics: BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      children: [
                        _LoginHeader(
                          darkColor: _darkTextColor,
                          bodyColor: _bodyTetxColor,
                        ),
                        const SizedBox(height: 48),
                        _LoginFormFields(
                          primaryColor: _primaryColor,
                          darkColor: _darkTextColor,
                          bodyColor: _bodyTetxColor,
                          borderColor: _borderColor,
                          isPasswordVisible: _isPasswordVisible,
                        ),
                        const SizedBox(height: 20,),
                        _LoginButton(btnColor: _darkTextColor),
                        const SizedBox(height: 20,),
                        _FooterSection(
                          primaryColor: _primaryColor,
                          bodyColor: _bodyTetxColor,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

//widget box shape circle
class _Backgrounddecoration extends StatelessWidget {
  final Color color;

  const _Backgrounddecoration({required this.color});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: -60,
          left: -60,
          child: _blob(280, color.withOpacity(0.08)),
        ),

        Positioned(
          bottom: -80,
          right: -60,
          child: _blob(230, color.withOpacity(0.08)),
        ),
      ],
    );
  }

  Widget _blob(double size, Color color) =>
      Container(
        width: size,
        height: size,
        decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      );
}

//login header

class _LoginHeader extends StatelessWidget {
  final Color darkColor, bodyColor;

  const _LoginHeader({required this.darkColor, required this.bodyColor});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 70),
        Text(
          "Welcome back",
          style: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.w800,
            color: darkColor,
            letterSpacing: -0.5,
          ),
        ),

        Text(
          "Enter Your Credentials to Continue",
          style: TextStyle(fontSize: 16, color: bodyColor, height: 1.5),
        ),
      ],
    );
  }
}

class _LoginFormFields extends StatelessWidget {
  final Color darkColor, bodyColor, borderColor, primaryColor;
  final bool isPasswordVisible;

  const _LoginFormFields({
    required this.darkColor,
    required this.bodyColor,
    required this.borderColor,
    required this.primaryColor,
    required this.isPasswordVisible,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label("Email Address"),
        _inputField("Enter your Email Address", Icons.mail_outline_rounded),
        const SizedBox(height: 24),
        _label("Password"),
        _inputField(
          "Enter your Password",
          Icons.lock_open_rounded,
          isPassword: true,
          suffix: IconButton(
            onPressed: () {},
            icon: Icon(
              isPasswordVisible
                  ? Icons.visibility_rounded
                  : Icons.visibility_off_rounded,
              color: bodyColor,
              size: 20,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: const Size(0, 0),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              "Forgot Password?",
              style: TextStyle(
                color: primaryColor,
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _label(String text) =>
      Padding(
        padding: const EdgeInsetsGeometry.only(bottom: 10, left: 4),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: bodyColor.withOpacity(0.8),
            letterSpacing: 1.2,
          ),
        ),
      );

  Widget _inputField(String hint,
      IconData icon, {
        bool isPassword = false,
        Widget? suffix,
      }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: darkColor.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        obscureText: isPassword && isPasswordVisible,
        style: TextStyle(color: darkColor, fontWeight: FontWeight.w600),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: bodyColor.withOpacity(0.4), fontSize: 15),
          prefixIcon: Icon(icon, color: primaryColor, size: 20),
          suffixIcon: suffix,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 18),
        ),
      ),
    );
  }
}

//login button
class _LoginButton extends StatelessWidget {
  final Color btnColor;

  const _LoginButton({required this.btnColor});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
            backgroundColor: btnColor,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16)
            ),
            elevation: 0
        ),

        onPressed: () {},
        child: const Text(
          "Login", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
      ),

    );
  }
}
// widget footer
class _FooterSection extends StatelessWidget {
  final Color primaryColor, bodyColor;

  const _FooterSection({required this.primaryColor, required this.bodyColor});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
      Text(
      "New here? ",
      style: TextStyle(color: bodyColor)),
      TextButton(onPressed: () {},
        child: Text(
          "Create an Account", style: TextStyle(color: primaryColor, fontWeight: FontWeight.w800),
        ),
      ),
      ],
    );
  }
}
