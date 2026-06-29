
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:mobilefactory/app/routes/app_routes.dart';
// import 'package:mobilefactory/app/services/distributor_key_transfer_service.dart';
// import 'package:mobilefactory/model/key_transfer_models.dart';
// import 'package:mobilefactory/modules/distributor/total_retailer/retailer_controller.dart';
// import 'package:mobilefactory/modules/distributor/total_retailer/retailer_details_controller.dart';
// import 'change_password_controller.dart';

// class ChangePasswordDialog {
//   static void show() {
//     final ctrl = Get.put(ChangePasswordController());

//     Get.dialog(
//       Center(
//         child: Material(
//           color: Colors.transparent,
//           child: Container(
//             width: Get.width * 0.9,
//             padding: const EdgeInsets.only(bottom: 22),
//             decoration: BoxDecoration(
//               color: const Color(0xFFFFF3E0),
//               borderRadius: BorderRadius.circular(32),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.12),
//                   blurRadius: 20,
//                   offset: const Offset(0, 8),
//                 ),
//               ],
//             ),
//             child: SingleChildScrollView(
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   // ===== HEADER =====
//                   Container(
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 20, vertical: 18),
//                     decoration: const BoxDecoration(
//                       color: Color(0xFFFF6F00),
//                       borderRadius: BorderRadius.only(
//                         topLeft: Radius.circular(32),
//                         topRight: Radius.circular(32),
//                       ),
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         const SizedBox(width: 24),
//                         const Text(
//                           "Change Password",
//                           style: TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.w600,
//                             color: Colors.white,
//                           ),
//                         ),
//                         GestureDetector(
//                           onTap: () => Get.back(),
//                           child: const Icon(Icons.close,
//                               size: 26, color: Colors.white),
//                         ),
//                       ],
//                     ),
//                   ),

//                   const SizedBox(height: 20),

//                   _inputField(
//                     controller: ctrl.currentPassword,
//                     hint: "Current Password",
//                     visibility: ctrl.isCurrentVisible,
//                   ),
//                   const SizedBox(height: 12),
//                   _inputField(
//                     controller: ctrl.newPassword,
//                     hint: "New Password",
//                     visibility: ctrl.isNewVisible,
//                   ),
//                   const SizedBox(height: 12),
//                   _inputField(
//                     controller: ctrl.confirmPassword,
//                     hint: "Confirm Password",
//                     visibility: ctrl.isConfirmVisible,
//                   ),
//                   const SizedBox(height: 6),

//                   // ✅ FIXED — sirf observable use
//                   Obx(() {
//                     final showError = ctrl.confirmNotEmpty.value &&
//                         !ctrl.passwordsMatch.value;
//                     return showError
//                         ? const Padding(
//                             padding: EdgeInsets.only(
//                                 left: 24, right: 24, bottom: 4),
//                             child: Align(
//                               alignment: Alignment.centerLeft,
//                               child: Text(
//                                 "⚠️ Passwords do not match",
//                                 style: TextStyle(
//                                   color: Colors.redAccent,
//                                   fontSize: 12,
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               ),
//                             ),
//                           )
//                         : const SizedBox.shrink();
//                   }),

//                   const SizedBox(height: 18),

//                   Obx(() {
//                     final isEnabled = !ctrl.isSaving.value &&
//                         ctrl.passwordsMatch.value;
//                     return GestureDetector(
//                       onTap: isEnabled ? ctrl.savePassword : null,
//                       child: AnimatedContainer(
//                         duration: const Duration(milliseconds: 300),
//                         width: Get.width * 0.75,
//                         padding: const EdgeInsets.symmetric(vertical: 16),
//                         decoration: BoxDecoration(
//                           color: isEnabled
//                               ? const Color(0xFFFF6F00)
//                               : Colors.grey.shade400,
//                           borderRadius: BorderRadius.circular(40),
//                           boxShadow: isEnabled
//                               ? [
//                                   BoxShadow(
//                                     color: const Color(0xFFFF6F00)
//                                         .withOpacity(0.4),
//                                     blurRadius: 10,
//                                     offset: const Offset(0, 4),
//                                   )
//                                 ]
//                               : [],
//                         ),
//                         child: Center(
//                           child: ctrl.isSaving.value
//                               ? const SizedBox(
//                                   height: 22,
//                                   width: 22,
//                                   child: CircularProgressIndicator(
//                                     color: Colors.white,
//                                     strokeWidth: 2,
//                                   ),
//                                 )
//                               : const Text(
//                                   "Save",
//                                   style: TextStyle(
//                                     fontSize: 16,
//                                     color: Colors.white,
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                 ),
//                         ),
//                       ),
//                     );
//                   }),

