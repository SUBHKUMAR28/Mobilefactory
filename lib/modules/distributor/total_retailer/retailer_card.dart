// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
// import 'package:mobilefactory/app/constants/app_colors.dart';
// import 'package:mobilefactory/modules/distributor/total_retailer/retailer_controller.dart';
// import 'package:mobilefactory/modules/distributor/total_retailer/retailer_model.dart';
// import 'package:mobilefactory/modules/distributor/total_retailer/view_retailer_page.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// // import 'package:flutter/material.dart';
// // import 'package:flutter_svg/flutter_svg.dart';
// // import 'package:get/get.dart';
// // import 'package:mobilefactory/app/constants/app_colors.dart';
// // import 'package:mobilefactory/modules/distributor/total_retailer/retailer_model.dart';
// // import 'package:mobilefactory/modules/distributor/total_retailer/view_retailer_page.dart';
// //     );
// //   }
// // }


// class RetailerCard extends StatelessWidget {
//   final RetailerModel retailer;
//   final RetailerController controller;

//   const RetailerCard({
//     super.key,
//     required this.retailer,
//     required this.controller,
//   });

//   String formatDate(String? date) {
//     if (date == null || date.isEmpty) return "-";

//     final parsed = DateTime.tryParse(date);
//     if (parsed == null) return "-";

//     const months = [
//       "January","February","March","April","May","June",
//       "July","August","September","October","November","December"
//     ];

