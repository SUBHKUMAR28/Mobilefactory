// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:signature/signature.dart';
// import 'package:mobilefactory/app/constants/app_colors.dart';
// import 'package:mobilefactory/app/utils/common_bottom_button.dart';
// import 'package:mobilefactory/modules/retailer/Add_new_key/new_key_controller.dart';
// import 'package:mobilefactory/modules/retailer/dashboard/dashboard_retailer.dart';
// import 'edit_key_controller.dart';


// import 'package:flutter/services.dart';
// // import 'dart:io';
// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';
// // import 'package:signature/signature.dart';
// // import 'package:mobilefactory/modules/retailer/Add_new_key/new_key_controller.dart';
// // import 'package:mobilefactory/modules/retailer/dashboard/dashboard_retailer.dart';
// // import 'edit_key_controller.dart';

// // ── Theme (same as NewKeyScreen) ──────────────────────────────
// const _kBg      = Color(0xFFFFFDE7);
// const _kPrimary = Color(0xFF7B1F4B);
// const _kBorder  = Color(0xFFFFB74D);
// const _kHint    = Color(0xFFAAAAAA);
// const _kWhite   = Colors.white;
// // ─────────────────────────────────────────────────────────────

// class EditKeyScreen extends StatelessWidget {
//   final String title;
//   final NewKeyEntry entry;
//   final String keyId;
//   final String deviceId;

//   EditKeyScreen({
//     super.key,
//     required this.title,
//     required this.entry,
//     required this.keyId,
//     required this.deviceId,
//   });

//   String get _tag => "edit_${entry.name}_$keyId";
//   EditKeyController get c => Get.find<EditKeyController>(tag: _tag);

//   final ScrollController _scrollController = ScrollController();

//   @override
//   Widget build(BuildContext context) {
//     if (!Get.isRegistered<EditKeyController>(tag: _tag)) {
//       Get.put(
//         EditKeyController(entry: entry, keyId: keyId, deviceId: deviceId),
//         tag: _tag,
//       );
//     }

//     return PopScope(
//       canPop: false,
//       onPopInvoked: (_) async {
//         final ok = await c.confirmExitAndClear();
//         if (ok) {
//           Get.delete<EditKeyController>(tag: _tag, force: true);
//           Get.back();
//         }
//       },
//       child: Scaffold(
//         resizeToAvoidBottomInset: true,
//         backgroundColor: _kBg,
//         body: Obx(() {
//           if (c.isLoading.value) {
//             return const Center(
//               child: CircularProgressIndicator(color: _kPrimary),
//             );
//           }