//                   const SizedBox(height: 4),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//       barrierDismissible: true,
//     );
//   }

//   static Widget _inputField({
//     required TextEditingController controller,
//     required String hint,
//     required RxBool visibility,
//   }) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 22),
//       padding: const EdgeInsets.symmetric(horizontal: 18),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(40),
//         border: Border.all(color: const Color(0xFFFFCC80), width: 1.3),
//       ),
//       child: Obx(() {
//         return TextField(
//           controller: controller,
//           obscureText: !visibility.value,
//           decoration: InputDecoration(
//             hintText: hint,
//             border: InputBorder.none,
//             suffixIcon: IconButton(
//               icon: Icon(
//                 visibility.value
//                     ? Icons.visibility
//                     : Icons.visibility_off,
//                 color: const Color(0xFFFF6F00),
//               ),
//               onPressed: () => visibility.value = !visibility.value,
//             ),
//           ),
//         );
//       }),
//     );
//   }
// }

// // ================================================================

// class ChangePasswordDialogForRetailer {
//   static void show(String retailerId) {
//     final ctrl = Get.put(ChangePasswordRetailerController(retailerId));

//     Get.dialog(
//       Center(
//         child: Material(
//           color: Colors.transparent,
//           child: Container(
//             width: Get.width * 0.9,
//             padding: const EdgeInsets.only(bottom: 22),
//             decoration: BoxDecoration(
//               color: const Color(0xFFFFF3E0),
//               borderRadius: BorderRadius.circular(32),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.12),
//                   blurRadius: 20,
//                   offset: const Offset(0, 8),
//                 ),
//               ],
//             ),
//             child: SingleChildScrollView(
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   // ===== HEADER =====
//                   Container(
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 20, vertical: 18),
//                     decoration: const BoxDecoration(
//                       color: Color(0xFFFF6F00),
//                       borderRadius: BorderRadius.only(
//                         topLeft: Radius.circular(32),
//                         topRight: Radius.circular(32),
//                       ),
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         const SizedBox(width: 24),
//                         const Text(
//                           "Change Password",
//                           style: TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.w600,
//                             color: Colors.white,
//                           ),
//                         ),
//                         GestureDetector(
//                           onTap: () => Get.back(),
//                           child: const Icon(Icons.close,
//                               size: 26, color: Colors.white),
//                         ),
//                       ],
//                     ),
//                   ),

//                   const SizedBox(height: 20),

//                   _inputField(
//                     controller: ctrl.newPassword,
//                     hint: "New Password",
//                     visibility: ctrl.isNewVisible,
//                   ),
//                   const SizedBox(height: 12),
//                   _inputField(
//                     controller: ctrl.confirmPassword,
//                     hint: "Confirm Password",
//                     visibility: ctrl.isConfirmVisible,
//                   ),
//                   const SizedBox(height: 6),

//                   // ✅ FIXED — sirf observable use
//                   Obx(() {
//                     final showError = ctrl.confirmNotEmpty.value &&
//                         !ctrl.passwordsMatch.value;
//                     return showError
//                         ? const Padding(
//                             padding: EdgeInsets.only(
//                                 left: 24, right: 24, bottom: 4),
//                             child: Align(
//                               alignment: Alignment.centerLeft,
//                               child: Text(
//                                 "⚠️ Passwords do not match",
//                                 style: TextStyle(
//                                   color: Colors.redAccent,
//                                   fontSize: 12,
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               ),
//                             ),
//                           )
//                         : const SizedBox.shrink();
//                   }),

