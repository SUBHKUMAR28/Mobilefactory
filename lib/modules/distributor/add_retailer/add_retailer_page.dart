

// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:get/get.dart';
// import 'package:mobilefactory/app/utils/common_bottom_button.dart';
// import 'package:mobilefactory/modules/distributor/add_retailer/add_retailer_controller.dart';

// // ── Global Theme ──────────────────────────────────────────────
// const _kBlue       = Color(0xFF1A6FC4);
// const _kBlueDark   = Color(0xFF0A9EF5);
// const _kBg         = Color(0xFF0D1117);
// const _kCard       = Color(0xFF111927);
// const _kCardBorder = Color(0xFF1A3A5A);
// const _kText       = Color(0xFFE8EAF0);
// const _kMuted      = Color(0xFF4A6A9A);
// const _kGreen      = Color(0xFF1B8A4C);
// const _kOrangeBlue = Color(0xFF2D5BE3);
// // ─────────────────────────────────────────────────────────────

// class AddRetailerPage extends StatelessWidget {
//   const AddRetailerPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final c = Get.put(AddRetailerController());

//     return Scaffold(
//       backgroundColor: _kBg,
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             children: [
//               // ── HEADER ─────────────────────────────────────
//               Row(
//                 children: [
//                   _circleBack(),
//                   const SizedBox(width: 12),
//                   const Text(
//                     "Add Retailer",
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.w600,
//                       color: _kText,
//                     ),
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 20),

//               // ── FORM CARD ───────────────────────────────────
//               Container(
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   color: _kCard,
//                   borderRadius: BorderRadius.circular(18),
//                   border: Border.all(color: _kCardBorder, width: 1),
//                 ),
//                 child: Column(
//                   children: [

//                     // ── IMAGE PICKER — side layout ────────────
//                     GestureDetector(
//                       onTap: () => c.showImagePickOptions(context),
//                       child: Obx(() {
//                         final hasImage = c.selectedImage.value != null;
//                         return Container(
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 14, vertical: 12),
//                           decoration: BoxDecoration(
//                             color: _kBg,
//                             borderRadius: BorderRadius.circular(14),
//                             border: Border.all(
//                                 color: _kCardBorder, width: 1),
//                           ),
//                           child: Row(
//                             children: [
//                               // Avatar
//                               Container(
//                                 width: 56,
//                                 height: 56,
//                                 decoration: BoxDecoration(
//                                   color: _kCard,
//                                   shape: BoxShape.circle,
//                                   border: Border.all(
//                                       color: _kCardBorder, width: 1.5),
//                                   image: hasImage
//                                       ? DecorationImage(
//                                           image: FileImage(
//                                               c.selectedImage.value!),
//                                           fit: BoxFit.cover,
//                                         )
//                                       : null,
//                                 ),
//                                 child: hasImage
//                                     ? null
//                                     : const Icon(
//                                         Icons.camera_alt_outlined,
//                                         color: _kMuted,
//                                         size: 22,
//                                       ),
//                               ),
//                               const SizedBox(width: 14),

//                               // Text
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment:
//                                       CrossAxisAlignment.start,
//                                   children: [
//                                     const Text(
//                                       "Retailer Photo",
//                                       style: TextStyle(
//                                         fontSize: 13,
//                                         fontWeight: FontWeight.w600,
//                                         color: _kText,
//                                       ),
//                                     ),
//                                     const SizedBox(height: 3),
//                                     Text(
//                                       hasImage
//                                           ? "Image selected"
//                                           : "Upload photo",
//                                       style: const TextStyle(
//                                         fontSize: 11,
//                                         color: _kBlueDark,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),

//                               // Arrow
//                               const Icon(Icons.chevron_right,
//                                   color: _kMuted, size: 20),
//                             ],
//                           ),
//                         );
//                       }),
//                     ),

//                     const SizedBox(height: 16),

//                     _field("Retailer Name", c.retailerName),
//                     _field("Company Name", c.ownerName),
//                     _field("Retailer Phone Number", c.phone,
//                         keyboard: TextInputType.phone),
//                     _field("Retailer Email ID", c.email,
//                         keyboard: TextInputType.emailAddress),
//                     _field("State", c.state),
//                     _field("City", c.city),
//                     _field("Full Address", c.address, maxLines: 3),
//                     _field("GST Number", c.gst),

//                     const SizedBox(height: 14),

