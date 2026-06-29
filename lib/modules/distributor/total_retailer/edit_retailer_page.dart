// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:get/get.dart';
// import 'package:mobilefactory/app/utils/common_bottom_button.dart';

// import '../add_retailer/add_retailer_controller.dart';
// import 'package:mobilefactory/model/retailer_details_response.dart';
// import 'edit_retailer_controller.dart';

// class EditRetailerPage extends StatefulWidget {
//   final String retailerId;
//   final RetailerDetailsData data;

//   const EditRetailerPage({
//     super.key,
//     required this.retailerId,
//     required this.data,
//   });

//   @override
//   State<EditRetailerPage> createState() => _EditRetailerPageState();
// }

// class _EditRetailerPageState extends State<EditRetailerPage> {
//   @override
//   Widget build(BuildContext context) {
//     final c = Get.put(
//       EditRetailerController(
//         retailerId: widget.retailerId,
//         data: widget.data,
//       ),
//     );

//     return Scaffold(
//       backgroundColor: const Color(0xFFF6F8FF),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             children: [

//               /// HEADER
//               Row(
//                 children: [
//                   _circleBack(),
//                   const SizedBox(width: 12),
//                   const Text(
//                     "Edit Retailer",
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 20),

//               /// FORM
//               Container(
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(18),
//                 ),
//                 child: Column(
//                   children: [

//                     /// IMAGE
//                     GestureDetector(
//                       onTap: () => c.pickImage(),
//                       child: Obx(() {
//                         final picked = c.selectedImage.value;
//                         final url = c.existingImageUrl.value;

//                         DecorationImage? img;

//                         if (picked != null) {
//                           img = DecorationImage(
//                             image: FileImage(picked),
//                             fit: BoxFit.cover,
//                           );
//                         } else if (url.isNotEmpty) {
//                           img = DecorationImage(
//                             image: NetworkImage(url),
//                             fit: BoxFit.cover,
//                           );
//                         }

//                         return Container(
//                           height: 110,
//                           width: 110,
//                           decoration: BoxDecoration(
//                             shape: BoxShape.circle,
//                             color: const Color(0xFFF2F4F8),
//                             image: img,
//                           ),
//                           child: img == null
//                               ? SvgPicture.asset("assets/icons/camera.svg", width: 30)
//                               : null,
//                         );
//                       }),
//                     ),

//                     const SizedBox(height: 20),

//                     _field("Retailer Name", c.retailerName),
//                     _field("Company Name", c.companyName),
//                     _field("Retailer Phone", c.phone),

//                     /// ❌ EMAIL NOT EDITABLE
//                     _field("Email", c.email, enabled: false),

//                     _field("State", c.state),
//                     _field("City", c.city),
//                     _field("Full Address", c.address, maxLines: 3),
//                     _field("GST Number", c.gst),

//                     const SizedBox(height: 16),


//                     const SizedBox(height: 120),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),

//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//       floatingActionButton: Obx(() {
//         return CommonBottomButtonUpdate(
//           title: c.isUpdating.value ? "Updating..." : "Update",
//           onTap: c.updateRetailer,
//         );
//       }),
//     );
//   }

//   Widget _circleBack() {
//     return GestureDetector(
//       onTap: Get.back,
//       child: const CircleAvatar(
//         backgroundColor: Color(0xFFF1F3F7),
//         child: Icon(Icons.arrow_back),
//       ),
//     );
//   }

//   Widget _field(
//       String hint,
//       TextEditingController controller, {
//         bool enabled = true,
//         bool obscure = false,
//         int maxLines = 1,
//       }) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12),
//       child: TextField(
//         controller: controller,
//         enabled: enabled,
//         obscureText: obscure,
//         maxLines: maxLines,
//         decoration: InputDecoration(
//           hintText: hint,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(14),
//           ),
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:mobilefactory/app/utils/common_bottom_button.dart';
import '../add_retailer/add_retailer_controller.dart';
import 'package:mobilefactory/model/retailer_details_response.dart';
import 'edit_retailer_controller.dart';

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

class EditRetailerPage extends StatefulWidget {
  final String retailerId;
  final RetailerDetailsData data;

  const EditRetailerPage({
    super.key,
    required this.retailerId,
    required this.data,
  });

  @override
  State<EditRetailerPage> createState() => _EditRetailerPageState();
}

class _EditRetailerPageState extends State<EditRetailerPage> {
  @override
  Widget build(BuildContext context) {
    final c = Get.put(
      EditRetailerController(
        retailerId: widget.retailerId,
        data: widget.data,
      ),
    );

    return Scaffold(
      backgroundColor: _kBg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [

              // ── HEADER ─────────────────────────────────────
              Row(
                children: [
                  _circleBack(),
                  const SizedBox(width: 12),
                  const Text(
                    "Edit Retailer",
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: _kText),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // ── FORM CARD ───────────────────────────────────
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _kCard,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: _kCardBorder, width: 1),
                ),
                child: Column(
                  children: [

                    // ── IMAGE PICKER — side layout ────────────
                    GestureDetector(
                      onTap: () => c.pickImage(),
                      child: Obx(() {
                        final picked = c.selectedImage.value;
                        final url = c.existingImageUrl.value;
                        final hasImage =
                            picked != null || url.isNotEmpty;

                        DecorationImage? img;
                        if (picked != null) {
                          img = DecorationImage(
                              image: FileImage(picked),
                              fit: BoxFit.cover);
                        } else if (url.isNotEmpty) {
                          img = DecorationImage(
                              image: NetworkImage(url),
                              fit: BoxFit.cover);
                        }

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
                              // ── Avatar ───────────────────────
                              Container(
                                width: 56,
                                height: 56,
                                decoration: BoxDecoration(
                                  color: _kCard,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: _kCardBorder,
                                      width: 1.5),
                                  image: img,
                                ),
                                child: img == null
                                    ? const Icon(
                                        Icons.camera_alt_outlined,
                                        color: _kMuted,
                                        size: 22,
                                      )
                                    : null,
                              ),
                              const SizedBox(width: 14),

                              // ── Text ─────────────────────────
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
                    _field("Company Name", c.companyName),
                    _field("Retailer Phone", c.phone),
                    _field("Email", c.email, enabled: false),
                    _field("State", c.state),
                    _field("City", c.city),
                    _field("Full Address", c.address, maxLines: 3),
                    _field("GST Number", c.gst),

                    const SizedBox(height: 16),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // ✅ Button — scroll ke saath, fixed nahi
              Obx(() => CommonBottomButtonUpdate(
                    title: c.isUpdating.value ? "Updating..." : "Update",
                    onTap: c.updateRetailer,
                    buttonColor: _kOrangeBlue,   // ✅
                    backgroundColor: _kCard,      // ✅
                  )),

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
    bool enabled = true,
    bool obscure = false,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        enabled: enabled,
        obscureText: obscure,
        maxLines: maxLines,
        style: const TextStyle(color: _kText, fontSize: 14),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: _kMuted, fontSize: 14),
          filled: true,
          fillColor: enabled ? _kBg : _kCard,
          contentPadding: const EdgeInsets.symmetric(
              horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: _kCardBorder),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: _kCardBorder),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(
                color: _kCardBorder.withOpacity(0.4)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide:
                const BorderSide(color: _kBlue, width: 1.5),
          ),
        ),
      ),
    );
  }
}