//                   const SizedBox(height: 18),

//                   Obx(() {
//                     final isEnabled = !ctrl.isSaving.value &&
//                         ctrl.passwordsMatch.value;
//                     return GestureDetector(
//                       onTap: isEnabled ? ctrl.savePassword : null,
//                       child: AnimatedContainer(
//                         duration: const Duration(milliseconds: 300),
//                         width: Get.width * 0.75,
//                         padding: const EdgeInsets.symmetric(vertical: 16),
//                         decoration: BoxDecoration(
//                           color: isEnabled
//                               ? const Color(0xFFFF6F00)
//                               : Colors.grey.shade400,
//                           borderRadius: BorderRadius.circular(40),
//                           boxShadow: isEnabled
//                               ? [
//                                   BoxShadow(
//                                     color: const Color(0xFFFF6F00)
//                                         .withOpacity(0.4),
//                                     blurRadius: 10,
//                                     offset: const Offset(0, 4),
//                                   )
//                                 ]
//                               : [],
//                         ),
//                         child: Center(
//                           child: ctrl.isSaving.value
//                               ? const SizedBox(
//                                   height: 22,
//                                   width: 22,
//                                   child: CircularProgressIndicator(
//                                     color: Colors.white,
//                                     strokeWidth: 2,
//                                   ),
//                                 )
//                               : const Text(
//                                   "Save",
//                                   style: TextStyle(
//                                     fontSize: 16,
//                                     color: Colors.white,
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                 ),
//                         ),
//                       ),
//                     );
//                   }),

//                   const SizedBox(height: 4),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//       barrierDismissible: true,
//     );
//   }

//   static Widget _inputField({
//     required TextEditingController controller,
//     required String hint,
//     required RxBool visibility,
//   }) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 22),
//       padding: const EdgeInsets.symmetric(horizontal: 18),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(40),
//         border: Border.all(color: const Color(0xFFFFCC80), width: 1.3),
//       ),
//       child: Obx(() {
//         return TextField(
//           controller: controller,
//           obscureText: !visibility.value,
//           decoration: InputDecoration(
//             hintText: hint,
//             border: InputBorder.none,
//             suffixIcon: IconButton(
//               icon: Icon(
//                 visibility.value
//                     ? Icons.visibility
//                     : Icons.visibility_off,
//                 color: const Color(0xFFFF6F00),
//               ),
//               onPressed: () => visibility.value = !visibility.value,
//             ),
//           ),
//         );
//       }),
//     );
//   }
// }

// // ================================================================

// class CreditDebitDialog {
//   static void show(
//     String text,
//     RetailerController controller,
//     RetailerDetailsController detailsC,
//   ) {
//     final isCredit = text.toLowerCase().contains("credit");
//     final TextEditingController amountCtrl =
//         isCredit ? controller.creditCtrl : controller.debitCtrl;
//     final _service = DistributorKeyTransferService();