//                     // ── PASSWORD CARD ─────────────────────────
//                     Container(
//                       padding: const EdgeInsets.all(14),
//                       decoration: BoxDecoration(
//                         color: _kBg,
//                         borderRadius: BorderRadius.circular(14),
//                         border: Border.all(
//                             color: _kCardBorder, width: 1),
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           const Text(
//                             "Create Password",
//                             style: TextStyle(
//                               fontWeight: FontWeight.w600,
//                               color: _kText,
//                             ),
//                           ),
//                           const SizedBox(height: 12),
//                           _field(
//                             "Password",
//                             c.password,
//                             isPassword: true,
//                             visibility: c.isPasswordVisible,
//                           ),
//                           _field(
//                             "Confirm Password",
//                             c.confirmPassword,
//                             isPassword: true,
//                             visibility: c.isConfirmPasswordVisible,
//                           ),
//                         ],
//                       ),
//                     ),

//                     const SizedBox(height: 100),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//       floatingActionButtonLocation:
//           FloatingActionButtonLocation.centerDocked,
//       floatingActionButton: CommonBottomButtonUpdate(
//         title: "Submit",
//         onTap: () => c.submit(),
//           buttonColor: _kOrangeBlue,      // ✅ button color
//            backgroundColor: _kCard,   
//       ),
//     );
//   }

//   // ── Back Button ───────────────────────────────────────────────
//   Widget _circleBack() {
//     return GestureDetector(
//       onTap: Get.back,
//       child: Container(
//         height: 40,
//         width: 40,
//         decoration: BoxDecoration(
//           color: _kCard,
//           shape: BoxShape.circle,
//           border: Border.all(color: _kCardBorder),
//         ),
//         child: const Icon(Icons.arrow_back, color: _kText),
//       ),
//     );
//   }

//   // ── Field ─────────────────────────────────────────────────────
//   Widget _field(
//     String hint,
//     TextEditingController controller, {
//     bool isPassword = false,
//     RxBool? visibility,
//     int maxLines = 1,
//     TextInputType keyboard = TextInputType.text,
//   }) {
//     if (!isPassword) {
//       return Padding(
//         padding: const EdgeInsets.only(bottom: 12),
//         child: TextField(
//           controller: controller,
//           maxLines: maxLines,
//           keyboardType: keyboard,
//           style: const TextStyle(color: _kText, fontSize: 14),
//           decoration: _inputDecoration(hint),
//         ),
//       );
//     }

//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12),
//       child: Obx(() {
//         return TextField(
//           controller: controller,
//           obscureText: !(visibility!.value),
//           style: const TextStyle(color: _kText, fontSize: 14),
//           decoration: _inputDecoration(hint).copyWith(
//             suffixIcon: IconButton(
//               icon: Icon(
//                 visibility.value
//                     ? Icons.visibility
//                     : Icons.visibility_off,
//                 color: _kMuted,
//               ),
//               onPressed: () {
//                 visibility.value = !visibility.value;
//               },
//             ),
//           ),
//         );
//       }),
//     );
//   }

//   // ── Input Decoration ──────────────────────────────────────────
//   InputDecoration _inputDecoration(String hint) {
//     return InputDecoration(
//       hintText: hint,
//       hintStyle: const TextStyle(color: _kMuted, fontSize: 14),
//       filled: true,
//       fillColor: _kBg,
//       contentPadding:
//           const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//       border: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(14),
//         borderSide: const BorderSide(color: _kCardBorder),
//       ),
//       enabledBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(14),
//         borderSide: const BorderSide(color: _kCardBorder),
//       ),
//       focusedBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(14),
//         borderSide: const BorderSide(color: _kBlue, width: 1.5),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:mobilefactory/app/utils/common_bottom_button.dart';
import 'package:mobilefactory/modules/distributor/add_retailer/add_retailer_controller.dart';

// ── Global Theme ──────────────────────────────────────────────
const _kBlue       = Color(0xFF1A6FC4);
const _kBlueDark   = Color(0xFF0A9EF5);
const _kBg         = Color(0xFF0D1117);
const _kCard       = Color(0xFF111927);
const _kCardBorder = Color(0xFF1A3A5A);
const _kText       = Color(0xFFE8EAF0);
const _kMuted      = Color(0xFF4A6A9A);
const _kGreen      = Color(0xFF1B8A4C);
const _kOrangeBlue = Color(0xFF2D5BE3);
// ─────────────────────────────────────────────────────────────

class AddRetailerPage extends StatelessWidget {
  const AddRetailerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(AddRetailerController());

    return Scaffold(
      backgroundColor: _kBg,
      // ✅ floatingActionButton bilkul nahi
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // ── HEADER ───────────────────────────────────
              Row(
                children: [
                  _circleBack(),
                  const SizedBox(width: 12),
                  const Text(
                    "Add Retailer",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: _kText,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // ── FORM CARD ─────────────────────────────────
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _kCard,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: _kCardBorder, width: 1),
                ),
                child: Column(
                  children: [

                    // ── IMAGE PICKER ──────────────────────────
                    GestureDetector(
                      onTap: () => c.showImagePickOptions(context),
                      child: Obx(() {
                        final hasImage = c.selectedImage.value != null;
                        return Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 12),
                          decoration: BoxDecoration(
                            color: _kBg,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                                color: _kCardBorder, width: 1),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 56,
                                height: 56,
                                decoration: BoxDecoration(
                                  color: _kCard,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: _kCardBorder, width: 1.5),
                                  image: hasImage
                                      ? DecorationImage(
                                          image: FileImage(
                                              c.selectedImage.value!),
                                          fit: BoxFit.cover,
                                        )
                                      : null,
                                ),
                                child: hasImage
                                    ? null
                                    : const Icon(
                                        Icons.camera_alt_outlined,
                                        color: _kMuted,
                                        size: 22,
                                      ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Retailer Photo",
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: _kText,
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      hasImage
                                          ? "Image selected"
                                          : "Upload photo",
                                      style: const TextStyle(
                                        fontSize: 11,
                                        color: _kBlueDark,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(Icons.chevron_right,
                                  color: _kMuted, size: 20),
                            ],
                          ),
                        );
                      }),
                    ),

                    const SizedBox(height: 16),

                    _field("Retailer Name", c.retailerName),
                    _field("Company Name", c.ownerName),
                    _field("Retailer Phone Number", c.phone,
                        keyboard: TextInputType.phone),
                    _field("Retailer Email ID", c.email,
                        keyboard: TextInputType.emailAddress),
                    _field("State", c.state),
                    _field("City", c.city),
                    _field("Full Address", c.address, maxLines: 3),
                    _field("GST Number", c.gst),

                    const SizedBox(height: 14),

                    // ── PASSWORD CARD ─────────────────────────
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: _kBg,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            color: _kCardBorder, width: 1),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Create Password",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: _kText,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _field(
                            "Password",
                            c.password,
                            isPassword: true,
                            visibility: c.isPasswordVisible,
                          ),
                          _field(
                            "Confirm Password",
                            c.confirmPassword,
                            isPassword: true,
                            visibility: c.isConfirmPasswordVisible,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // ✅ Submit button — scroll ke saath, fixed nahi
              CommonBottomButtonUpdate(
                title: "Submit",
                onTap: () => c.submit(),
                buttonColor: _kOrangeBlue,
                backgroundColor: _kCard,
              ),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  // ── Back Button ───────────────────────────────────────────────
  Widget _circleBack() {
    return GestureDetector(
      onTap: Get.back,
      child: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          color: _kCard,
          shape: BoxShape.circle,
          border: Border.all(color: _kCardBorder),
        ),
        child: const Icon(Icons.arrow_back, color: _kText),
      ),
    );
  }

  // ── Field ─────────────────────────────────────────────────────
  Widget _field(
    String hint,
    TextEditingController controller, {
    bool isPassword = false,
    RxBool? visibility,
    int maxLines = 1,
    TextInputType keyboard = TextInputType.text,
  }) {
    if (!isPassword) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: TextField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboard,
          style: const TextStyle(color: Color.fromARGB(255, 248, 248, 250), fontSize: 14),
          decoration: _inputDecoration(hint),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Obx(() {
        return TextField(
          controller: controller,
          obscureText: !(visibility!.value),
          style: const TextStyle(color: _kText, fontSize: 14),
          decoration: _inputDecoration(hint).copyWith(
            suffixIcon: IconButton(
              icon: Icon(
                visibility.value
                    ? Icons.visibility
                    : Icons.visibility_off,
                color: _kMuted,
              ),
              onPressed: () {
                visibility.value = !visibility.value;
              },
            ),
          ),
        );
      }),
    );
  }

  // ── Input Decoration ──────────────────────────────────────────
  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: _kMuted, fontSize: 14),
      filled: true,
      fillColor: _kBg,
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _kCardBorder),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _kCardBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _kBlue, width: 1.5),
      ),
    );
  }
}