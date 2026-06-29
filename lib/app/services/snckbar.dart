import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppSnack {
  static void error(String msg) {
    _show(
      "Error",
      msg,
      Colors.red.withOpacity(0.9),
    );
  }

  static void success(String msg) {
    _show(
      "Success",
      msg,
      Colors.green.withOpacity(0.9),
    );
  }

  static void _show(String title, String msg, Color backgroundColor) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!Get.isSnackbarOpen) {
        Get.snackbar(
          title,
          msg,
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(12),
          backgroundColor: backgroundColor,
          colorText: Colors.white,
          borderRadius: 12,
        );
      }
    });
  }
}