//     Get.dialog(
//       Center(
//         child: Material(
//           color: Colors.transparent,
//           child: Container(
//             width: Get.width * 0.9,
//             padding: const EdgeInsets.only(bottom: 22),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(32),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.12),
//                   blurRadius: 20,
//                   offset: const Offset(0, 8),
//                 ),
//               ],
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.symmetric(
//                       horizontal: 20, vertical: 18),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       const SizedBox(width: 24),
//                       Text(
//                         text,
//                         style: const TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.w600,
//                           color: Colors.black,
//                         ),
//                       ),
//                       GestureDetector(
//                         onTap: () {
//                           if (!controller.isSaving.value) Get.back();
//                         },
//                         child: const Icon(Icons.close, size: 26),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Container(height: 1, color: Colors.grey.shade300),
//                 const SizedBox(height: 20),
//                 _inputField(
//                     controller: amountCtrl, hint: "Enter $text Amount"),
//                 const SizedBox(height: 26),
//                 Obx(() {
//                   final loading = controller.isSaving.value;
//                   return GestureDetector(
//                     onTap: loading
//                         ? null
//                         : () async {
//                             final qty =
//                                 int.tryParse(amountCtrl.text.trim()) ?? 0;
//                             if (qty <= 0) {
//                               Get.snackbar("Invalid", "Enter valid amount",
//                                   snackPosition: SnackPosition.BOTTOM);
//                               return;
//                             }
//                             final retailerId =
//                                 detailsC.details.value?.retailerId ?? "";
//                             final receiverId =
//                                 controller.distributorId ?? "";
//                             if (retailerId.isEmpty) {
//                               Get.snackbar("Error", "Retailer not found",
//                                   snackPosition: SnackPosition.BOTTOM);
//                               return;
//                             }
//                             controller.isSaving.value = true;
//                             try {
//                               KeyTransferResponse? resp;
//                               if (isCredit) {
//                                 resp = await _service.creditKeys(
//                                   units: qty,
//                                   retailerId: retailerId,
//                                 );
//                               } else {
//                                 resp = await _service.debitKeys(
//                                   retailerId: retailerId,
//                                   receiverId: receiverId,
//                                   units: qty,
//                                 );
//                               }
//                               if (resp == null || resp.success != true) {
//                                 Get.snackbar(
//                                   "Error",
//                                   resp?.message ?? "Operation failed",
//                                   snackPosition: SnackPosition.BOTTOM,
//                                 );
//                                 return;
//                               }
//                               controller.creditCtrl.clear();
//                               controller.debitCtrl.clear();
//                               Get.back();
//                               Get.snackbar("Success", resp.message,
//                                   snackPosition: SnackPosition.BOTTOM);
//                               await controller.fetchRetailers();
//                               Future.delayed(const Duration(seconds: 1),
//                                   () {
//                                 Get.offAllNamed(
//                                     AppRoutes.DASH_DISTRIBUTOR);
//                               });
//                             } finally {
//                               controller.isSaving.value = false;
//                             }
//                           },
//                     child: Container(
//                       width: Get.width * 0.75,
//                       padding: const EdgeInsets.symmetric(vertical: 16),
//                       decoration: BoxDecoration(
//                         color: const Color(0xFF3B5AF6),
//                         borderRadius: BorderRadius.circular(40),
//                       ),
//                       child: Center(
//                         child: loading
//                             ? const SizedBox(
//                                 height: 22,
//                                 width: 22,
//                                 child: CircularProgressIndicator(
//                                   color: Colors.white,
//                                   strokeWidth: 2,
//                                 ),
//                               )
//                             : const Text(
//                                 "Save",
//                                 style: TextStyle(
//                                   fontSize: 16,
//                                   color: Colors.white,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                       ),
//                     ),
//                   );
//                 }),
//               ],
//             ),
//           ),
//         ),
//       ),
//       barrierDismissible: true,
//     );
//   }

//   static Widget _inputField({
//     required TextEditingController controller,
//     required String hint,
//   }) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 22),
//       padding: const EdgeInsets.symmetric(horizontal: 18),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(40),
//         border: Border.all(color: const Color(0xFFE2E2E2), width: 1.3),
//       ),
//       child: TextField(
//         controller: controller,
//         keyboardType: TextInputType.number,
//         obscureText: false,
//         decoration: InputDecoration(
//           hintText: hint,
//           border: InputBorder.none,
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'change_password_controller.dart';

// ─── COLORS ───────────────────────────────────────────────────
const _kBlue       = Color(0xFF1A6FC4);
const _kBlueDark   = Color(0xFF0A9EF5);
const _kBg         = Color(0xFF0D1117);
const _kCard       = Color(0xFF111927);
const _kCardBorder = Color(0xFF1A3A5A);
const _kText       = Color(0xFFE8EAF0);
const _kMuted      = Color(0xFF4A6A9A);

class ChangePasswordDialog {
  static void show() {
    final ctrl = Get.put(ChangePasswordController());

    Get.dialog(
      Center(
        child: Material(
          color: Colors.transparent,
          child: Container(
            width: Get.width * .9,
            decoration: BoxDecoration(
              color: _kCard,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: _kCardBorder, width: 1),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.4),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                // HEADER
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF0F1E3D), _kBlue],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(28),
                      topRight: Radius.circular(28),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SizedBox(),
                      const Text(
                        "Change Password",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      InkWell(
                        onTap: () => Get.back(),
                        child: const Icon(Icons.close, color: Colors.white),
                      )
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                _passwordField(ctrl.newPassword, "New Password", ctrl.isNewVisible),
                const SizedBox(height: 14),
                _passwordField(ctrl.confirmPassword, "Confirm Password", ctrl.isConfirmVisible),
                const SizedBox(height: 20),

                Obx(() => InkWell(
                      onTap: ctrl.isSaving.value ? null : ctrl.savePassword,
                      child: Container(
                        width: Get.width * .7,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        decoration: BoxDecoration(
                          color: ctrl.isSaving.value ? _kMuted : _kBlue,
                          borderRadius: BorderRadius.circular(40),
                          boxShadow: [
                            BoxShadow(
                              color: _kBlue.withOpacity(0.35),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Center(
                          child: ctrl.isSaving.value
                              ? const CircularProgressIndicator(color: Colors.white)
                              : const Text(
                                  "Save",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                        ),
                      ),
                    )),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget _passwordField(
    TextEditingController controller,
    String hint,
    RxBool visibility,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: _kBg,
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: _kCardBorder, width: 1.3),
      ),
      child: Obx(
        () => TextField(
          controller: controller,
          obscureText: !visibility.value,
          style: const TextStyle(color: _kText),
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: hint,
            hintStyle: const TextStyle(color: _kMuted),
            suffixIcon: IconButton(
              onPressed: () => visibility.value = !visibility.value,
              icon: Icon(
                visibility.value ? Icons.visibility : Icons.visibility_off,
                color: _kBlueDark,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Retailer password dialog ──────────────────────────────────
class ChangePasswordDialogForRetailer {
  static void show(String retailerId) {
    final ctrl = Get.put(ChangePasswordRetailerController(retailerId));
    ChangePasswordDialog.show();
  }
}

// ── Credit / Debit dialog ─────────────────────────────────────
class CreditDebitDialog {
  static void show(
    String text,
    dynamic controller,
    dynamic detailsC,
  ) {
    final amountController = TextEditingController();

    Get.dialog(
      Center(
        child: Material(
          color: Colors.transparent,
          child: Container(
            width: Get.width * 0.9,
            decoration: BoxDecoration(
              color: _kCard,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: _kCardBorder, width: 1),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.4),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // HEADER
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF0F1E3D), _kBlue],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(28),
                      topRight: Radius.circular(28),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SizedBox(),
                      Text(
                        text,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      InkWell(
                        onTap: () => Get.back(),
                        child: const Icon(Icons.close, color: Colors.white),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Amount field
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: _kBg,
                    borderRadius: BorderRadius.circular(40),
                    border: Border.all(color: _kCardBorder, width: 1.3),
                  ),
                  child: TextField(
                    controller: amountController,
                    keyboardType: TextInputType.number,
                    style: const TextStyle(color: _kText),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: "Enter amount",
                      hintStyle: TextStyle(color: _kMuted),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Close button
                InkWell(
                  onTap: () => Get.back(),
                  child: Container(
                    width: Get.width * .7,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: _kBlue,
                      borderRadius: BorderRadius.circular(40),
                      boxShadow: [
                        BoxShadow(
                          color: _kBlue.withOpacity(0.35),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Text(
                        "Close",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}