//     return "${parsed.day} ${months[parsed.month - 1]} ${parsed.year}";
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 14),
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(18),
//         boxShadow: const [
//           BoxShadow(color: Color(0x14000000), blurRadius: 8, offset: Offset(0, 4))
//         ],
//       ),
//       child: Column(
//         children: [
//           /// TOP
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text("ID: ${retailer.customId}", style: const TextStyle(fontWeight: FontWeight.w600)),
//               Obx(() {
//                 final active = retailer.isActive.value;
//                 return Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
//                   decoration: BoxDecoration(
//                     color: active ? const Color(0xFFE8F5EC) : const Color(0xFFFFEBEE),
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: Text(
//                     active ? "Active" : "Inactive",
//                     style: TextStyle(
//                       color: active ? const Color(0xFF2E7D32) : const Color(0xFFC62828),
//                       fontSize: 12,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 );
//               }),
//             ],
//           ),

//           const Divider(height: 24),

//           /// DETAILS
//           Row(
//             children: [
//               _imageBox(),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     _row("Retailer Name:", retailer.name),
//                     _row("Mobile:", retailer.mobile),
//                     _row("Email:", retailer.email),
//                     _row("State:", retailer.state),
//                     _row("Created:", formatDate(retailer.createdAt)),

//                   ],
//                 ),
//               )
//             ],
//           ),

//           const Divider(height: 24),

//           /// BOTTOM
//           Row(
//             children: [
//               Expanded(
//                 child: Text(
//                   "Balance:\n₹${retailer.keyBalance.totalAvailable.toStringAsFixed(2)}",
//                   style: const TextStyle(fontWeight: FontWeight.w600),
//                 ),
//               ),

//               /// ✅ SWITCH + API
//               Obx(() {
//                 final toggling = retailer.isToggling.value;
//                 return IgnorePointer(
//                   ignoring: toggling,
//                   child: Opacity(
//                     opacity: toggling ? 0.6 : 1,
//                     child: Switch(
//                       value: retailer.isActive.value,
//                       onChanged: (v) => controller.toggleRetailerStatus(retailer, v),
//                       activeColor: AppColors.primary,
//                     ),
//                   ),
//                 );
//               }),

//               ElevatedButton(
//                 onPressed: () =>
//                     // Get.to(() => ViewRetailerPage(
//                     //     retailerId: retailer.customId,
//                     //     retailer: retailer, // ✅ PASS FULL DATA
//                     // )),
//                 Get.to(() => ViewRetailerPage(
//                   retailerId: retailer.customId,
//                   retailer: retailer,
//                   controllerTag: controller.tag, // 🔥 ADD THIS
//                 )),

//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: const Color(0xFF3D5CFF),
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
//                 ),
//                 child: const Text("View", style: TextStyle(color: Colors.white)),
//               ),
//             ],
//           )
//         ],
//       ),
//     );
//   }

//   Widget _imageBox() {
//     final img = retailer.image;

//     if (img == null || img.isEmpty || !img.startsWith("http")) {
//       return Container(
//         height: 48,
//         width: 48,
//         decoration: BoxDecoration(
//           color: const Color(0xFFEAF0FF),
//           borderRadius: BorderRadius.circular(14),
//         ),
//         child: Center(
//           child: SvgPicture.asset("assets/icons/Shop.svg", width: 26),
//         ),
//       );
//     }

//     return GestureDetector(
//       onTap: () => _openFullImage(img),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(14),
//         child: Container(
//           height: 48,
//           width: 48,
//           color: const Color(0xFFEAF0FF),
//           child: Image.network(
//             img,
//             fit: BoxFit.cover,
//           ),
//         ),
//       ),
//     );
//   }

//   void _openFullImage(String imageUrl) {
//     Get.dialog(
//       Scaffold(
//         backgroundColor: Colors.black,
//         body: Stack(
//           children: [
//             Center(
//               child: InteractiveViewer(
//                 child: Image.network(imageUrl),
//               ),
//             ),

//             /// ❌ CLOSE BUTTON
//             Positioned(
//               top: 40,
//               right: 20,
//               child: GestureDetector(
//                 onTap: () => Get.back(),
//                 child: const Icon(Icons.close, color: Colors.white, size: 28),
//               ),
//             ),
//           ],
//         ),
//       ),
//       barrierColor: Colors.black,
//     );
//   }
//   Widget _row(String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 2),
//       child: RichText(
//         text: TextSpan(
//           style: const TextStyle(fontSize: 13, color: Colors.black),
//           children: [
//             TextSpan(text: "$label ", style: const TextStyle(color: Colors.black54)),
//             TextSpan(text: value, style: const TextStyle(fontWeight: FontWeight.w600)),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:mobilefactory/modules/distributor/total_retailer/retailer_controller.dart';
import 'package:mobilefactory/modules/distributor/total_retailer/retailer_model.dart';
import 'package:mobilefactory/modules/distributor/total_retailer/view_retailer_page.dart';
import 'package:flutter_svg/flutter_svg.dart';

// ─── COLORS ───────────────────────────────────────────────────
const _kBlue       = Color(0xFF1A6FC4);
const _kBlueDark   = Color(0xFF0A9EF5);
const _kBg         = Color(0xFF0D1117);
const _kCard       = Color(0xFF111927);
const _kCardBorder = Color(0xFF1A3A5A);
const _kText       = Color(0xFFE8EAF0);
const _kMuted      = Color(0xFF4A6A9A);
const _kGreen      = Color(0xFF1B8A4C);
const _kOrangeBlue = Color(0xFF2D5BE3);

class RetailerCard extends StatelessWidget {
  final RetailerModel retailer;
  final RetailerController controller;

  const RetailerCard({
    super.key,
    required this.retailer,
    required this.controller,
  });

  String formatDate(String? date) {
    if (date == null || date.isEmpty) return "-";
    final parsed = DateTime.tryParse(date);
    if (parsed == null) return "-";
    const months = [
      "January","February","March","April","May","June",
      "July","August","September","October","November","December"
    ];
    return "${parsed.day} ${months[parsed.month - 1]} ${parsed.year}";
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _kCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _kCardBorder, width: 1),
        boxShadow: [
          BoxShadow(
            color: _kBlue.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        children: [
          // ── TOP ──
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "ID: ${retailer.customId}",
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: _kText,
                ),
              ),
              Obx(() {
                final active = retailer.isActive.value;
                return Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: active
                        ? _kGreen.withOpacity(0.15)
                        : Colors.redAccent.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: active ? _kGreen : Colors.redAccent,
                      width: 1,
                    ),
                  ),
                  child: Text(
                    active ? "Active" : "Inactive",
                    style: TextStyle(
                      color: active ? _kGreen : Colors.redAccent,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                );
              }),
            ],
          ),

          const Divider(height: 24, color: Color.fromARGB(255, 76, 127, 179)),

          // ── DETAILS ──
          Row(
            children: [
              // _imageBox(),
              // const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _row(Icons.person_outline,       "Retailer Name:", retailer.name),
                    _row(Icons.phone_outlined,        "Mobile:",        retailer.mobile),
                    _row(Icons.email_outlined,        "Email:",         retailer.email),
                    _row(Icons.location_on_outlined,  "State:",         retailer.state),
                    _row(Icons.calendar_today_outlined,"Created:",      formatDate(retailer.createdAt)),
                  ],
                ),
              ),
            ],
          ),

          const Divider(height: 24, color: Color.fromARGB(255, 80, 128, 177)),

          // ── BOTTOM ──
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    const Icon(Icons.account_balance_wallet_outlined,
                        color: _kBlueDark, size: 16),
                    const SizedBox(width: 6),
                    Text(
                      "Balance: ₹${retailer.keyBalance.totalAvailable.toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: _kText,
                      ),
                    ),
                  ],
                ),
              ),

              // ── Switch ──
              Obx(() {
                final toggling = retailer.isToggling.value;
                return IgnorePointer(
                  ignoring: toggling,
                  child: Opacity(
                    opacity: toggling ? 0.6 : 1,
                    child: Switch(
                      value: retailer.isActive.value,
                      onChanged: (v) =>
                          controller.toggleRetailerStatus(retailer, v),
                      activeTrackColor: _kGreen,
                      activeColor: Colors.white,
                      inactiveThumbColor: _kMuted,
                      inactiveTrackColor: _kCardBorder,
                    ),
                  ),
                );
              }),

              // ── View Button ──
              ElevatedButton(
                onPressed: () => Get.to(() => ViewRetailerPage(
                      retailerId: retailer.customId,
                      retailer: retailer,
                      controllerTag: controller.tag,
                    )),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _kBlue,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24)),
                ),
                child: const Text("View",
                    style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _imageBox() {
    final img = retailer.image;

    if (img == null || img.isEmpty || !img.startsWith("http")) {
      return Container(
        height: 48,
        width: 48,
        decoration: BoxDecoration(
          color: _kBg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _kCardBorder),
        ),
        child: Center(
          child: SvgPicture.asset(
            "assets/icons/Shop.svg",
            width: 26,
            colorFilter: const ColorFilter.mode(_kBlueDark, BlendMode.srcIn),
          ),
        ),
      );
    }

    return GestureDetector(
      onTap: () => _openFullImage(img),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Container(
          height: 48,
          width: 48,
          color: _kBg,
          child: Image.network(img, fit: BoxFit.cover),
        ),
      ),
    );
  }

  void _openFullImage(String imageUrl) {
    Get.dialog(
      Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          children: [
            Center(
              child: InteractiveViewer(
                child: Image.network(imageUrl),
              ),
            ),
            Positioned(
              top: 40,
              right: 20,
              child: GestureDetector(
                onTap: () => Get.back(),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.close,
                      color: Colors.white, size: 24),
                ),
              ),
            ),
          ],
        ),
      ),
      barrierColor: Colors.black,
    );
  }

  // ── Row with icon ──
  Widget _row(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 14, color: const Color.fromARGB(255, 213, 219, 222)),
          const SizedBox(width: 6),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(fontSize: 13, color: _kText),
                children: [
                  TextSpan(
                    text: "$label ",
                    style: const TextStyle(color: Color.fromARGB(255, 104, 140, 195)),
                  ),
                  TextSpan(
                    text: value,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}