//           return SingleChildScrollView(
//             controller: _scrollController,
//             keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
//             padding: EdgeInsets.fromLTRB(
//               16,
//               50,
//               16,
//               MediaQuery.of(context).viewInsets.bottom + 20,
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [

//                 // ── Header ──
//                 _header(context),
//                 const SizedBox(height: 24),

//                 // ── Customer + Product Image ──
//                 _imagePicker(context),
//                 const SizedBox(height: 20),

//                 // ── Customer Name ──
//                 _field(
//                   hint: "Customer Name",
//                   controller: c.customerName,
//                   keyboardType: TextInputType.name,
//                   suffix: Icons.person_outline,
//                 ),

//                 // ── Mobile Number ──
//                 _field(
//                   hint: "Phone Number",
//                   controller: c.mobile,
//                   keyboardType: TextInputType.phone,
//                   suffix: Icons.phone_outlined,
//                   digitsOnly: true,
//                   maxLength: 10,
//                 ),

//                 // ── IMEI 1 (read only) ──
//                 _imeiReadOnly(hint: "IMEI Number 1", controller: c.imei),

//                 // ── IMEI 2 (read only) ──
//                 _imeiReadOnly(hint: "IMEI Number 2", controller: c.imei2),

//                 // ── Finance Name Dropdown ──
//                 _loanProviderDropdown(),

//                 // ── Total Amount + Down Payment ──
//                 Row(children: [
//                   Expanded(child: _amountField("Total Amount", c.productPrice)),
//                   const SizedBox(width: 12),
//                   Expanded(child: _amountField("Down Payment", c.downPayment)),
//                 ]),
//                 const SizedBox(height: 6),

//                 // ── EMI Cycle + EMI Amount ──
//                 Row(children: [
//                   Expanded(child: _emiCycleDropdown()),
//                   const SizedBox(width: 12),
//                   Expanded(child: _amountField("EMI Amount", c.monthlyEmi)),
//                 ]),
//                 const SizedBox(height: 6),

//                 // ── EMI Date + Balance Payment ──
//                 Row(children: [
//                   Expanded(child: _emiDateField(context)),
//                   const SizedBox(width: 12),
//                   Expanded(child: _amountField("Balance Payment", c.balancePayment)),
//                 ]),
//                 const SizedBox(height: 6),

//                 // ── Loan No ──
//                 _field(
//                   hint: "Loan No",
//                   controller: c.months,
//                   keyboardType: TextInputType.text,
//                   suffix: Icons.file_copy_outlined,
//                 ),

//                 // ── Existing signature indicator ──
//                 Obx(() {
//                   final sig = c.existingSignatureUrl.value;
//                   if (sig.isEmpty) return const SizedBox.shrink();
//                   return Container(
//                     margin: const EdgeInsets.only(bottom: 12),
//                     padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                     decoration: BoxDecoration(
//                       color: Colors.green.shade50,
//                       borderRadius: BorderRadius.circular(10),
//                       border: Border.all(color: Colors.green.shade200),
//                     ),
//                     child: const Row(children: [
//                       Icon(Icons.verified, size: 16, color: Colors.green),
//                       SizedBox(width: 6),
//                       Text("Existing signature available",
//                           style: TextStyle(fontSize: 12, color: Colors.green)),
//                     ]),
//                   );
//                 }),

//                 // ── Signature Block ──
//                 _signatureBlock(),
//                 const SizedBox(height: 20),

//                 // ── Update Button ──
//                 Obx(() {
//                   final loading = c.isUpdating.value;
//                   return SizedBox(
//                     width: double.infinity,
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color(0xFFFF6F00),
//                         padding: const EdgeInsets.symmetric(vertical: 16),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(16),
//                         ),
//                       ),
//                       onPressed: loading ? null : () => c.updateCustomer(),
//                       child: loading
//                           ? const SizedBox(
//                               height: 20,
//                               width: 20,
//                               child: CircularProgressIndicator(
//                                   color: Colors.white, strokeWidth: 2),
//                             )
//                           : const Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Icon(Icons.save_outlined,
//                                     color: Colors.white, size: 18),
//                                 SizedBox(width: 8),
//                                 Text("Update",
//                                     style: TextStyle(
//                                         color: Colors.white,
//                                         fontSize: 16,
//                                         fontWeight: FontWeight.w700)),
//                               ],
//                             ),
//                     ),
//                   );
//                 }),
//                 const SizedBox(height: 20),
//               ],
//             ),
//           );
//         }),
//       ),
//     );
//   }

//   // ─────────────────────────────────────────
//   //  HEADER
//   // ─────────────────────────────────────────
//   Widget _header(BuildContext context) {
//     return Row(
//       children: [
//         GestureDetector(
//           onTap: () async {
//             final ok = await c.confirmExitAndClear();
//             if (ok && context.mounted) {
//               Get.delete<EditKeyController>(tag: _tag, force: true);
//               Navigator.of(context).pop();
//             }
//           },
//           child: Container(
//             padding: const EdgeInsets.all(8),
//             decoration: const BoxDecoration(
//               color: _kWhite,
//               shape: BoxShape.circle,
//             ),
//             child: const Icon(Icons.arrow_back, color: _kPrimary, size: 20),
//           ),
//         ),
//         const SizedBox(width: 14),
//         Text(
//           title,
//           style: const TextStyle(
//             fontSize: 20,
//             fontWeight: FontWeight.w700,
//             color: Colors.black,
//           ),
//         ),
//       ],
//     );
//   }

//   // ─────────────────────────────────────────
//   //  IMAGE PICKER
//   // ─────────────────────────────────────────
//   Widget _imagePicker(BuildContext context) {
//     return Obx(() {
//       final localPath = c.customerProductImagePath.value;
//       final hasLocal = localPath.isNotEmpty;
//       final url = c.existingProductImageUrl.value;

//       Widget avatar;
//       if (hasLocal) {
//         avatar = ClipRRect(
//           borderRadius: BorderRadius.circular(10),
//           child: Image.file(File(localPath), width: 48, height: 48, fit: BoxFit.cover),
//         );
//       } else if (url.isNotEmpty) {
//         avatar = ClipRRect(
//           borderRadius: BorderRadius.circular(10),
//           child: Image.network(url, width: 48, height: 48, fit: BoxFit.cover),
//         );
//       } else {
//         avatar = const CircleAvatar(
//           backgroundColor: Color(0xFFFF6F00),
//           child: Icon(Icons.camera_alt_outlined, color: Colors.white),
//         );
//       }

//       return InkWell(
//         onTap: () => c.showImagePickOptions(context),
//         child: ListTile(
//           contentPadding: EdgeInsets.zero,
//           leading: avatar,
//           title: const Text(
//             "Customer + Product Image",
//             style: TextStyle(fontWeight: FontWeight.w600),
//           ),
//           subtitle: Text(
//             hasLocal
//                 ? "New image selected"
//                 : (url.isNotEmpty ? "Existing image" : "Upload photos"),
//             style: const TextStyle(color: Color(0xff4F6BED)),
//           ),
//           trailing: const Icon(Icons.chevron_right),
//         ),
//       );
//     });
//   }

//   // ─────────────────────────────────────────
//   //  STYLED FIELD
//   // ─────────────────────────────────────────
//   Widget _field({
//     required String hint,
//     required TextEditingController controller,
//     TextInputType keyboardType = TextInputType.text,
//     IconData? suffix,
//     int? maxLength,
//     bool digitsOnly = false,
//   }) {
//     return _scrollOnFocus(
//       child: Padding(
//         padding: const EdgeInsets.only(bottom: 6),
//         child: TextField(
//           controller: controller,
//           keyboardType: keyboardType,
//           inputFormatters: [
//             if (digitsOnly) FilteringTextInputFormatter.digitsOnly,
//             if (maxLength != null) LengthLimitingTextInputFormatter(maxLength),
//           ],
//           style: const TextStyle(fontSize: 14, color: Colors.black87),
//           decoration: _deco(hint, suffix: suffix),
//         ),
//       ),
//     );
//   }

//   // ─────────────────────────────────────────
//   //  IMEI READ-ONLY
//   // ─────────────────────────────────────────
//   Widget _imeiReadOnly({
//     required String hint,
//     required TextEditingController controller,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 6),
//       child: TextField(
//         controller: controller,
//         readOnly: true,
//         style: const TextStyle(fontSize: 14, color: Colors.black54),
//         decoration: InputDecoration(
//           hintText: hint,
//           hintStyle: const TextStyle(color: _kHint),
//           filled: true,
//           fillColor: const Color(0xFFF5F5F5),
//           suffixIcon: const Icon(Icons.lock_outline, size: 16, color: _kHint),
//           enabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(16),
//             borderSide: const BorderSide(color: Color(0xFFE0E0E0), width: 1.2),
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(16),
//             borderSide: const BorderSide(color: Color(0xFFE0E0E0), width: 1.2),
//           ),
//           contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
//         ),
//       ),
//     );
//   }

//   // ─────────────────────────────────────────
//   //  AMOUNT FIELD
//   // ─────────────────────────────────────────
//   Widget _amountField(String hint, TextEditingController controller) {
//     return _scrollOnFocus(
//       child: TextField(
//         controller: controller,
//         keyboardType: TextInputType.number,
//         style: const TextStyle(fontSize: 14, color: Colors.black87),
//         decoration: InputDecoration(
//           hintText: hint,
//           hintStyle: const TextStyle(color: _kHint, fontSize: 13),
//           filled: true,
//           fillColor: _kWhite,
//           suffixIcon: const Icon(Icons.currency_rupee, size: 18, color: _kPrimary),
//           enabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(16),
//             borderSide: const BorderSide(color: _kBorder, width: 1.5),
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(16),
//             borderSide: const BorderSide(color: _kPrimary, width: 1.8),
//           ),
//           contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
//         ),
//       ),
//     );
//   }

//   // ─────────────────────────────────────────
//   //  LOAN PROVIDER DROPDOWN
//   // ─────────────────────────────────────────
//   Widget _loanProviderDropdown() {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 6),
//       child: Obx(() {
//         return DropdownButtonFormField<String>(
//           value: c.selectedLoanProvider.value,
//           items: c.loanProviders
//               .map((e) => DropdownMenuItem<String>(
//                     value: e,
//                     child: Text(e, overflow: TextOverflow.ellipsis),
//                   ))
//               .toList(),
//           onChanged: c.setLoanProvider,
//           isExpanded: true,
//           style: const TextStyle(fontSize: 14, color: Colors.black87),
//           decoration: _deco("Enter Finance Name"),
//         );
//       }),
//     );
//   }

//   // ─────────────────────────────────────────
//   //  EMI CYCLE DROPDOWN
//   // ─────────────────────────────────────────
//   Widget _emiCycleDropdown() {
//     return Obx(() => DropdownButtonFormField<EmiCycle>(
//           value: c.emiCycle.value,
//           items: EmiCycle.values
//               .map((e) => DropdownMenuItem(
//                     value: e,
//                     child: Text(e.name.capitalize!),
//                   ))
//               .toList(),
//           onChanged: (val) {
//             if (val != null) c.emiCycle.value = val;
//           },
//           style: const TextStyle(fontSize: 14, color: Colors.black87),
//           decoration: _deco("EMI Cycle"),
//         ));
//   }

//   // ─────────────────────────────────────────
//   //  EMI DATE FIELD
//   // ─────────────────────────────────────────
//   Widget _emiDateField(BuildContext context) {
//     return Obx(() => TextField(
//           readOnly: true,
//           onTap: () => c.pickDate(context),
//           style: const TextStyle(fontSize: 14, color: Colors.black87),
//           decoration: InputDecoration(
//             hintText: c.loanStartDate.value.isEmpty
//                 ? "EMI Date"
//                 : c.loanStartDate.value,
//             hintStyle: const TextStyle(color: _kHint, fontSize: 13),
//             filled: true,
//             fillColor: _kWhite,
//             suffixIcon: const Icon(Icons.calendar_month_outlined,
//                 color: _kPrimary, size: 20),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(16),
//               borderSide: const BorderSide(color: _kBorder, width: 1.5),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(16),
//               borderSide: const BorderSide(color: _kPrimary, width: 1.8),
//             ),
//             contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
//           ),
//         ));
//   }

//   // ─────────────────────────────────────────
//   //  SIGNATURE BLOCK
//   // ─────────────────────────────────────────
//   Widget _signatureBlock() {
//     return Obx(() {
//       final isEditing = c.isSignatureEditing.value;
//       final existingUrl = c.existingSignatureUrl.value;

//       return Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // ── Canvas ──
//           Container(
//             width: double.infinity,
//             height: 130,
//             decoration: BoxDecoration(
//               color: _kWhite,
//               borderRadius: BorderRadius.circular(16),
//               border: Border.all(
//                 color: isEditing ? _kPrimary : _kBorder,
//                 width: isEditing ? 1.8 : 1.5,
//               ),
//             ),
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(14),
//               child: isEditing
//                   ? Signature(
//                       controller: c.signatureController,
//                       backgroundColor: Colors.transparent,
//                     )
//                   : existingUrl.isNotEmpty
//                       ? Image.network(existingUrl, fit: BoxFit.contain)
//                       : const Center(
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Icon(Icons.draw_outlined,
//                                   size: 30, color: Color(0xFFFFB74D)),
//                               SizedBox(height: 6),
//                               Text("Customer Signature",
//                                   style: TextStyle(
//                                       color: _kPrimary,
//                                       fontSize: 14,
//                                       fontWeight: FontWeight.w600)),
//                               SizedBox(height: 2),
//                               Text("Tap 'Edit' to add signature",
//                                   style: TextStyle(
//                                       color: _kHint, fontSize: 11)),
//                             ],
//                           ),
//                         ),
//             ),
//           ),

//           const SizedBox(height: 8),

//           // ── Edit / Reset buttons ──
//           Row(
//             mainAxisAlignment: MainAxisAlignment.end,
//             children: [
//               if (!isEditing)
//                 GestureDetector(
//                   onTap: () => c.startEditingSignature(),
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 16, vertical: 6),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFFE3F2FD),
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     child: const Text("Edit Signature",
//                         style: TextStyle(
//                             color: Color(0xFF1565C0),
//                             fontWeight: FontWeight.w700,
//                             fontSize: 12)),
//                   ),
//                 ),
//               if (isEditing)
//                 GestureDetector(
//                   onTap: () => c.resetSignature(),
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 16, vertical: 6),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFFFFEBEE),
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     child: const Text("Reset",
//                         style: TextStyle(
//                             color: Colors.red,
//                             fontWeight: FontWeight.w700,
//                             fontSize: 12)),
//                   ),
//                 ),
//             ],
//           ),
//         ],
//       );
//     });
//   }

//   // ─────────────────────────────────────────
//   //  HELPERS
//   // ─────────────────────────────────────────
//   InputDecoration _deco(String hint, {IconData? suffix}) {
//     return InputDecoration(
//       hintText: hint,
//       hintStyle: const TextStyle(color: _kHint, fontSize: 14),
//       filled: true,
//       fillColor: _kWhite,
//       suffixIcon: suffix != null
//           ? Icon(suffix, color: _kPrimary, size: 22)
//           : null,
//       enabledBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(16),
//         borderSide: const BorderSide(color: _kBorder, width: 1.5),
//       ),
//       focusedBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(16),
//         borderSide: const BorderSide(color: _kPrimary, width: 1.8),
//       ),
//       contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
//     );
//   }

//   Widget _scrollOnFocus({required Widget child}) {
//     return Builder(
//       builder: (context) {
//         return Focus(
//           onFocusChange: (hasFocus) {
//             if (hasFocus) {
//               Future.delayed(const Duration(milliseconds: 300), () {
//                 Scrollable.ensureVisible(
//                   context,
//                   duration: const Duration(milliseconds: 300),
//                   curve: Curves.easeInOut,
//                   alignment: 0.2,
//                 );
//               });
//             }
//           },
//           child: child,
//         );
//       },
//     );
//   }
// }

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:signature/signature.dart';
import 'package:mobilefactory/app/constants/app_colors.dart';
import 'package:mobilefactory/app/utils/common_bottom_button.dart';
import 'package:mobilefactory/modules/retailer/Add_new_key/new_key_controller.dart';
import 'package:mobilefactory/modules/retailer/dashboard/dashboard_retailer.dart';
import 'edit_key_controller.dart';

import 'package:flutter/services.dart';

// ── Theme ──────────────────────────────────────────────────────
const _kBg      = Color(0xFF0D1117);   // was 0xFFFFFDE7
const _kPrimary = Color(0xFF1A6FC4);   // was 0xFF7B1F4B
const _kBorder  = Color(0xFF1A3A5A);   // was 0xFFFFB74D
// const _kHint    = Color(0xFF4A6A9A);   // was 0xFFAAAAAA
const _kHint = Color(0xFFE8EAF0);
const _kWhite   = Color(0xFF111927);   // was Colors.white  →  card background
// ─────────────────────────────────────────────────────────────

class EditKeyScreen extends StatelessWidget {
  final String title;
  final NewKeyEntry entry;
  final String keyId;
  final String deviceId;

  EditKeyScreen({
    super.key,
    required this.title,
    required this.entry,
    required this.keyId,
    required this.deviceId,
  });

  String get _tag => "edit_${entry.name}_$keyId";
  EditKeyController get c => Get.find<EditKeyController>(tag: _tag);

  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<EditKeyController>(tag: _tag)) {
      Get.put(
        EditKeyController(entry: entry, keyId: keyId, deviceId: deviceId),
        tag: _tag,
      );
    }

    return PopScope(
      canPop: false,
      onPopInvoked: (_) async {
        final ok = await c.confirmExitAndClear();
        if (ok) {
          Get.delete<EditKeyController>(tag: _tag, force: true);
          Get.back();
        }
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: _kBg,
        body: Obx(() {
          if (c.isLoading.value) {
            return const Center(
              child: CircularProgressIndicator(color: _kPrimary),
            );
          }

          return SingleChildScrollView(
            controller: _scrollController,
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: EdgeInsets.fromLTRB(
              16,
              50,
              16,
              MediaQuery.of(context).viewInsets.bottom + 20,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // ── Header ──
                _header(context),
                const SizedBox(height: 24),

                // ── Customer + Product Image ──
                _imagePicker(context),
                const SizedBox(height: 20),

                // ── Customer Name ──
                _field(
                  hint: "Customer Name",
                  controller: c.customerName,
                  keyboardType: TextInputType.name,
                  suffix: Icons.person_outline,
                ),

                // ── Mobile Number ──
                _field(
                  hint: "Phone Number",
                  controller: c.mobile,
                  keyboardType: TextInputType.phone,
                  suffix: Icons.phone_outlined,
                  digitsOnly: true,
                  maxLength: 10,
                ),

                // ── IMEI 1 (read only) ──
                _imeiReadOnly(hint: "IMEI Number 1", controller: c.imei),

                // ── IMEI 2 (read only) ──
                _imeiReadOnly(hint: "IMEI Number 2", controller: c.imei2),

                // ── Finance Name Dropdown ──
                _loanProviderDropdown(),

                // ── Total Amount + Down Payment ──
                Row(children: [
                  Expanded(child: _amountField("Total Amount", c.productPrice)),
                  const SizedBox(width: 12),
                  Expanded(child: _amountField("Down Payment", c.downPayment)),
                ]),
                const SizedBox(height: 6),

                // ── EMI Cycle + EMI Amount ──
                Row(children: [
                  Expanded(child: _emiCycleDropdown()),
                  const SizedBox(width: 12),
                  Expanded(child: _amountField("EMI Amount", c.monthlyEmi)),
                ]),
                const SizedBox(height: 6),

                // ── EMI Date + Balance Payment ──
                Row(children: [
                  Expanded(child: _emiDateField(context)),
                  const SizedBox(width: 12),
                  Expanded(child: _amountField("Balance Payment", c.balancePayment)),
                ]),
                const SizedBox(height: 6),

                // ── Loan No ──
                _field(
                  hint: "Loan No",
                  controller: c.months,
                  keyboardType: TextInputType.text,
                  suffix: Icons.file_copy_outlined,
                ),

                // ── Existing signature indicator ──
                Obx(() {
                  final sig = c.existingSignatureUrl.value;
                  if (sig.isEmpty) return const SizedBox.shrink();
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Color(0xFF1B8A4C).withOpacity(0.15),  // _kGreen tinted bg
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFF1B8A4C)),
                    ),
                    child: const Row(children: [
                      Icon(Icons.verified, size: 16, color: Color(0xFF1B8A4C)),
                      SizedBox(width: 6),
                      Text("Existing signature available",
                          style: TextStyle(fontSize: 12, color: Color(0xFF1B8A4C))),
                    ]),
                  );
                }),

                // ── Signature Block ──
                _signatureBlock(),
                const SizedBox(height: 20),

                // ── Update Button ──
                Obx(() {
                  final loading = c.isUpdating.value;
                  return SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2D5BE3),  // _kOrangeBlue
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: loading ? null : () => c.updateCustomer(),
                      child: loading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                  color: Color(0xFFE8EAF0), strokeWidth: 2),
                            )
                          : const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.save_outlined,
                                    color: Color(0xFFE8EAF0), size: 18),
                                SizedBox(width: 8),
                                Text("Update",
                                    style: TextStyle(
                                        color: Color(0xFFE8EAF0),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700)),
                              ],
                            ),
                    ),
                  );
                }),
                const SizedBox(height: 20),
              ],
            ),
          );
        }),
      ),
    );
  }

  // ─────────────────────────────────────────
  //  HEADER
  // ─────────────────────────────────────────
  Widget _header(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () async {
            final ok = await c.confirmExitAndClear();
            if (ok && context.mounted) {
              Get.delete<EditKeyController>(tag: _tag, force: true);
              Navigator.of(context).pop();
            }
          },
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              color: Color(0xFF111927),   // _kCard
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.arrow_back, color: _kPrimary, size: 20),
          ),
        ),
        const SizedBox(width: 14),
        const Text(   // ← title parameter se aa raha hai, color sirf
          "",         //   isiliye neeche Text widget mein directly daal rahe
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Color(0xFFE8EAF0),   // _kText
          ),
        ),
        // ↓ actual title
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Color(0xFFE8EAF0),   // _kText
          ),
        ),
      ],
    );
  }

  // ─────────────────────────────────────────
  //  IMAGE PICKER
  // ─────────────────────────────────────────
  Widget _imagePicker(BuildContext context) {
    return Obx(() {
      final localPath = c.customerProductImagePath.value;
      final hasLocal = localPath.isNotEmpty;
      final url = c.existingProductImageUrl.value;

      Widget avatar;
      if (hasLocal) {
        avatar = ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.file(File(localPath), width: 48, height: 48, fit: BoxFit.cover),
        );
      } else if (url.isNotEmpty) {
        avatar = ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(url, width: 48, height: 48, fit: BoxFit.cover),
        );
      } else {
        avatar = const CircleAvatar(
          backgroundColor: Color(0xFF2D5BE3),   // _kOrangeBlue
          child: Icon(Icons.camera_alt_outlined, color: Color(0xFFE8EAF0)),
        );
      }

      return InkWell(
        onTap: () => c.showImagePickOptions(context),
        child: ListTile(
          contentPadding: EdgeInsets.zero,
          leading: avatar,
          title: const Text(
            "Customer + Product Image",
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: Color(0xFFE8EAF0),   // _kText
            ),
          ),
          subtitle: Text(
            hasLocal
                ? "New image selected"
                : (url.isNotEmpty ? "Existing image" : "Upload photos"),
            style: const TextStyle(color: Color(0xFF0A9EF5)),   // _kBlueDark
          ),
          trailing: const Icon(Icons.chevron_right, color: Color(0xFF4A6A9A)),
        ),
      );
    });
  }

  // ─────────────────────────────────────────
  //  STYLED FIELD
  // ─────────────────────────────────────────
  Widget _field({
    required String hint,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    IconData? suffix,
    int? maxLength,
    bool digitsOnly = false,
  }) {
    return _scrollOnFocus(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: TextField(
          controller: controller,
          keyboardType: keyboardType,
          inputFormatters: [
            if (digitsOnly) FilteringTextInputFormatter.digitsOnly,
            if (maxLength != null) LengthLimitingTextInputFormatter(maxLength),
          ],
          style: const TextStyle(fontSize: 14, color: Color(0xFFE8EAF0)),   // _kText
          decoration: _deco(hint, suffix: suffix),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────
  //  IMEI READ-ONLY
  // ─────────────────────────────────────────
  Widget _imeiReadOnly({
    required String hint,
    required TextEditingController controller,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: TextField(
        controller: controller,
        readOnly: true,
        style: const TextStyle(fontSize: 14, color: Color(0xFF4A6A9A)),   // _kMuted
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: _kHint),
          filled: true,
          fillColor: Color(0xFF111927),   // _kCard — darker readonly bg
          suffixIcon: const Icon(Icons.lock_outline, size: 16, color: _kHint),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFF1A3A5A), width: 1.2),   // _kCardBorder
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFF1A3A5A), width: 1.2),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────
  //  AMOUNT FIELD
  // ─────────────────────────────────────────
  Widget _amountField(String hint, TextEditingController controller) {
    return _scrollOnFocus(
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        style: const TextStyle(fontSize: 14, color: Color(0xFFE8EAF0)),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: _kHint, fontSize: 13),
          filled: true,
          fillColor: _kWhite,   // _kCard
          suffixIcon: const Icon(Icons.currency_rupee, size: 18, color: _kPrimary),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: _kBorder, width: 1.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: _kPrimary, width: 1.8),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────
  //  LOAN PROVIDER DROPDOWN
  // ─────────────────────────────────────────
  // Widget _loanProviderDropdown() {
  //   return Padding(
  //     padding: const EdgeInsets.only(bottom: 6),
  //     child: Obx(() {
  //       return DropdownButtonFormField<String>(
  //         value: c.selectedLoanProvider.value,
  //         dropdownColor: const Color(0xFF111927),   // _kCard
  //         items: c.loanProviders
  //             .map((e) => DropdownMenuItem<String>(
  //                   value: e,
  //                   child: Text(e,
  //                       overflow: TextOverflow.ellipsis,
  //                       style: const TextStyle(color: Color(0xFFE8EAF0))),
  //                 ))
  //             .toList(),
  //         onChanged: c.setLoanProvider,
  //         isExpanded: true,
  //         style: const TextStyle(fontSize: 14, color: Color(0xFFE8EAF0)),
  //         decoration: _deco("Enter Finance Name"),
  //       );
  //     }),
  //   );
  // }
  String? _safeDropdownValue(
  String? value,
  List<String> items,
) {
  if (value == null) return null;

  final v = value.trim();

  if (v.isEmpty || v == "-") {
    return null;
  }

  return items.contains(v) ? v : null;
}

  Widget _loanProviderDropdown() {
  return Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Obx(() {

      final items = c.loanProviders
          .where((e) => e.trim().isNotEmpty && e.trim() != "-")
          .toSet()
          .toList();

      return DropdownButtonFormField<String>(
        value: _safeDropdownValue(
          c.selectedLoanProvider.value,
          items,
        ),

        dropdownColor: const Color(0xFF111927),

        items: items
            .map((e) => DropdownMenuItem<String>(
                  value: e,
                  child: Text(
                    e,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFFE8EAF0),
                    ),
                  ),
                ))
            .toList(),

        onChanged: c.setLoanProvider,
        isExpanded: true,

        style: const TextStyle(
          fontSize: 14,
          color: Color(0xFFE8EAF0),
        ),

        decoration: _deco("Enter Finance Name"),
      );
    }),
  );
}


  // ─────────────────────────────────────────
  //  EMI CYCLE DROPDOWN
  // ─────────────────────────────────────────
  Widget _emiCycleDropdown() {
    return Obx(() => DropdownButtonFormField<EmiCycle>(
          value: c.emiCycle.value,
          dropdownColor: const Color(0xFF111927),   // _kCard
          items: EmiCycle.values
              .map((e) => DropdownMenuItem(
                    value: e,
                    child: Text(e.name.capitalize!,
                        style: const TextStyle(color: Color(0xFFE8EAF0))),
                  ))
              .toList(),
          onChanged: (val) {
            if (val != null) c.emiCycle.value = val;
          },
          style: const TextStyle(fontSize: 14, color: Color(0xFFE8EAF0)),
          decoration: _deco("EMI Cycle"),
        ));
  }

  // ─────────────────────────────────────────
  //  EMI DATE FIELD
  // ─────────────────────────────────────────
  Widget _emiDateField(BuildContext context) {
    return Obx(() => TextField(
          readOnly: true,
          onTap: () => c.pickDate(context),
          style: const TextStyle(fontSize: 14, color: Color(0xFFE8EAF0)),
          decoration: InputDecoration(
            hintText: c.loanStartDate.value.isEmpty
                ? "EMI Date"
                : c.loanStartDate.value,
            hintStyle: const TextStyle(color: _kHint, fontSize: 13),
            filled: true,
            fillColor: _kWhite,
            suffixIcon: const Icon(Icons.calendar_month_outlined,
                color: _kPrimary, size: 20),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: _kBorder, width: 1.5),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: _kPrimary, width: 1.8),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
          ),
        ));
  }

  // ─────────────────────────────────────────
  //  SIGNATURE BLOCK
  // ─────────────────────────────────────────
  Widget _signatureBlock() {
    return Obx(() {
      final isEditing = c.isSignatureEditing.value;
      final existingUrl = c.existingSignatureUrl.value;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Canvas ──
          Container(
            width: double.infinity,
            height: 130,
            decoration: BoxDecoration(
              color: _kWhite,   // _kCard
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isEditing ? _kPrimary : _kBorder,
                width: isEditing ? 1.8 : 1.5,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: isEditing
                  ? Signature(
                      controller: c.signatureController,
                      backgroundColor: Colors.transparent,
                    )
                  : existingUrl.isNotEmpty
                      ? Image.network(existingUrl, fit: BoxFit.contain)
                      : Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.draw_outlined,
                                  size: 30, color: Color(0xFF1A6FC4)),   // _kBlue
                              const SizedBox(height: 6),
                              const Text("Customer Signature",
                                  style: TextStyle(
                                      color: Color(0xFF0A9EF5),   // _kBlueDark
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600)),
                              const SizedBox(height: 2),
                              const Text("Tap 'Edit' to add signature",
                                  style: TextStyle(
                                      color: _kHint, fontSize: 11)),
                            ],
                          ),
                        ),
            ),
          ),

          const SizedBox(height: 8),

          // ── Edit / Reset buttons ──
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              if (!isEditing)
                GestureDetector(
                  onTap: () => c.startEditingSignature(),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A6FC4).withOpacity(0.15),   // _kBlue tinted
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text("Edit Signature",
                        style: TextStyle(
                            color: Color(0xFF0A9EF5),   // _kBlueDark
                            fontWeight: FontWeight.w700,
                            fontSize: 12)),
                  ),
                ),
              if (isEditing)
                GestureDetector(
                  onTap: () => c.resetSignature(),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text("Reset",
                        style: TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.w700,
                            fontSize: 12)),
                  ),
                ),
            ],
          ),
        ],
      );
    });
  }

  // ─────────────────────────────────────────
  //  HELPERS
  // ─────────────────────────────────────────
  InputDecoration _deco(String hint, {IconData? suffix}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: _kHint, fontSize: 14),
      filled: true,
      fillColor: _kWhite,   // _kCard
      suffixIcon: suffix != null
          ? Icon(suffix, color: _kPrimary, size: 22)
          : null,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: _kBorder, width: 1.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: _kPrimary, width: 1.8),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    );
  }

  Widget _scrollOnFocus({required Widget child}) {
    return Builder(
      builder: (context) {
        return Focus(
          onFocusChange: (hasFocus) {
            if (hasFocus) {
              Future.delayed(const Duration(milliseconds: 300), () {
                Scrollable.ensureVisible(
                  context,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  alignment: 0.2,
                );
              });
            }
          },
          child: child,
        );
      },
    );
  }
}