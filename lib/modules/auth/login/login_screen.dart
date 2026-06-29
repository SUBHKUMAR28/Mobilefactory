import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobilefactory/modules/auth/register/register_controller.dart';
import '../../../app/constants/app_colors.dart';
import '../register/register_screen.dart';
import 'login_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'login_controller.dart';

class LoginScreen extends GetView<LoginController> {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        backgroundColor: const Color(0xFF0D1117),
        resizeToAvoidBottomInset: true,
        body: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFF1A1A2E),
                          Color(0xFF16213E),
                          Color(0xFF0F0F1A),
                        ],
                      ),
                    ),
                    child: Column(
                      children: [
                        const SizedBox(height: 70),

                        // LOGO with blue glow
                        Container(
                          width: 130,
                          height: 130,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: const Color(0xFF1A1A2E),
                            border: Border.all(
                              color: const Color(0xFF1A6FC4),
                              width: 2.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF0A9EF5).withOpacity(0.35),
                                blurRadius: 30,
                                spreadRadius: 4,
                                offset: const Offset(0, 0),
                              ),
                            ],
                          ),
                          child: ClipOval(
                            child: Image.asset(
                              "assets/images/logo.png",
                              width: 120,
                              height: 120,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        // Brand name
                        const Text(
                          "MOBILE FACTORY",
                          style: TextStyle(
                            color: Color(0xFFE8EAF0),
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 3,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          "& ELECTRONICS",
                          style: TextStyle(
                            color: Color(0xFF5A8FC4),
                            fontSize: 10,
                            letterSpacing: 5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 8),

                        // Divider
                        Container(
                          width: 120,
                          height: 1,
                          color: const Color(0xFF1A6FC4).withOpacity(0.6),
                        ),
                        const SizedBox(height: 8),

                        const Text(
                          "BRINGING THE LATEST GADGETS TO YOUR DOORSTEP",
                          style: TextStyle(
                            color: Color(0xFF3A5A7A),
                            fontSize: 8.5,
                            letterSpacing: 1.2,
                          ),
                        ),

                        const Spacer(),

                        // Bottom dark card
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
                          decoration: const BoxDecoration(
                            color: Color(0xFF0D1117),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(28),
                              topRight: Radius.circular(28),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Color(0xFF0A9EF5),
                                blurRadius: 1,
                                offset: Offset(0, -1),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Card handle
                              Center(
                                child: Container(
                                  width: 48,
                                  height: 4,
                                  margin: const EdgeInsets.only(bottom: 20),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF1A6FC4).withOpacity(0.6),
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                ),
                              ),

                              const Text(
                                "Welcome Back 👋",
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFFE8EAF0),
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                "Login to your account to continue",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF4A6A8A),
                                ),
                              ),
                              const SizedBox(height: 24),

                              // Email Field
                              _inputField(
                                controller.email,
                                "Email address",
                                Icons.email_outlined,
                              ),
                              const SizedBox(height: 14),

                              // Password Field
                              Obx(() => _inputField(
                                    controller.password,
                                    "Password",
                                    Icons.lock_outline,
                                    isPassword: true,
                                    isObscure: controller.isObscure.value,
                                    onToggle: () {
                                      controller.isObscure.value =
                                          !controller.isObscure.value;
                                    },
                                  )),

                              const SizedBox(height: 12),

                              // Checkbox
                              Obx(() => Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Theme(
                                        data: Theme.of(context).copyWith(
                                          checkboxTheme: CheckboxThemeData(
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(50),
                                            ),
                                          ),
                                        ),
                                        child: Checkbox(
                                          value: controller.isChecked.value,
                                          activeColor: const Color(0xFF1A6FC4),
                                          checkColor: Colors.white,
                                          side: const BorderSide(
                                              color: Color(0xFF1A6FC4),
                                              width: 1.5),
                                          onChanged: (v) =>
                                              controller.isChecked.value =
                                                  v ?? false,
                                        ),
                                      ),
                                      const SizedBox(width: 4),
                                      const Expanded(
                                        child: Padding(
                                          padding: EdgeInsets.only(top: 10),
                                          child: Text(
                                            "By continuing, you agree to our Terms of Service and Privacy Policy.",
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: Color(0xFF3A5A7A),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  )),

                              const SizedBox(height: 20),

                              // Continue Button
                              Obx(() => SizedBox(
                                    width: double.infinity,
                                    height: 54,
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        padding: EdgeInsets.zero,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(50),
                                        ),
                                        backgroundColor: Colors.transparent,
                                        shadowColor: Colors.transparent,
                                      ),
                                      onPressed: controller.isLoading.value
                                          ? null
                                          : controller.login,
                                      child: Ink(
                                        decoration: BoxDecoration(
                                          gradient: const LinearGradient(
                                            colors: [
                                              Color(0xFF1A6FC4),
                                              Color(0xFF0A9EF5),
                                            ],
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(50),
                                          boxShadow: [
                                            BoxShadow(
                                              color: const Color(0xFF0A9EF5)
                                                  .withOpacity(0.4),
                                              blurRadius: 20,
                                              offset: const Offset(0, 6),
                                            ),
                                          ],
                                        ),
                                        child: Center(
                                          child: controller.isLoading.value
                                              ? const SizedBox(
                                                  height: 22,
                                                  width: 22,
                                                  child:
                                                      CircularProgressIndicator(
                                                    strokeWidth: 2.4,
                                                    color: Colors.white,
                                                  ),
                                                )
                                              : const Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      "Continue",
                                                      style: TextStyle(
                                                        color: Colors.white,
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                        letterSpacing: 0.5,
                                                      ),
                                                    ),
                                                    SizedBox(width: 8),
                                                    Icon(
                                                        Icons
                                                            .arrow_forward_rounded,
                                                        color: Colors.white,
                                                        size: 18),
                                                  ],
                                                ),
                                        ),
                                      ),
                                    ),
                                  )),

                              const SizedBox(height: 16),

                              // Bottom icons
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(Icons.smartphone,
                                      size: 16, color: Color(0xFF2A4A6A)),
                                  const SizedBox(width: 12),
                                  Container(
                                      width: 1,
                                      height: 14,
                                      color: const Color(0xFF1A3A5A)),
                                  const SizedBox(width: 12),
                                  const Icon(Icons.laptop,
                                      size: 16, color: Color(0xFF2A4A6A)),
                                  const SizedBox(width: 12),
                                  Container(
                                      width: 1,
                                      height: 14,
                                      color: const Color(0xFF1A3A5A)),
                                  const SizedBox(width: 12),
                                  const Icon(Icons.headphones,
                                      size: 16, color: Color(0xFF2A4A6A)),
                                ],
                              ),

                              SizedBox(
                                height: MediaQuery.of(context).viewInsets.bottom > 0
                                    ? 10
                                    : 0,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _inputField(
    TextEditingController c,
    String label,
    IconData icon, {
    bool isPassword = false,
    bool isObscure = false,
    VoidCallback? onToggle,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF161B22),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF1E2D42), width: 1.5),
      ),
      child: TextField(
        controller: c,
        obscureText: isPassword ? isObscure : false,
        style: const TextStyle(color: Color(0xFFE8EAF0), fontSize: 14),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: const Color(0xFF1A6FC4), size: 20),
          suffixIcon: isPassword
              ? IconButton(
                  icon: Icon(
                    isObscure
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    color: const Color(0xFF3A5A7A),
                    size: 20,
                  ),
                  onPressed: onToggle,
                )
              : null,
          labelText: label,
          labelStyle: const TextStyle(
            color: Color(0xFF4A6A8A),
            fontSize: 13,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }
}