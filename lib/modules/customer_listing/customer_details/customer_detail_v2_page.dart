

// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:intl/intl.dart';
// import 'package:mobilefactory/app/constants/map_open_halper.dart';
// import 'package:mobilefactory/app/utils/date_formate.dart';
// import 'package:mobilefactory/model/device_command_model.dart';
// import 'package:mobilefactory/modules/customer_listing/customer_details/customer_detail_v2_controller.dart';
// import 'package:mobilefactory/modules/retailer/Add_new_key/new_key_controller.dart';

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
// const _kRed        = Color(0xFFC63535);
// // ─────────────────────────────────────────────────────────────

// class CustomerDetailV2Page extends StatelessWidget {
//   CustomerDetailV2Page({super.key});

//   final CustomerDetailV2Controller ctrl =
//       Get.find<CustomerDetailV2Controller>();
//   final NewKeyController c = Get.find<NewKeyController>();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: _kBg,
//       appBar: _buildAppBar(),
//       body: Column(
//         children: [
//           _tabs(),
//           Expanded(
//             child: Obx(() {
//               switch (ctrl.selectedTab.value) {
//                 case 1:
//                   return _commandsTab();
//                 case 2:
//                   return _emiTab(context);
//                 default:
//                   return customerTab();
//               }
//             }),
//           ),
//         ],
//       ),
//       floatingActionButtonLocation:
//           FloatingActionButtonLocation.centerDocked,
//       floatingActionButton: const SizedBox.shrink(),
//     );
//   }

//   // ── AppBar ────────────────────────────────────────────────────
//   PreferredSizeWidget _buildAppBar() {
//     return AppBar(
//       backgroundColor: _kCard,
//       elevation: 0,
//       leading: GestureDetector(
//         onTap: () => Get.back(),
//         child: Container(
//           margin: const EdgeInsets.all(10),
//           decoration: BoxDecoration(
//             color: _kBg,
//             shape: BoxShape.circle,
//             border: Border.all(color: _kCardBorder),
//           ),
//           child: const Icon(Icons.arrow_back_ios_new,
//               color: _kText, size: 20),
//         ),
//       ),
//       title: const Text(
//         "Customer Details",
//         style: TextStyle(
//             color: _kText, fontWeight: FontWeight.w800, fontSize: 16),
//       ),
//       centerTitle: true,
//       bottom: PreferredSize(
//         preferredSize: const Size.fromHeight(1),
//         child: Container(color: _kCardBorder, height: 1),
//       ),
//     );
//   }

//   // ── Tabs ──────────────────────────────────────────────────────
//   Widget _tabs() {
//     final labels = ['Customer', 'Commands', 'EMI'];
//     return Container(
//       color: _kCard,
//       padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
//       child: Obx(
//         () => Row(
//           children: List.generate(labels.length, (i) {
//             final active = ctrl.selectedTab.value == i;
//             return Expanded(
//               child: GestureDetector(
//                 onTap: () => ctrl.selectedTab.value = i,
//                 child: AnimatedContainer(
//                   duration: const Duration(milliseconds: 214),
//                   margin: EdgeInsets.only(right: i < 2 ? 8 : 0),
//                   padding: const EdgeInsets.symmetric(vertical: 10),
//                   decoration: BoxDecoration(
//                     color: active ? _kOrangeBlue : _kBg,
//                     borderRadius: BorderRadius.circular(30),
//                     border: Border.all(
//                       color: active ? _kOrangeBlue : _kCardBorder,
//                     ),
//                   ),
//                   child: Center(
//                     child: Text(
//                       labels[i],
//                       style: TextStyle(
//                         color: active ? _kText : _kMuted,
//                         fontWeight: FontWeight.w800,
//                         fontSize: 12,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             );
//           }),
//         ),
//       ),
//     );
//   }

//   // ── Customer Tab — NO lock/unlock buttons ─────────────────────
//   Widget customerTab() {
//     return Obx(() {
//       if (ctrl.isDetailsLoading.value) {
//         return const Center(
//             child: CircularProgressIndicator(color: _kBlueDark));
//       }
//       if (ctrl.customer.value == null) {
//         return Center(
//           child: TextButton(
//             onPressed: ctrl.fetchCustomerDetails,
//             child: const Text("Retry",
//                 style: TextStyle(color: _kBlueDark)),
//           ),
//         );
//       }
//       return SingleChildScrollView(
//         padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
//         child: Column(
//           children: [
//             _profileCard(),
//             const SizedBox(height: 14),
//             _deviceInfoCard(),
//             const SizedBox(height: 14),
//             _documentsCard(),   // 4 docs: Aadhaar Front, Aadhaar Back, Front ID, Back ID
//           ],
//         ),
//       );
//     });
//   }

//   // ── Profile Card ──────────────────────────────────────────────
//   Widget _profileCard() {
//     final imageUrl = (ctrl.productImage ?? '').trim();
//     final hasImage = imageUrl.isNotEmpty;

//     return _card(
//       child: Row(
//         children: [
//           GestureDetector(
//             onTap: hasImage ? () => _showFullImage(imageUrl) : null,
//             child: Hero(
//               tag: imageUrl.isEmpty ? 'avatar' : imageUrl,
//               child: Container(
//                 width: 64,
//                 height: 64,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   border: Border.all(color: _kCardBorder, width: 2.5),
//                   color: _kBg,
//                 ),
//                 child: ClipOval(
//                   child: hasImage
//                       ? Image.network(imageUrl, fit: BoxFit.cover)
//                       : const Icon(Icons.person,
//                           size: 30, color: _kBlueDark),
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(width: 14),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   ctrl.customerName,
//                   style: const TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w800,
//                       color: _kText),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   ctrl.customerPhone,
//                   style: const TextStyle(fontSize: 12, color: _kMuted),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ── Device Info Card ──────────────────────────────────────────
//   Widget _deviceInfoCard() {
//     return _card(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           _sectionTitle("Device Info"),
//           const SizedBox(height: 12),
//           _modernTile(
//               icon: Icons.sim_card_outlined,
//               label: "SIM 1",
//               value: ctrl.customerPhone),
//           _modernTile(
//               icon: Icons.qr_code_outlined,
//               label: "IMEI 1",
//               value: ctrl.imei1),
//           _modernTile(
//               icon: Icons.qr_code_2_outlined,
//               label: "IMEI 2",
//               value: ctrl.imei2),
//           _modernTile(
//               icon: Icons.phone_android_outlined,
//               label: "Brand / Model",
//               value: ctrl.brandModel,
//               isLast: true),
//         ],
//       ),
//     );
//   }

//   Widget _modernTile({
//     required IconData icon,
//     required String label,
//     required String value,
//     bool isLast = false,
//   }) {
//     return Column(
//       children: [
//         Padding(
//           padding: const EdgeInsets.symmetric(vertical: 10),
//           child: Row(
//             children: [
//               Container(
//                 width: 38,
//                 height: 38,
//                 decoration: BoxDecoration(
//                   color: _kBg,
//                   borderRadius: BorderRadius.circular(10),
//                   border: Border.all(color: _kCardBorder),
//                 ),
//                 child: Icon(icon, color: _kBlueDark, size: 16),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(label,
//                         style:
//                             const TextStyle(fontSize: 11, color: _kMuted)),
//                     const SizedBox(height: 2),
//                     Text(value,
//                         style: const TextStyle(
//                             fontSize: 13,
//                             fontWeight: FontWeight.w700,
//                             color: _kText)),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//         if (!isLast)
//           const Divider(color: _kCardBorder, height: 1),
//       ],
//     );
//   }

//   // ── Documents Card — 4 docs in 1x4 row ───────────────────────
//   Widget _documentsCard() {
//     final aadhaarFront = ctrl.customer.value?.aadhaarFront ?? "";
//     final aadhaarBack  = ctrl.customer.value?.aadhaarBack  ?? "";
//     final signature    = ctrl.customer.value?.signature    ?? "";

//     // Always show all 4 — Aadhaar Front, Aadhaar Back, Front ID, Back ID
//     final docs = [
//       {"title": "Aadhaar\nFront", "url": aadhaarFront, "icon": Icons.credit_card_outlined,     "isDownload": false},
//       {"title": "Aadhaar\nBack",  "url": aadhaarBack,  "icon": Icons.credit_card_outlined,     "isDownload": false},
//       {"title": "Front\nID",      "url": aadhaarFront, "icon": Icons.perm_identity_outlined,    "isDownload": false},
//       {"title": "Back\nID",       "url": aadhaarBack,  "icon": Icons.perm_identity_outlined,    "isDownload": false},
//     ];

//     return _card(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           _sectionTitle("Documents"),
//           const SizedBox(height: 14),
//           // 1 row × 4 columns
//           Row(
//             children: docs.map((doc) {
//               return Expanded(
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 3),
//                   child: _docChip(
//                     title:      doc["title"]      as String,
//                     url:        doc["url"]        as String,
//                     icon:       doc["icon"]       as IconData,
//                     isDownload: doc["isDownload"] as bool,
//                   ),
//                 ),
//               );
//             }).toList(),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _docChip({
//     required String title,
//     required String url,
//     required IconData icon,
//     bool isDownload = false,
//   }) {
//     return InkWell(
//       onTap: () {
//         if (url == "local") {
//           ctrl.generateAgreementFromCustomerDetail();
//         } else if (url.isNotEmpty) {
//           ctrl.viewDoc(url);
//         }
//       },
//       borderRadius: BorderRadius.circular(12),
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
//         decoration: BoxDecoration(
//           color: _kBg,
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: _kCardBorder, width: 1),
//         ),
//         child: Column(
//           children: [
//             Icon(icon, size: 22, color: _kBlueDark),
//             const SizedBox(height: 6),
//             Text(
//               title,
//               textAlign: TextAlign.center,
//               style: const TextStyle(
//                   fontSize: 9,
//                   fontWeight: FontWeight.w700,
//                   color: _kText,
//                   height: 1.3),
//             ),
//             const SizedBox(height: 3),
//             Text(
//               isDownload ? "Download" : "View",
//               style: const TextStyle(fontSize: 8, color: _kMuted),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ── Commands Tab ──────────────────────────────────────────────
//   // Order: Lock/Unlock → Social Media (no icons) → Command Grid → Remove
//   Widget _commandsTab() {
//     return SingleChildScrollView(
//       padding: const EdgeInsets.fromLTRB(16, 16, 16, 114),
//       child: Column(
//         children: [

//           // 1. Lock / Unlock buttons (moved from Customer tab)
//           _lockUnlockCard(),
//           const SizedBox(height: 16),

//           // 2. Social Media card (NO icon bubbles, just switch)
//           Obx(() {
//             final loading = ctrl.isCommandLoading("Social Media");
//             return _socialMediaCard(
//               value: ctrl.commands["Social Media"]!.value,
//               isLoading: loading,
//               onChanged: loading
//                   ? null
//                   : (v) => ctrl.onCommandToggle("Social Media", v),
//             );
//           }),
//           const SizedBox(height: 16),

//           // 3. Command Grid (Lock Device replaced by Social Media cards)
//           GridView.builder(
//             shrinkWrap: true,
//             physics: const NeverScrollableScrollPhysics(),
//             itemCount: ctrl.orderedCommands.length,
//             gridDelegate:
//                 const SliverGridDelegateWithFixedCrossAxisCount(
//               crossAxisCount: 3,
//               childAspectRatio: 0.9,   // chhota card
//               crossAxisSpacing: 10,
//               mainAxisSpacing: 10,
//             ),
//             itemBuilder: (_, i) {
//               final title = ctrl.orderedCommands[i];
//               if (ctrl.specialCommands.contains(title)) {
//                 return _actionCommandCard(
//                   title: title,
//                   iconPath: ctrl.iconFor(title),
//                   onTap: () => onSpecialCommandTap(title),
//                 );
//               }
//               final internalKey =
//                   ctrl.displayToInternalCommand[title] ?? title;
//               return Obx(() {
//                 final command = ctrl.commands[internalKey];
//                 final isComingSoon =
//                     ctrl.comingSoonCommands.contains(title);
//                 return _toggleCommandCard(
//                   title: title,
//                   iconPath: ctrl.iconFor(internalKey),
//                   value: command?.value ?? false,
//                   loading: ctrl.isCommandLoading(internalKey),
//                   onChanged: isComingSoon
//                       ? (_) {}
//                       : (v) async {
//                           if (internalKey == "Lock Device" ||
//                               internalKey == "ACTIVE_RESTRICTION") {
//                             final confirm = await Get.dialog<bool>(
//                               _confirmDialog(
//                                 icon: internalKey == "Lock Device"
//                                     ? (v ? Icons.lock : Icons.lock_open)
//                                     : Icons.security,
//                                 title: "Confirmation",
//                                 message: internalKey == "Lock Device"
//                                     ? (v
//                                         ? "Are you sure you want to lock this device?"
//                                         : "Are you sure you want to unlock this device?")
//                                     : (v
//                                         ? "Enable active restriction?"
//                                         : "Disable active restriction?"),
//                                 confirmLabel: internalKey == "Lock Device"
//                                     ? (v ? "Lock" : "Unlock")
//                                     : (v ? "Enable" : "Disable"),
//                               ),
//                             );
//                             if (confirm != true) return;
//                           }
//                           ctrl.onCommandToggle(internalKey, v);
//                         },
//                   isDisabled: isComingSoon,
//                 );
//               });
//             },
//           ),
//           const SizedBox(height: 20),

//           // 4. Remove Device
//           Obx(() {
//             final loading = ctrl.isCommandLoading("Remove Key");
//             return GestureDetector(
//               onTap: loading ? null : () => Get.dialog(_removeDeviceDialog()),
//               child: Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.symmetric(vertical: 16),
//                 decoration: BoxDecoration(
//                   color: _kRed,
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//                 alignment: Alignment.center,
//                 child: loading
//                     ? const SizedBox(
//                         height: 14,
//                         width: 14,
//                         child: CircularProgressIndicator(
//                             color: _kText, strokeWidth: 2))
//                     : Row(
//                         mainAxisSize: MainAxisSize.min,
//                         children: const [
//                           Icon(Icons.delete_outline, color: _kText, size: 16),
//                           SizedBox(width: 8),
//                           Text("Remove Device",
//                               style: TextStyle(
//                                   color: _kText,
//                                   fontSize: 15,
//                                   fontWeight: FontWeight.w800)),
//                         ],
//                       ),
//               ),
//             );
//           }),
//         ],
//       ),
//     );
//   }

//   // ── Lock / Unlock Card (top of Commands tab) ──────────────────
//   Widget _lockUnlockCard() {
//     return _card(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           _sectionTitle("Device Control"),
//           const SizedBox(height: 14),
//           Row(
//             children: [
//               Expanded(child: _unlockBtn()),
//               const SizedBox(width: 12),
//               Expanded(child: _lockBtn()),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   // ── Social Media Card — NO icon bubbles, just header + switch ─
//   Widget _socialMediaCard({
//     required bool value,
//     required bool isLoading,
//     required ValueChanged<bool>? onChanged,
//   }) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: _kCard,
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: _kCardBorder, width: 1),
//         boxShadow: [
//           BoxShadow(
//               color: _kBlue.withOpacity(0.07),
//               blurRadius: 12,
//               offset: const Offset(0, 4))
//         ],
//       ),
//       child: Row(
//         children: [
//           Container(
//             padding: const EdgeInsets.all(8),
//             decoration: BoxDecoration(
//               color: _kBg,
//               borderRadius: BorderRadius.circular(10),
//               border: Border.all(color: _kCardBorder),
//             ),
//             child: const Icon(Icons.public_outlined,
//                 color: _kBlueDark, size: 16),
//           ),
//           const SizedBox(width: 10),
//           const Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text("Social Media",
//                     style: TextStyle(
//                         fontWeight: FontWeight.w800,
//                         fontSize: 14,
//                         color: _kText)),
//                 SizedBox(height: 2),
//                 Text("Block / Unblock all social apps",
//                     style: TextStyle(fontSize: 11, color: _kMuted)),
//               ],
//             ),
//           ),
//           isLoading
//               ? const SizedBox(
//                   height: 28,
//                   width: 28,
//                   child: CircularProgressIndicator(
//                       strokeWidth: 2, color: _kBlueDark))
//               : Transform.scale(
//                   scale: 0.85,
//                   child: Switch(
//                     value: value,
//                     onChanged: onChanged,
//                     activeTrackColor: _kOrangeBlue,
//                     activeColor: _kText,
//                   ),
//                 ),
//         ],
//       ),
//     );
//   }

//   // ── Toggle Command Card — icon floats above top border ────────
//   Widget _toggleCommandCard({
//     required String title,
//     required String iconPath,
//     required bool value,
//     required bool loading,
//     required ValueChanged<bool> onChanged,
//     required bool isDisabled,
//   }) {
//     return Opacity(
//       opacity: isDisabled ? 0.5 : 1,
//       child: Stack(
//         clipBehavior: Clip.none,
//         children: [
//           // Card body
//           Container(
//             margin: const EdgeInsets.only(top: 18), // space for floating icon
//             padding: const EdgeInsets.fromLTRB(8, 20, 8, 8),
//             decoration: BoxDecoration(
//               color: _kCard,
//               borderRadius: BorderRadius.circular(14),
//               border: Border.all(color: _kCardBorder, width: 1),
//               boxShadow: [
//                 BoxShadow(
//                     color: _kBlue.withOpacity(0.05),
//                     blurRadius: 8,
//                     offset: const Offset(0, 3))
//               ],
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 const SizedBox(height: 4),
//                 Expanded(
//                   child: Center(
//                     child: Text(
//                       title,
//                       textAlign: TextAlign.center,
//                       maxLines: 2,
//                       overflow: TextOverflow.ellipsis,
//                       style: const TextStyle(
//                           fontSize: 10,
//                           fontWeight: FontWeight.w700,
//                           color: _kText),
//                     ),
//                   ),
//                 ),
//                 if (isDisabled)
//                   Container(
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 6, vertical: 2),
//                     decoration: BoxDecoration(
//                       color: _kRed.withOpacity(0.12),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: const Text("Soon",
//                         style: TextStyle(
//                             fontSize: 8,
//                             color: _kRed,
//                             fontWeight: FontWeight.w700)),
//                   )
//                 else if (loading)
//                   const SizedBox(
//                       height: 16,
//                       width: 16,
//                       child: CircularProgressIndicator(
//                           strokeWidth: 2, color: _kBlueDark))
//                 else
//                   Transform.scale(
//                     scale: 0.72,
//                     child: Switch(
//                       value: value,
//                       onChanged: isDisabled ? null : onChanged,
//                       activeTrackColor: _kOrangeBlue,
//                       activeColor: _kText,
//                     ),
//                   ),
//               ],
//             ),
//           ),

//           // Floating icon — on top border
//           Positioned(
//             top: 0,
//             left: 0,
//             right: 0,
//             child: Center(
//               child: Container(
//                 width: 36,
//                 height: 36,
//                 decoration: BoxDecoration(
//                   color: _kCard,
//                   shape: BoxShape.circle,
//                   border: Border.all(color: _kCardBorder, width: 1.5),
//                   boxShadow: [
//                     BoxShadow(
//                         color: _kBlue.withOpacity(0.15),
//                         blurRadius: 8)
//                   ],
//                 ),
//                 padding: const EdgeInsets.all(7),
//                 child: SvgPicture.asset(
//                   iconPath,
//                   fit: BoxFit.contain,
//                   placeholderBuilder: (_) =>
//                       const Icon(Icons.widgets, color: _kBlueDark, size: 18),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ── Action Command Card — icon floats above top border ────────
//   Widget _actionCommandCard({
//     required String title,
//     required String iconPath,
//     required VoidCallback onTap,
//   }) {
//     return Stack(
//       clipBehavior: Clip.none,
//       children: [
//         // Card body
//         GestureDetector(
//           onTap: onTap,
//           child: Container(
//             margin: const EdgeInsets.only(top: 18),
//             padding: const EdgeInsets.fromLTRB(8, 20, 8, 12),
//             decoration: BoxDecoration(
//               color: _kCard,
//               borderRadius: BorderRadius.circular(14),
//               border: Border.all(color: _kCardBorder, width: 1),
//               boxShadow: [
//                 BoxShadow(
//                     color: _kBlue.withOpacity(0.05),
//                     blurRadius: 8,
//                     offset: const Offset(0, 3))
//               ],
//             ),
//             child: Center(
//               child: Text(
//                 title,
//                 textAlign: TextAlign.center,
//                 maxLines: 2,
//                 overflow: TextOverflow.ellipsis,
//                 style: const TextStyle(
//                     fontSize: 10,
//                     fontWeight: FontWeight.w700,
//                     color: _kText),
//               ),
//             ),
//           ),
//         ),

//         // Floating icon
//         Positioned(
//           top: 0,
//           left: 0,
//           right: 0,
//           child: Center(
//             child: Container(
//               width: 36,
//               height: 36,
//               decoration: BoxDecoration(
//                 color: _kCard,
//                 shape: BoxShape.circle,
//                 border: Border.all(color: _kCardBorder, width: 1.5),
//                 boxShadow: [
//                   BoxShadow(
//                       color: _kBlue.withOpacity(0.15), blurRadius: 8)
//                 ],
//               ),
//               padding: const EdgeInsets.all(7),
//               child: SvgPicture.asset(iconPath, fit: BoxFit.contain),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _removeDeviceDialog() {
//     return Dialog(
//       backgroundColor: _kCard,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
//       child: Padding(
//         padding: const EdgeInsets.all(22),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Container(
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                   color: _kRed.withOpacity(0.12), shape: BoxShape.circle),
//               child: const Icon(Icons.delete_outline, color: _kRed, size: 30),
//             ),
//             const SizedBox(height: 16),
//             const Text("Remove Device?",
//                 style: TextStyle(
//                     fontSize: 24,
//                     fontWeight: FontWeight.w800,
//                     color: _kText)),
//             const SizedBox(height: 8),
//             const Text(
//               "This will permanently remove the device from the system.",
//               textAlign: TextAlign.center,
//               style: TextStyle(color: _kMuted, fontSize: 13, height: 1.5),
//             ),
//             const SizedBox(height: 22),
//             Row(
//               children: [
//                 Expanded(
//                   child: OutlinedButton(
//                     onPressed: () => Get.back(),
//                     style: OutlinedButton.styleFrom(
//                         padding: const EdgeInsets.symmetric(vertical: 13),
//                         side: const BorderSide(color: _kCardBorder),
//                         foregroundColor: _kText,
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(14))),
//                     child: const Text("Cancel",
//                         style: TextStyle(fontWeight: FontWeight.w700)),
//                   ),
//                 ),
//                 const SizedBox(width: 10),
//                 Expanded(
//                   child: ElevatedButton(
//                     onPressed: () {
//                       Get.back();
//                       onSpecialCommandTap("Remove Key");
//                     },
//                     style: ElevatedButton.styleFrom(
//                         backgroundColor: _kRed,
//                         padding: const EdgeInsets.symmetric(vertical: 13),
//                         elevation: 0,
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(14))),
//                     child: const Text("Remove",
//                         style: TextStyle(
//                             color: _kText, fontWeight: FontWeight.w800)),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ── EMI Tab — sirf _emiTableCard ─────────────────────────────
//   Widget _emiTab(BuildContext context) {
//     if (ctrl.isDetailsLoading.value) {
//       return const Center(
//           child: CircularProgressIndicator(color: _kBlueDark));
//     }
//     if (ctrl.customer.value == null) {
//       return Center(
//         child: TextButton(
//           onPressed: ctrl.fetchCustomerDetails,
//           child: const Text("Retry",
//               style: TextStyle(color: _kBlueDark)),
//         ),
//       );
//     }
//     return SingleChildScrollView(
//       padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
//       child: _emiTableCard(context),
//     );
//   }

//   Widget _emiTableCard(BuildContext context) {
//     return _card(
//       child: Obx(
//         () => Column(
//           children: [
//             _emiTableHeader(),
//             const Divider(color: _kCardBorder),
//             ...List.generate(ctrl.emis.length, (i) {
//               final e      = ctrl.emis[i];
//               final isPaid = e.status == CustomerDetailV2EmiStatus.paid;
//               return _emiTableRow(
//                   context, i, e.date, e.amount, e.status.label, isPaid);
//             }),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _emiTableHeader() {
//     const style = TextStyle(
//         fontSize: 11, fontWeight: FontWeight.w800, color: _kText);
//     return Row(
//       children: const [
//         Expanded(child: Text("Date",   style: style)),
//         Expanded(child: Text("Amount", style: style)),
//         Expanded(child: Text("Status", style: style)),
//         Expanded(child: Text("Action", style: style)),
//       ],
//     );
//   }

//   Widget _emiTableRow(BuildContext context, int index, String date,
//       String amount, String status, bool isPaid) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 9),
//       child: Row(
//         children: [
//           Expanded(
//               child: Text(date,
//                   style: const TextStyle(fontSize: 12, color: _kText))),
//           Expanded(
//               child: Text(amount,
//                   style: const TextStyle(fontSize: 12, color: _kText))),
//           Expanded(
//             child: Container(
//               padding:
//                   const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
//               decoration: BoxDecoration(
//                 color: isPaid
//                     ? _kGreen.withOpacity(0.12)
//                     : _kRed.withOpacity(0.12),
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: Text(
//                 status,
//                 style: TextStyle(
//                     color: isPaid ? _kGreen : _kRed,
//                     fontSize: 10,
//                     fontWeight: FontWeight.w700),
//               ),
//             ),
//           ),
//           Expanded(
//             child: ElevatedButton(
//               onPressed: () => ctrl.openChangeStatusSheet(context, index),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: _kOrangeBlue,
//                 padding: const EdgeInsets.symmetric(vertical: 6),
//                 elevation: 0,
//                 shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(14)),
//               ),
//               child: const Text("Action",
//                   style: TextStyle(
//                       color: _kText,
//                       fontSize: 10,
//                       fontWeight: FontWeight.w700)),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ── Lock / Unlock Buttons ────────────────────────────────────
//   Widget _unlockBtn() {
//     return Obx(() => OutlinedButton.icon(
//           onPressed: ctrl.isUnlocking.value ? null : ctrl.unlockNow,
//           icon: ctrl.isUnlocking.value
//               ? const SizedBox(
//                   height: 16, width: 16,
//                   child: CircularProgressIndicator(
//                       strokeWidth: 2, color: _kGreen))
//               : const Icon(Icons.lock_open_outlined,
//                   color: _kGreen, size: 19),
//           label: Text(
//             ctrl.isUnlocking.value ? "Unlocking..." : "Unlock",
//             style: const TextStyle(
//                 color: _kGreen,
//                 fontWeight: FontWeight.w800,
//                 fontSize: 13),
//           ),
//           style: OutlinedButton.styleFrom(
//             backgroundColor: _kGreen.withOpacity(0.1),
//             side: const BorderSide(color: _kGreen, width: 1.2),
//             shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(35)),
//             padding: const EdgeInsets.symmetric(vertical: 14),
//           ),
//         ));
//   }

//   Widget _lockBtn() {
//     return Obx(() => ElevatedButton.icon(
//           onPressed: ctrl.isLocking.value ? null : ctrl.lockNow,
//           icon: ctrl.isLocking.value
//               ? const SizedBox(
//                   height: 16, width: 16,
//                   child: CircularProgressIndicator(
//                       color: _kText, strokeWidth: 2))
//               : const Icon(Icons.lock_outlined, color: _kText, size: 19),
//           label: Text(
//             ctrl.isLocking.value ? "Locking..." : "Lock",
//             style: const TextStyle(
//                 color: _kText, fontWeight: FontWeight.w800, fontSize: 13),
//           ),
//           style: ElevatedButton.styleFrom(
//             backgroundColor: _kRed,
//             elevation: 0,
//             shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(35)),
//             padding: const EdgeInsets.symmetric(vertical: 14),
//           ),
//         ));
//   }

//   // ── Dialogs ───────────────────────────────────────────────────
//   Widget _confirmDialog({
//     required IconData icon,
//     required String title,
//     required String message,
//     required String confirmLabel,
//   }) {
//     return Dialog(
//       backgroundColor: _kCard,
//       insetPadding: const EdgeInsets.symmetric(horizontal: 14),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
//       child: Padding(
//         padding: const EdgeInsets.all(22),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Container(
//               padding: const EdgeInsets.all(14),
//               decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: _kOrangeBlue.withOpacity(0.12)),
//               child: Icon(icon, color: _kBlueDark, size: 35),
//             ),
//             const SizedBox(height: 14),
//             Text(title,
//                 style: const TextStyle(
//                     fontSize: 22,
//                     fontWeight: FontWeight.w800,
//                     color: _kText)),
//             const SizedBox(height: 8),
//             Text(message,
//                 textAlign: TextAlign.center,
//                 style: const TextStyle(
//                     fontSize: 13, color: _kMuted, height: 1.5)),
//             const SizedBox(height: 22),
//             Row(
//               children: [
//                 Expanded(
//                   child: OutlinedButton(
//                     onPressed: () => Get.back(result: false),
//                     style: OutlinedButton.styleFrom(
//                       padding: const EdgeInsets.symmetric(vertical: 13),
//                       side: const BorderSide(color: _kCardBorder),
//                       foregroundColor: _kText,
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(14)),
//                     ),
//                     child: const Text("Cancel",
//                         style: TextStyle(fontWeight: FontWeight.w700)),
//                   ),
//                 ),
//                 const SizedBox(width: 10),
//                 Expanded(
//                   child: ElevatedButton(
//                     onPressed: () => Get.back(result: true),
//                     style: ElevatedButton.styleFrom(
//                       padding: const EdgeInsets.symmetric(vertical: 13),
//                       backgroundColor: _kOrangeBlue,
//                       elevation: 0,
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(14)),
//                     ),
//                     child: Text(confirmLabel,
//                         style: const TextStyle(
//                             color: _kText, fontWeight: FontWeight.w800)),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Future<void> onSpecialCommandTap(String title) async {
//     if (title == 'Location') { showLocationPopup(); return; }
//     if (title == 'Mobile No') {
//       if (ctrl.actualDeviceId.isEmpty) {
//         Get.snackbar("Error", "Device ID missing"); return;
//       }
//       if (Get.isDialogOpen ?? false) Get.back();
//       showMobileNumberPopup(simNumbers: [], isLoading: true);
//       List<String> numbers = [];
//       try { numbers = await ctrl.fetchSimNumbers(); } catch (e) { debugPrint("❌ $e"); }
//       if (Get.isDialogOpen ?? false) Get.back();
//       showMobileNumberPopup(simNumbers: numbers, isLoading: false);
//       return;
//     }
//     if (title == 'Offline Lock') {
//       ctrl.handleOfflineCommand(true);
//       showOfflineNumberDialog(isLock: true);
//       return;
//     }
//     if (title == 'Offline Unlock') {
//       ctrl.handleOfflineCommand(false);
//       showOfflineNumberDialog(isLock: false);
//       return;
//     }
//     if (title == 'Remove Key') { await ctrl.sendRemoveKeyCommand(); return; }
//   }

//   void showSchedulerDialog() {
//     DateTime? selectedDate;
//     TimeOfDay? selectedTime;
//     bool isLoading = false;
//     Get.dialog(Dialog(
//       insetPadding: const EdgeInsets.symmetric(horizontal: 28),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
//       child: StatefulBuilder(builder: (context, setState) {
//         return Container(
//           padding: const EdgeInsets.all(22),
//           decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(24), color: _kCard),
//           child: Column(mainAxisSize: MainAxisSize.min, children: [
//             Container(
//               padding: const EdgeInsets.all(14),
//               decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: _kOrangeBlue.withOpacity(.12)),
//               child: const Icon(Icons.lock_clock, color: _kBlueDark, size: 35),
//             ),
//             const SizedBox(height: 12),
//             const Text("Schedule Lock",
//                 style: TextStyle(
//                     fontSize: 22, fontWeight: FontWeight.w800, color: _kText)),
//             const SizedBox(height: 4),
//             const Text("Select date & time to lock device",
//                 style: TextStyle(color: _kMuted, fontSize: 12)),
//             const SizedBox(height: 14),
//             InkWell(
//               onTap: () async {
//                 final picked = await showDatePicker(
//                     context: context,
//                     initialDate: DateTime.now(),
//                     firstDate: DateTime.now(),
//                     lastDate: DateTime(2100));
//                 if (picked != null) setState(() => selectedDate = picked);
//               },
//               child: _pickerBox(
//                   icon: Icons.calendar_today,
//                   text: selectedDate == null
//                       ? "Select Date"
//                       : DateFormat("dd MMM yyyy").format(selectedDate!)),
//             ),
//             const SizedBox(height: 10),
//             InkWell(
//               onTap: () async {
//                 final picked = await showTimePicker(
//                     context: context, initialTime: TimeOfDay.now());
//                 if (picked != null) setState(() => selectedTime = picked);
//               },
//               child: _pickerBox(
//                   icon: Icons.access_time,
//                   text: selectedTime == null
//                       ? "Select Time"
//                       : selectedTime!.format(context)),
//             ),
//             const SizedBox(height: 22),
//             Row(children: [
//               Expanded(
//                 child: OutlinedButton(
//                   onPressed: isLoading ? null : () => Get.back(),
//                   style: OutlinedButton.styleFrom(
//                       padding: const EdgeInsets.symmetric(vertical: 13),
//                       side: const BorderSide(color: _kCardBorder),
//                       foregroundColor: _kText,
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(14))),
//                   child: const Text("Cancel",
//                       style: TextStyle(fontWeight: FontWeight.w700)),
//                 ),
//               ),
//               const SizedBox(width: 10),
//               Expanded(
//                 child: ElevatedButton(
//                   onPressed: isLoading
//                       ? null
//                       : () async {
//                           if (selectedDate == null || selectedTime == null) {
//                             Get.snackbar("Error", "Select date & time");
//                             return;
//                           }
//                           setState(() => isLoading = true);
//                           final dt = DateTime(
//                               selectedDate!.year, selectedDate!.month,
//                               selectedDate!.day, selectedTime!.hour,
//                               selectedTime!.minute);
//                           final formatted =
//                               DateFormat("yyyy-MM-ddTHH:mm:ss").format(dt);
//                           await ctrl.scheduleLockApi(formatted);
//                           setState(() => isLoading = false);
//                         },
//                   style: ElevatedButton.styleFrom(
//                       backgroundColor: _kOrangeBlue,
//                       elevation: 0,
//                       padding: const EdgeInsets.symmetric(vertical: 13),
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(14))),
//                   child: isLoading
//                       ? const SizedBox(
//                           height: 16, width: 16,
//                           child: CircularProgressIndicator(
//                               color: _kText, strokeWidth: 2))
//                       : const Text("Schedule",
//                           style: TextStyle(
//                               color: _kText, fontWeight: FontWeight.w800)),
//                 ),
//               ),
//             ]),
//           ]),
//         );
//       }),
//     ));
//   }

//   Widget _pickerBox({required IconData icon, required String text}) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
//       decoration: BoxDecoration(
//         color: _kBg,
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: _kCardBorder),
//       ),
//       child: Row(children: [
//         Icon(icon, size: 28, color: _kBlueDark),
//         const SizedBox(width: 10),
//         Text(text, style: const TextStyle(fontSize: 13, color: _kText)),
//       ]),
//     );
//   }

//   void showOfflineNumberDialog({required bool isLock}) {
//     final ctrl = Get.find<CustomerDetailV2Controller>();
//     TextEditingController numberCtrl = TextEditingController();
//     List<String> simNumbers = [];
//     bool isLoading = true;
//     bool isSending = false;
//     bool isFetched = false;
//     Get.dialog(Dialog(
//       insetPadding: const EdgeInsets.symmetric(horizontal: 14),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
//       child: StatefulBuilder(builder: (context, setState) {
//         if (isLoading && !isFetched) {
//           isFetched = true;
//           ctrl.fetchSimNumbers().then((list) {
//             simNumbers = list;
//             isLoading = false;
//             if (simNumbers.isNotEmpty) numberCtrl.text = simNumbers.first;
//             setState(() {});
//           });
//         }
//         return Container(
//           padding: const EdgeInsets.all(22),
//           decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(24), color: _kCard),
//           child: Column(mainAxisSize: MainAxisSize.min, children: [
//             Container(
//               padding: const EdgeInsets.all(14),
//               decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: _kOrangeBlue.withOpacity(.12)),
//               child: Icon(isLock ? Icons.lock : Icons.lock_open,
//                   color: _kBlueDark, size: 35),
//             ),
//             const SizedBox(height: 14),
//             Text(isLock ? "Offline Lock" : "Offline Unlock",
//                 style: const TextStyle(
//                     fontSize: 22, fontWeight: FontWeight.w800, color: _kText)),
//             const SizedBox(height: 28),
//             if (isLoading)
//               const CircularProgressIndicator(color: _kBlueDark)
//             else if (simNumbers.isNotEmpty)
//               Container(
//                 padding: const EdgeInsets.all(14),
//                 decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(14),
//                     border: Border.all(color: _kCardBorder),
//                     color: _kBg),
//                 child: Row(children: [
//                   const Icon(Icons.phone, color: _kBlueDark),
//                   const SizedBox(width: 10),
//                   Expanded(
//                       child: Text(numberCtrl.text,
//                           style: const TextStyle(
//                               fontSize: 14,
//                               fontWeight: FontWeight.w700,
//                               color: _kText))),
//                 ]),
//               )
//             else
//               TextField(
//                 controller: numberCtrl,
//                 keyboardType: TextInputType.number,
//                 maxLength: 10,
//                 style: const TextStyle(color: _kText),
//                 inputFormatters: [FilteringTextInputFormatter.digitsOnly],
//                 decoration: InputDecoration(
//                   hintText: "Enter mobile number",
//                   hintStyle: const TextStyle(color: _kMuted),
//                   counterText: "",
//                   filled: true,
//                   fillColor: _kBg,
//                   prefixIcon: const Icon(Icons.phone, color: _kBlueDark),
//                   border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(14),
//                       borderSide: const BorderSide(color: _kCardBorder)),
//                   enabledBorder: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(14),
//                       borderSide: const BorderSide(color: _kCardBorder)),
//                   focusedBorder: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(14),
//                       borderSide: const BorderSide(color: _kBlue)),
//                 ),
//               ),
//             const SizedBox(height: 14),
//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton(
//                 onPressed: isSending
//                     ? null
//                     : () async {
//                         final number = numberCtrl.text.trim();
//                         if (number.isEmpty || number.length < 10) {
//                           Get.snackbar("Error", "Enter valid number");
//                           return;
//                         }
//                         final confirm = await Get.dialog<bool>(
//                           _confirmDialog(
//                             icon: isLock ? Icons.lock : Icons.lock_open,
//                             title: "Confirmation",
//                             message: isLock
//                                 ? "Send offline lock to $number?"
//                                 : "Send offline unlock to $number?",
//                             confirmLabel: "Yes",
//                           ),
//                         );
//                         if (confirm != true) return;
//                         setState(() => isSending = true);
//                         await ctrl.sendOfflineCommandApi(
//                             number: number, isLock: isLock);
//                         if (Get.isDialogOpen == true) {
//                           Navigator.of(Get.overlayContext!).pop();
//                         }
//                         Get.closeAllSnackbars();
//                         Get.rawSnackbar(
//                           message: isLock
//                               ? "Offline Lock sent"
//                               : "Offline Unlock sent",
//                           snackPosition: SnackPosition.BOTTOM,
//                           backgroundColor: _kGreen,
//                         );
//                         setState(() => isSending = false);
//                       },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: _kOrangeBlue,
//                   elevation: 0,
//                   padding: const EdgeInsets.symmetric(vertical: 14),
//                   shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(14)),
//                 ),
//                 child: isSending
//                     ? const SizedBox(
//                         height: 28, width: 28,
//                         child: CircularProgressIndicator(
//                             color: _kText, strokeWidth: 2))
//                     : const Text("Send Command",
//                         style: TextStyle(
//                             color: _kText, fontWeight: FontWeight.w800)),
//               ),
//             ),
//           ]),
//         );
//       }),
//     ));
//   }

//   void showMobileNumberPopup(
//       {required List<String> simNumbers, bool isLoading = false}) {
//     Get.dialog(
//       Dialog(
//         backgroundColor: _kCard,
//         shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(22)),
//         child: Padding(
//           padding: const EdgeInsets.all(14),
//           child: Column(mainAxisSize: MainAxisSize.min, children: [
//             if (isLoading) ...[
//               const SizedBox(height: 10),
//               const CircularProgressIndicator(color: _kBlueDark),
//               const SizedBox(height: 14),
//               const Text("Fetching SIM numbers...",
//                   textAlign: TextAlign.center,
//                   style: TextStyle(color: _kMuted)),
//             ] else ...[
//               if (simNumbers.isEmpty) ...[
//                 const Icon(Icons.sim_card_alert_outlined,
//                     size: 40, color: _kMuted),
//                 const SizedBox(height: 8),
//                 _simInfoRow("SIM Number", "Not available"),
//               ] else
//                 ...simNumbers.asMap().entries.map((e) => Padding(
//                       padding: const EdgeInsets.only(bottom: 8),
//                       child: _simInfoRow("SIM ${e.key + 1}", e.value),
//                     )),
//             ],
//             const SizedBox(height: 16),
//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton(
//                 onPressed: () {
//                   if (Get.isDialogOpen ?? false) Get.back();
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: _kOrangeBlue,
//                   elevation: 0,
//                   padding: const EdgeInsets.symmetric(vertical: 13),
//                   shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(30)),
//                 ),
//                 child: const Text("Dismiss",
//                     style: TextStyle(
//                         color: _kText, fontWeight: FontWeight.w800)),
//               ),
//             ),
//           ]),
//         ),
//       ),
//       barrierDismissible: false,
//     );
//   }

//   Widget _simInfoRow(String label, String value) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: _kCardBorder, width: 1.2),
//         color: _kBg,
//       ),
//       child: Row(children: [
//         Expanded(
//           child: Text("$label  :",
//               style: const TextStyle(
//                   fontSize: 13, color: _kMuted, fontWeight: FontWeight.w500)),
//         ),
//         Text(value,
//             style: const TextStyle(
//                 fontSize: 14, fontWeight: FontWeight.w800, color: _kText)),
//       ]),
//     );
//   }

//   Future<void> showLocationPopup() async {
//     await ctrl.getLocationCommand();
//     await ctrl.fetchDeviceLocation();
//     ctrl.startAutoLocationRefresh(intervalMinutes: 5);
//     Get.dialog(Dialog(
//       backgroundColor: Colors.transparent,
//       insetPadding: const EdgeInsets.symmetric(horizontal: 14),
//       child: Obx(() => Container(
//             padding: const EdgeInsets.all(28),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(35),
//               color: _kCard,
//               border: Border.all(color: _kCardBorder),
//             ),
//             child: Column(mainAxisSize: MainAxisSize.min, children: [
//               Row(children: [
//                 InkWell(
//                   onTap: () {
//                     ctrl.stopAutoLocationRefresh();
//                     Get.back();
//                   },
//                   child: Container(
//                     padding: const EdgeInsets.all(8),
//                     decoration: BoxDecoration(
//                         color: _kBg,
//                         borderRadius: BorderRadius.circular(10),
//                         border: Border.all(color: _kCardBorder)),
//                     child: const Icon(Icons.close, color: _kBlueDark, size: 22),
//                   ),
//                 ),
//                 const Expanded(
//                   child: Text("Device Location",
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                           fontSize: 16, fontWeight: FontWeight.w800, color: _kText)),
//                 ),
//                 const SizedBox(width: 36),
//               ]),
//               const SizedBox(height: 16),
//               Container(
//                 padding: const EdgeInsets.all(14),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(16),
//                   color: _kBg,
//                   border: Border.all(color: _kCardBorder),
//                 ),
//                 child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                   Text(ctrl.lastUpdatedText.value,
//                       style: const TextStyle(color: _kMuted, fontSize: 11)),
//                   const SizedBox(height: 8),
//                   Row(children: [
//                     const Icon(Icons.location_on, color: _kBlueDark, size: 38),
//                     const SizedBox(width: 6),
//                     Expanded(
//                         child: Text(ctrl.deviceAddress.value,
//                             style: const TextStyle(
//                                 fontSize: 13, color: _kText))),
//                   ]),
//                   const SizedBox(height: 8),
//                   Row(children: [
//                     Container(
//                         width: 8,
//                         height: 8,
//                         decoration: const BoxDecoration(
//                             color: _kGreen, shape: BoxShape.circle)),
//                     const SizedBox(width: 6),
//                     const Text("Live Tracking ON",
//                         style: TextStyle(
//                             fontSize: 12,
//                             fontWeight: FontWeight.w700,
//                             color: _kGreen)),
//                   ]),
//                   if (ctrl.isLocationLoading.value)
//                     const Padding(
//                         padding: EdgeInsets.only(top: 10),
//                         child: Center(
//                             child: CircularProgressIndicator(
//                                 color: _kBlueDark))),
//                   const SizedBox(height: 10),
//                   SizedBox(
//                     width: double.infinity,
//                     child: ElevatedButton.icon(
//                       icon: const Icon(Icons.map_outlined,
//                           size: 20, color: _kText),
//                       label: const Text("View on Map",
//                           style: TextStyle(color: _kText)),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: _kOrangeBlue,
//                         elevation: 0,
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(35)),
//                       ),
//                       onPressed: () =>
//                           openMap(ctrl.latitude.value, ctrl.longitude.value),
//                     ),
//                   ),
//                 ]),
//               ),
//               const SizedBox(height: 12),
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: () => ctrl.fetchDeviceLocation(),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: _kOrangeBlue,
//                     elevation: 0,
//                     padding: const EdgeInsets.symmetric(vertical: 13),
//                     shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(35)),
//                   ),
//                   child: const Text("Refresh Location",
//                       style: TextStyle(
//                           color: _kText, fontWeight: FontWeight.w800)),
//                 ),
//               ),
//               const SizedBox(height: 8),
//               SizedBox(
//                 width: double.infinity,
//                 child: OutlinedButton(
//                   onPressed: () {
//                     ctrl.stopAutoLocationRefresh();
//                     Get.back();
//                   },
//                   style: OutlinedButton.styleFrom(
//                     side: const BorderSide(color: _kCardBorder),
//                     foregroundColor: _kText,
//                     padding: const EdgeInsets.symmetric(vertical: 13),
//                     shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(35)),
//                   ),
//                   child: const Text("Cancel",
//                       style: TextStyle(
//                           color: _kMuted, fontWeight: FontWeight.w800)),
//                 ),
//               ),
//             ]),
//           )),
//     ));
//   }

//   void showAppUpdateDialog() {
//     final ctrl = Get.find<CustomerDetailV2Controller>();
//     Get.dialog(Dialog(
//       insetPadding: const EdgeInsets.symmetric(horizontal: 14),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
//       child: Container(
//         padding: const EdgeInsets.all(22),
//         decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(24), color: _kCard),
//         child: Column(mainAxisSize: MainAxisSize.min, children: [
//           Container(
//             padding: const EdgeInsets.all(14),
//             decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: _kOrangeBlue.withOpacity(.12)),
//             child: const Icon(Icons.system_update_outlined,
//                 color: _kBlueDark, size: 35),
//           ),
//           const SizedBox(height: 14),
//           const Text("Update App",
//               style: TextStyle(
//                   fontSize: 22, fontWeight: FontWeight.w800, color: _kText)),
//           const SizedBox(height: 8),
//           const Text(
//             "Are you sure you want to update the app on this device?",
//             textAlign: TextAlign.center,
//             style: TextStyle(fontSize: 13, color: _kMuted, height: 1.5),
//           ),
//           const SizedBox(height: 22),
//           Row(children: [
//             Expanded(
//               child: OutlinedButton(
//                 onPressed: () => Get.back(),
//                 style: OutlinedButton.styleFrom(
//                     padding: const EdgeInsets.symmetric(vertical: 13),
//                     side: const BorderSide(color: _kCardBorder),
//                     foregroundColor: _kText,
//                     shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(14))),
//                 child: const Text("Cancel",
//                     style: TextStyle(fontWeight: FontWeight.w700)),
//               ),
//             ),
//             const SizedBox(width: 10),
//             Expanded(
//               child: ElevatedButton(
//                 onPressed: () async {
//                   final deviceId = ctrl.actualDeviceId;
//                   if (deviceId.isEmpty) {
//                     Get.back();
//                     Get.snackbar("Error", "Device ID missing");
//                     return;
//                   }
//                   try {
//                     final req = DeviceCommandRequest(
//                         deviceId: deviceId, commandType: "UPDATE_APP");
//                     await ctrl.sendUpdateAppCommand(req);
//                     if (Get.isDialogOpen == true) {
//                       Navigator.of(Get.overlayContext!).pop();
//                     }
//                     Get.closeAllSnackbars();
//                     Get.rawSnackbar(
//                         message: "App update command sent",
//                         snackPosition: SnackPosition.BOTTOM,
//                         backgroundColor: _kGreen,
//                         margin: const EdgeInsets.all(12),
//                         borderRadius: 12,
//                         duration: const Duration(seconds: 2));
//                   } catch (e) {
//                     Get.back();
//                     Get.snackbar("Error", "Failed to send command");
//                   }
//                 },
//                 style: ElevatedButton.styleFrom(
//                     padding: const EdgeInsets.symmetric(vertical: 13),
//                     backgroundColor: _kOrangeBlue,
//                     elevation: 0,
//                     shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(14))),
//                 child: const Text("Update",
//                     style: TextStyle(
//                         color: _kText, fontWeight: FontWeight.w800)),
//               ),
//             ),
//           ]),
//         ]),
//       ),
//     ));
//   }

//   void _showFullImage(String imageUrl) {
//     Get.dialog(
//       Scaffold(
//         backgroundColor: Colors.black,
//         body: Stack(
//           children: [
//             Center(
//               child: Hero(
//                 tag: imageUrl,
//                 child: InteractiveViewer(
//                   minScale: 0.8,
//                   maxScale: 4,
//                   child: Image.network(imageUrl, fit: BoxFit.contain),
//                 ),
//               ),
//             ),
//             Positioned(
//               top: MediaQuery.of(Get.context!).padding.top + 10,
//               right: 16,
//               child: GestureDetector(
//                 onTap: () => Get.back(),
//                 child: Container(
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                     color: Colors.black.withOpacity(0.5),
//                     shape: BoxShape.circle,
//                   ),
//                   child: const Icon(Icons.close,
//                       color: Colors.white, size: 22),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//       barrierColor: Colors.black.withOpacity(0.95),
//       transitionDuration: const Duration(milliseconds: 300),
//       transitionCurve: Curves.easeInOut,
//     );
//   }

//   // ── Helpers ───────────────────────────────────────────────────
//   Widget _card({required Widget child}) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: _kCard,
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: _kCardBorder, width: 0.8),
//         boxShadow: [
//           BoxShadow(
//             color: _kBlue.withOpacity(0.06),
//             blurRadius: 12,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: child,
//     );
//   }

//   Widget _sectionTitle(String text) {
//     return Row(
//       children: [
//         Container(
//           width: 4,
//           height: 28,
//           decoration: BoxDecoration(
//               color: _kBlueDark,
//               borderRadius: BorderRadius.circular(4)),
//         ),
//         const SizedBox(width: 8),
//         Text(text,
//             style: const TextStyle(
//                 fontSize: 14, fontWeight: FontWeight.w800, color: _kText)),
//       ],
//     );
//   }

//   String fmtMoney(num v)        => "₹ ${v.toStringAsFixed(2)}";
//   String fmtDate(String v)      => (v.trim().isEmpty || v == "-") ? "-" : formatApiDate(v);
//   String fmtTenureMonths(int m) => m > 0 ? "$m Months" : "-";
//   String fmtPercent(double p) {
//     final val = (p <= 1) ? (p * 100) : p;
//     return "${val.round()}%";
//   }
// }



import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mobilefactory/app/constants/map_open_halper.dart';
import 'package:mobilefactory/app/utils/date_formate.dart';
import 'package:mobilefactory/model/device_command_model.dart';
import 'package:mobilefactory/modules/customer_listing/customer_details/customer_detail_v2_controller.dart';
import 'package:mobilefactory/modules/retailer/Add_new_key/new_key_controller.dart';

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
const _kRed        = Color(0xFFC63535);
// ─────────────────────────────────────────────────────────────

class CustomerDetailV2Page extends StatelessWidget {
  CustomerDetailV2Page({super.key});

  final CustomerDetailV2Controller ctrl =
      Get.find<CustomerDetailV2Controller>();
  final NewKeyController c = Get.find<NewKeyController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          _tabs(),
          Expanded(
            child: Obx(() {
              switch (ctrl.selectedTab.value) {
                case 1:
                  return _commandsTab();
                case 2:
                  return _emiTab(context);
                default:
                  return customerTab();
              }
            }),
          ),
        ],
      ),
      floatingActionButtonLocation:
          FloatingActionButtonLocation.centerDocked,
      floatingActionButton: const SizedBox.shrink(),
    );
  }

  // ── AppBar ────────────────────────────────────────────────────
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: _kCard,
      elevation: 0,
      leading: GestureDetector(
        onTap: () => Get.back(),
        child: Container(
          margin: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: _kBg,
            shape: BoxShape.circle,
            border: Border.all(color: _kCardBorder),
          ),
          child: const Icon(Icons.arrow_back_ios_new,
              color: _kText, size: 20),
        ),
      ),
      title: const Text(
        "Customer Details",
        style: TextStyle(
            color: _kText, fontWeight: FontWeight.w800, fontSize: 16),
      ),
      centerTitle: true,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(color: _kCardBorder, height: 1),
      ),
    );
  }

  // ── Tabs ──────────────────────────────────────────────────────
  Widget _tabs() {
    final labels = ['Customer', 'Commands'];//remove EMI
    return Container(
      color: _kCard,
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
      child: Obx(
        () => Row(
          children: List.generate(labels.length, (i) {
            final active = ctrl.selectedTab.value == i;
            return Expanded(
              child: GestureDetector(
                onTap: () => ctrl.selectedTab.value = i,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 214),
                  margin: EdgeInsets.only(right: i < 2 ? 8 : 0),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: active ? _kOrangeBlue : _kBg,
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: active ? _kOrangeBlue : _kCardBorder,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      labels[i],
                      style: TextStyle(
                        color: active ? _kText : _kMuted,
                        fontWeight: FontWeight.w800,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  // ── Customer Tab — NO lock/unlock buttons ─────────────────────
  Widget customerTab() {
    return Obx(() {
      if (ctrl.isDetailsLoading.value) {
        return const Center(
            child: CircularProgressIndicator(color: _kBlueDark));
      }
      if (ctrl.customer.value == null) {
        return Center(
          child: TextButton(
            onPressed: ctrl.fetchCustomerDetails,
            child: const Text("Retry",
                style: TextStyle(color: _kBlueDark)),
          ),
        );
      }
      return SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        child: Column(
          children: [
            _profileCard(),
            const SizedBox(height: 14),
            _deviceInfoCard(),
            const SizedBox(height: 14),
            _documentsCard(),   // 4 docs: Aadhaar Front, Aadhaar Back, Front ID, Back ID
          ],
        ),
      );
    });
  }

  // ── Profile Card ──────────────────────────────────────────────
  Widget _profileCard() {
    final imageUrl = (ctrl.productImage ?? '').trim();
    final hasImage = imageUrl.isNotEmpty;

    return _card(
      child: Row(
        children: [
          GestureDetector(
            onTap: hasImage ? () => _showFullImage(imageUrl) : null,
            child: Hero(
              tag: imageUrl.isEmpty ? 'avatar' : imageUrl,
              child: Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: _kCardBorder, width: 2.5),
                  color: _kBg,
                ),
                child: ClipOval(
                  child: hasImage
                      ? Image.network(imageUrl, fit: BoxFit.cover)
                      : const Icon(Icons.person,
                          size: 30, color: Colors.white),
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ctrl.customerName,
                  style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: _kText),
                ),
                const SizedBox(height: 4),
                Text(
                  ctrl.customerPhone,
                  style: const TextStyle(fontSize: 12, color: _kMuted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Device Info Card ──────────────────────────────────────────
  Widget _deviceInfoCard() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle("Device Info"),
          const SizedBox(height: 12),
          _modernTile(
              icon: Icons.sim_card_outlined,
              label: "SIM 1",
              value: ctrl.customerPhone),
          _modernTile(
              icon: Icons.qr_code_outlined,
              label: "IMEI 1",
              value: ctrl.imei1),
          _modernTile(
              icon: Icons.qr_code_2_outlined,
              label: "IMEI 2",
              value: ctrl.imei2),
          _modernTile(
              icon: Icons.phone_android_outlined,
              label: "Brand / Model",
              value: ctrl.brandModel,
              isLast: true),
        ],
      ),
    );
  }

  Widget _modernTile({
    required IconData icon,
    required String label,
    required String value,
    bool isLast = false,
  }) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.07),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: _kCardBorder),
                ),
                child: Icon(icon, color: Colors.white, size: 16),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label,
                        style:
                            const TextStyle(fontSize: 11, color: Color(0xFF8AAFD4))),
                    const SizedBox(height: 2),
                    Text(value,
                        style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: _kText)),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (!isLast)
          const Divider(color: _kCardBorder, height: 1),
      ],
    );
  }

  // ── Documents Card — 4 docs in 1x4 row ───────────────────────
  // Original 2: Signature + Agreement
  // New 2 added: Aadhaar Front + Aadhaar Back
  Widget _documentsCard() {
    final aadhaarFront = ctrl.customer.value?.aadhaarFront ?? "";
    final aadhaarBack  = ctrl.customer.value?.aadhaarBack  ?? "";
    final signature    = ctrl.customer.value?.signature    ?? "";

    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle("Documents"),
          const SizedBox(height: 14),
          Row(
            children: [
              // Original 1: Signature
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: _docChip(
                    title: "Signature",
                    url: signature,
                    icon: Icons.draw_outlined,
                    isDownload: false,
                  ),
                ),
              ),
              // Original 2: Agreement
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: _docChip(
                    title: "Agreement",
                    url: "local",
                    icon: Icons.picture_as_pdf_outlined,
                    isDownload: true,
                  ),
                ),
              ),
              // New 3: Aadhaar Front
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: _docChip(
                    title: "Aadhaar\nFront",
                    url: aadhaarFront,
                    icon: Icons.credit_card_outlined,
                    isDownload: false,
                  ),
                ),
              ),
              // New 4: Aadhaar Back
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: _docChip(
                    title: "Aadhaar\nBack",
                    url: aadhaarBack,
                    icon: Icons.credit_card_outlined,
                    isDownload: false,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _docChip({
    required String title,
    required String url,
    required IconData icon,
    bool isDownload = false,
  }) {
    return InkWell(
      onTap: () {
        if (url == "local") {
          ctrl.generateAgreementFromCustomerDetail();
        } else if (url.isNotEmpty) {
          ctrl.viewDoc(url);
        }
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.07),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: _kCardBorder, width: 1),
        ),
        child: Column(
          children: [
            Icon(icon, size: 22, color: Colors.white),
            const SizedBox(height: 6),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                  color: _kText,
                  height: 1.3),
            ),
            const SizedBox(height: 3),
            Text(
              isDownload ? "Download" : "View",
              style: const TextStyle(fontSize: 8, color: Color(0xFF8AAFD4)),
            ),
          ],
        ),
      ),
    );
  }

  // ── Commands Tab ──────────────────────────────────────────────
  // Order: Lock/Unlock → Social Media (no icons) → Command Grid → Remove
  Widget _commandsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 114),
      child: Column(
        children: [

          // 1. Lock / Unlock buttons (moved from Customer tab)
          _lockUnlockCard(),
          const SizedBox(height: 16),

          // 2. Social Media card (NO icon bubbles, just switch)
          // Obx(() {
          //   final loading = ctrl.isCommandLoading("Social Media");
          //   return _socialMediaCard(
          //     value: ctrl.commands["Social Media"]!.value,
          //     isLoading: loading,
          //     onChanged: loading
          //         ? null
          //         : (v) => ctrl.onCommandToggle("Social Media", v),
          //   );
          // }),
          const SizedBox(height: 16),

          // 3. Command Grid (Lock Device replaced by Social Media cards)
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: ctrl.orderedCommands.length,
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 0.9,   // chhota card
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemBuilder: (_, i) {
              final title = ctrl.orderedCommands[i];
              if (ctrl.specialCommands.contains(title)) {
                return _actionCommandCard(
                  title: title,
                  iconPath: ctrl.iconFor(title),
                  applyWhiteIcon: title != 'Location',
                  onTap: () => onSpecialCommandTap(title),
                );
              }
              final internalKey =
                  ctrl.displayToInternalCommand[title] ??  title.replaceAll(" ", "_").toUpperCase();
              return Obx(() {
                final command = ctrl.commands[internalKey];
                final isComingSoon =
                    ctrl.comingSoonCommands.contains(title);
                  print("KEY: $internalKey | VALUE: ${command?.value}");
                return _toggleCommandCard(
                  title: title,
                  iconPath: ctrl.iconFor(internalKey),
                  
                  value: command?.value ?? false,
                  loading: ctrl.isCommandLoading(internalKey),
                  onChanged: isComingSoon
                      ? (_) {}
                      : (v) async {
                          if (internalKey == "Lock Device" ||
                              internalKey == "ACTIVE_RESTRICTION") {
                            final confirm = await Get.dialog<bool>(
                              _confirmDialog(
                                icon: internalKey == "Lock Device"
                                    ? (v ? Icons.lock : Icons.lock_open)
                                    : Icons.security,
                                title: "Confirmation",
                                message: internalKey == "Lock Device"
                                    ? (v
                                        ? "Are you sure you want to lock this device?"
                                        : "Are you sure you want to unlock this device?")
                                    : (v
                                        ? "Enable active restriction?"
                                        : "Disable active restriction?"),
                                confirmLabel: internalKey == "Lock Device"
                                    ? (v ? "Lock" : "Unlock")
                                    : (v ? "Enable" : "Disable"),
                              ),
                            );
                            if (confirm != true) return;
                          }
                          ctrl.onCommandToggle(internalKey, v);
                       
                        },
                  isDisabled: isComingSoon,
                );
              });
            },
          ),
          const SizedBox(height: 100),

          // 4. Remove Device
          Obx(() {
            final loading = ctrl.isCommandLoading("Remove Key");
            return GestureDetector(
              onTap: loading ? null : () => Get.dialog(_removeDeviceDialog()),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: _kRed,
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: loading
                    ? const SizedBox(
                        height: 14,
                        width: 14,
                        child: CircularProgressIndicator(
                            color: _kText, strokeWidth: 2))
                    : Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.delete_outline, color: _kText, size: 16),
                          SizedBox(width: 8),
                          Text("Remove Device",
                              style: TextStyle(
                                  color: _kText,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800)),
                        ],
                      ),
              ),
            );
          }),
        ],
      ),
    );
  }

  // ── Lock / Unlock Card (top of Commands tab) ──────────────────
  Widget _lockUnlockCard() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle("Device Control"),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(child: _unlockBtn()),
              const SizedBox(width: 12),
              Expanded(child: _lockBtn()),
            ],
          ),
        ],
      ),
    );
  }

  // ── Social Media Card — NO icon bubbles, just header + switch ─
  Widget _socialMediaCard({
    required bool value,
    required bool isLoading,
    required ValueChanged<bool>? onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _kCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _kCardBorder, width: 1),
        boxShadow: [
          BoxShadow(
              color: _kBlue.withOpacity(0.07),
              blurRadius: 12,
              offset: const Offset(0, 4))
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: _kBg,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: _kCardBorder),
            ),
            child: const Icon(Icons.public_outlined,
                color: _kBlueDark, size: 16),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Social Media",
                    style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 14,
                        color: _kText)),
                SizedBox(height: 2),
                Text("Block / Unblock all social apps",
                    style: TextStyle(fontSize: 11, color: _kMuted)),
              ],
            ),
          ),
          isLoading
              ? const SizedBox(
                  height: 28,
                  width: 28,
                  child: CircularProgressIndicator(
                      strokeWidth: 2, color: _kBlueDark))
              : Transform.scale(
                  scale: 0.85,
                  child: Switch(
                    value: value,
                    onChanged: onChanged,
                    activeTrackColor: _kOrangeBlue,
                    activeColor: _kText,
                  ),
                ),
        ],
      ),
    );
  }

  // ── Toggle Command Card — icon floats above top border ────────
  Widget _toggleCommandCard({
    required String title,
    required String iconPath,
    required bool value,
    required bool loading,
    required ValueChanged<bool> onChanged,
    required bool isDisabled,
  }) {
    return Opacity(
      opacity: isDisabled ? 0.5 : 1,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Card body
          Container(
            margin: const EdgeInsets.only(top: 18), // space for floating icon
            padding: const EdgeInsets.fromLTRB(8, 20, 8, 8),
            decoration: BoxDecoration(
              color: _kCard,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: _kCardBorder, width: 1),
              boxShadow: [
                BoxShadow(
                    color: _kBlue.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 3))
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 4),
                Expanded(
                  child: Center(
                    child: Text(
                      title,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: _kText),
                    ),
                  ),
                ),
                if (isDisabled)
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: _kRed.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text("Soon",
                        style: TextStyle(
                            fontSize: 8,
                            color: _kRed,
                            fontWeight: FontWeight.w700)),
                  )
                else if (loading)
                  const SizedBox(
                      height: 16,
                      width: 16,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: _kBlueDark))
                else
                  Transform.scale(
                    scale: 0.72,
                    child: Switch(
                      value: value,
                      onChanged: isDisabled ? null : onChanged,
                      activeTrackColor: _kOrangeBlue,
                      activeColor: _kText,
                    ),
                  ),
              ],
            ),
          ),

          // Floating icon — on top border
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: _kCard,
                  shape: BoxShape.circle,
                  border: Border.all(color: _kCardBorder, width: 1.5),
                  boxShadow: [
                    BoxShadow(
                        color: _kBlue.withOpacity(0.15),
                        blurRadius: 8)
                  ],
                ),
                padding: const EdgeInsets.all(7),
                child: SvgPicture.asset(
                  iconPath,
                  fit: BoxFit.contain,
                  colorFilter: const ColorFilter.mode(
                      Colors.white, BlendMode.srcIn),
                  placeholderBuilder: (_) =>
                      const Icon(Icons.widgets, color: Colors.white, size: 18),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Action Command Card — icon floats above top border ────────
  Widget _actionCommandCard({
    required String title,
    required String iconPath,
    required VoidCallback onTap,
    bool applyWhiteIcon = true,
  }) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Card body
        GestureDetector(
          onTap: onTap,
          child: Container(
            margin: const EdgeInsets.only(top: 18),
            padding: const EdgeInsets.fromLTRB(8, 20, 8, 12),
            decoration: BoxDecoration(
              color: _kCard,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: _kCardBorder, width: 1),
              boxShadow: [
                BoxShadow(
                    color: _kBlue.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 3))
              ],
            ),
            child: Center(
              child: Text(
                title,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: _kText),
              ),
            ),
          ),
        ),

        // Floating icon
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: Center(
            child: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: _kCard,
                shape: BoxShape.circle,
                border: Border.all(color: _kCardBorder, width: 1.5),
                boxShadow: [
                  BoxShadow(
                      color: _kBlue.withOpacity(0.15), blurRadius: 8)
                ],
              ),
              padding: const EdgeInsets.all(7),
              child: SvgPicture.asset(
                iconPath,
                fit: BoxFit.contain,
                colorFilter: applyWhiteIcon
                    ? const ColorFilter.mode(Colors.white, BlendMode.srcIn)
                    : null,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _removeDeviceDialog() {
    return Dialog(
      backgroundColor: _kCard,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: _kRed.withOpacity(0.12), shape: BoxShape.circle),
              child: const Icon(Icons.delete_outline, color: _kRed, size: 30),
            ),
            // const SizedBox(height: 16),

            const Spacer(), 
            const Text("Remove Device?",
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: _kText)),
            const SizedBox(height: 8),
            const Text(
              "This will permanently remove the device from the system.",
              textAlign: TextAlign.center,
              style: TextStyle(color: _kMuted, fontSize: 13, height: 1.5),
            ),
            const SizedBox(height: 22),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Get.back(),
                    style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        side: const BorderSide(color: _kCardBorder),
                        foregroundColor: _kText,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14))),
                    child: const Text("Cancel",
                        style: TextStyle(fontWeight: FontWeight.w700)),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Get.back();
                      onSpecialCommandTap("Remove Key");
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: _kRed,
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14))),
                    child: const Text("Remove",
                        style: TextStyle(
                            color: _kText, fontWeight: FontWeight.w800)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ── EMI Tab — sirf _emiTableCard ─────────────────────────────
 Widget _emiTab(BuildContext context) {
  return Obx(() {                          // ← Obx add karo
    if (ctrl.isDetailsLoading.value) {
      return const Center(
          child: CircularProgressIndicator(color: _kBlueDark));
    }
    if (ctrl.customer.value == null) {
      return Center(
        child: TextButton(
          onPressed: ctrl.fetchCustomerDetails,
          child: const Text("Retry",
              style: TextStyle(color: _kBlueDark)),
        ),
      );
    }
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      child: _emiTableCard(context),
    );
  });
}

  Widget _emiTableCard(BuildContext context) {
    return _card(
      child: Obx(
        () => Column(
          children: [
            _emiTableHeader(),
            const Divider(color: _kCardBorder),
            ...List.generate(ctrl.emis.length, (i) {
              final e      = ctrl.emis[i];
              final isPaid = e.status == CustomerDetailV2EmiStatus.paid;
              return _emiTableRow(
                  context, i, e.date, e.amount, e.status.label, isPaid);
            }),
          ],
        ),
      ),
    );
  }

  Widget _emiTableHeader() {
    const style = TextStyle(
        fontSize: 11, fontWeight: FontWeight.w800, color: _kText);
    return Row(
      children: const [
        Expanded(child: Text("Date",   style: style)),
        Expanded(child: Text("Amount", style: style)),
        Expanded(child: Text("Status", style: style)),
        Expanded(child: Text("Action", style: style)),
      ],
    );
  }

 Widget _emiTableRow(BuildContext context, int index, String date,
    String amount, String status, bool isPaid) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 9),
    child: Row(
      children: [
        // ── Date ──
        Expanded(
          child: Text(date,
              style: const TextStyle(fontSize: 12, color: _kText)),
        ),

        // ── Amount ──
        Expanded(
          child: Text(amount,
              style: const TextStyle(fontSize: 12, color: _kText)),
        ),

        // ── Status Badge ──
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
            decoration: BoxDecoration(
              color: isPaid
                  ? _kGreen.withOpacity(0.15)
                  : const Color(0xFFD32F2F).withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              status,
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: isPaid ? _kGreen : const Color(0xFFD32F2F),
                  fontSize: 10,
                  fontWeight: FontWeight.w700),
            ),
          ),
        ),

        // ── Action Button ──
        Expanded(
          child: ElevatedButton(
            onPressed: () {
              ctrl.selectedStatus.value = ctrl.emis[index].status;
              ctrl.selectedPayDate.value = ctrl.emis[index].paidDate;

              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (context) {
                  return Container(
                    padding: EdgeInsets.only(
                      left: 24,
                      right: 24,
                      top: 24,
                      bottom: MediaQuery.of(context).viewInsets.bottom + 24,
                    ),
                    decoration: const BoxDecoration(
                      color: _kCard,
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(24)),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Handle
                        Center(
                          child: Container(
                            width: 40,
                            height: 4,
                            decoration: BoxDecoration(
                              color: _kCardBorder,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),

                        const Text("Update EMI Status",
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: _kText)),
                        const SizedBox(height: 20),

                        // ── Status Dropdown ──
                        const Text("Payment Status",
                            style: TextStyle(fontSize: 12, color: _kMuted)),
                        const SizedBox(height: 6),
                        Obx(() => Container(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12),
                              decoration: BoxDecoration(
                                border: Border.all(color: _kCardBorder),
                                borderRadius: BorderRadius.circular(12),
                                color: _kBg,
                              ),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<CustomerDetailV2EmiStatus>(
                                  value: ctrl.selectedStatus.value,
                                  isExpanded: true,
                                  dropdownColor: _kCard,
                                  iconEnabledColor: _kMuted,
                                  items: [
                                    DropdownMenuItem(
                                      value: CustomerDetailV2EmiStatus.paid,
                                      child: Row(children: const [
                                        Icon(Icons.check_circle,
                                            color: _kGreen, size: 18),
                                        SizedBox(width: 8),
                                        Text("Paid",
                                            style: TextStyle(color: _kText)),
                                      ]),
                                    ),
                                    DropdownMenuItem(
                                      value: CustomerDetailV2EmiStatus.unpaid,
                                      child: Row(children: const [
                                        Icon(Icons.cancel,
                                            color: Color(0xFFD32F2F), size: 18),
                                        SizedBox(width: 8),
                                        Text("Unpaid",
                                            style: TextStyle(color: _kText)),
                                      ]),
                                    ),
                                  ],
                                  onChanged: (val) {
                                    if (val != null)
                                      ctrl.selectedStatus.value = val;
                                  },
                                ),
                              ),
                            )),
                        const SizedBox(height: 16),

                        // ── Date Picker ──
                        const Text("Payment Date",
                            style: TextStyle(fontSize: 12, color: _kMuted)),
                        const SizedBox(height: 6),
                        Obx(() => GestureDetector(
                              onTap: () async {
                                final picked = await showDatePicker(
                                  context: context,
                                  initialDate:
                                      ctrl.selectedPayDate.value ??
                                          DateTime.now(),
                                  firstDate: DateTime(2020),
                                  lastDate: DateTime(2030),
                                  builder: (context, child) {
                                    return Theme(
                                      data: ThemeData.dark().copyWith(
                                        colorScheme: const ColorScheme.dark(
                                          primary: _kBlueDark,
                                          surface: _kCard,
                                        ),
                                      ),
                                      child: child!,
                                    );
                                  },
                                );
                                if (picked != null)
                                  ctrl.selectedPayDate.value = picked;
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 14),
                                decoration: BoxDecoration(
                                  border: Border.all(color: _kCardBorder),
                                  borderRadius: BorderRadius.circular(12),
                                  color: _kBg,
                                ),
                                child: Row(
                                  children: [
                                    const Icon(Icons.calendar_today,
                                        size: 18, color: _kMuted),
                                    const SizedBox(width: 10),
                                    Text(
                                      ctrl.selectedPayDate.value != null
                                          ? "${ctrl.selectedPayDate.value!.day}/${ctrl.selectedPayDate.value!.month}/${ctrl.selectedPayDate.value!.year}"
                                          : "Select date",
                                      style: const TextStyle(
                                          fontSize: 14, color: _kText),
                                    ),
                                    const Spacer(),
                                    const Icon(Icons.arrow_drop_down,
                                        color: _kMuted),
                                  ],
                                ),
                              ),
                            )),
                        const SizedBox(height: 24),

                        // ── Update Button ──
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              ctrl.emis[index].status =
                                  ctrl.selectedStatus.value;
                              ctrl.emis[index].paidDate =
                                  ctrl.selectedPayDate.value;
                              ctrl.emis.refresh();
                              Navigator.pop(context);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _kOrangeBlue,
                              padding:
                                  const EdgeInsets.symmetric(vertical: 14),
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            child: const Text("Update",
                                style: TextStyle(
                                  color: _kText,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                )),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: _kOrangeBlue,
              padding: const EdgeInsets.symmetric(vertical: 6),
              elevation: 0,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
            ),
            child: const Text("Action",
                style: TextStyle(
                    color: _kText,
                    fontSize: 10,
                    fontWeight: FontWeight.w700)),
          ),
        ),
      ],
    ),
  );
}


  // ── Lock / Unlock Buttons ────────────────────────────────────
//  Widget _unlockBtn() {
//   return Obx(() {
//     final isUnlocking = ctrl.isUnlocking.value;
//     return AnimatedContainer(
//       duration: const Duration(milliseconds: 200),
//       decoration: BoxDecoration(
//         color: isUnlocking
//             ? _kGreen.withOpacity(0.40) // ✅ click hone par darker bg
//             : _kGreen.withOpacity(0.5),  // ✅ normal state me thoda lighter bg
//         borderRadius: BorderRadius.circular(35),
//         border: Border.all(
//           color: _kGreen,
//           width: isUnlocking ? 2 : 1.2,  // ✅ border thoda mota
//         ),
//       ),
//       child: OutlinedButton.icon(
//         onPressed: isUnlocking ? null : () async {
//           await ctrl.unlockNow();
//         },
//         icon: isUnlocking
//             ? const SizedBox(
//                 height: 16,
//                 width: 16,
//                 child: CircularProgressIndicator(
//                     strokeWidth: 2, color: _kGreen))
//             : const Icon(Icons.lock_open_outlined,
//                 color: _kGreen, size: 19),
//         label: Text(
//           isUnlocking ? "Unlocking..." : "Unlock",
//           style: TextStyle(
//               color: isUnlocking
//                   ? _kGreen.withOpacity(0.7)  // ✅ text thoda faded
//                   : _kGreen,
//               fontWeight: FontWeight.w800,
//               fontSize: 13),
//         ),
//         style: OutlinedButton.styleFrom(
//           backgroundColor: Colors.transparent,
//           side: BorderSide.none,  // border AnimatedContainer se aa raha hai
//           shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(35)),
//           padding: const EdgeInsets.symmetric(vertical: 14),
//         ),
//       ),
//     );
//   });
// }
Widget _unlockBtn() {
  return Obx(() {
    final isUnlocking = ctrl.isUnlocking.value;
    final isLocked = ctrl.commands["Lock Device"]?.value ?? false;
     final isSelected = !isLocked;

    return ElevatedButton.icon(
      onPressed: isUnlocking ? null : () async => await ctrl.unlockNow(),
      icon: isUnlocking
          ? const SizedBox(
              height: 16,
              width: 16,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.white,
              ),
            )
          : Icon(
              Icons.lock_open_outlined,
              color: isSelected ? Colors.white : _kGreen,
              size: 19,
            ),
      label: Text(
        isUnlocking ? "Unlocking..." : "Unlock",
        style: TextStyle(
          color: isSelected ? Colors.white : _kGreen,
          fontWeight: FontWeight.w800,
          fontSize: 13,
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor:
            isSelected ? _kGreen : _kGreen.withOpacity(0.12),
        elevation: isSelected ? 2 : 0,
        side: BorderSide(
          color: _kGreen,
          width: isSelected ? 1.8 : 1.2,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(35),
        ),
        padding: const EdgeInsets.symmetric(vertical: 14),
      ),
    );
  });
}
// Widget _lockBtn() {
//   return Obx(() {
//     final isLocking = ctrl.isLocking.value;
//     return AnimatedContainer(
//       duration: const Duration(milliseconds: 200),
//       decoration: BoxDecoration(
//         color: isLocking
//             ? const Color(0xFF8B0000)   // ✅ darker red jab locking ho
//             : _kRed,
//         borderRadius: BorderRadius.circular(35),
//         boxShadow: isLocking
//             ? [BoxShadow(
//                 color: _kRed.withOpacity(0.5),
//                 blurRadius: 12,
//                 spreadRadius: 2,
//               )]
//             : [],  // ✅ glow effect jab locking ho
//       ),
//       child: ElevatedButton.icon(
//         onPressed: isLocking ? null : () async {
//           await ctrl.lockNow();
//         },
//         icon: isLocking
//             ? const SizedBox(
//                 height: 16,
//                 width: 16,
//                 child: CircularProgressIndicator(
//                     color: _kText, strokeWidth: 2))
//             : const Icon(Icons.lock_outlined,
//                 color: _kText, size: 19),
//         label: Text(
//           isLocking ? "Locking..." : "Lock",
//           style: const TextStyle(
//               color: _kText,
//               fontWeight: FontWeight.w800,
//               fontSize: 13),
//         ),
//         style: ElevatedButton.styleFrom(
//           backgroundColor: Colors.transparent,
//           shadowColor: Colors.transparent,
//           elevation: 0,
//           shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(35)),
//           padding: const EdgeInsets.symmetric(vertical: 14),
//         ),
//       ),
//     );
//   });
// }
Widget _lockBtn() {
  return Obx(() {
    final isLocking = ctrl.isLocking.value;
    // final isSelected = ctrl.isDeviceLocked;
    final isLocked = ctrl.commands["Lock Device"]?.value ?? false;
    final isSelected = isLocked;

    return ElevatedButton.icon(
      onPressed: isLocking ? null : () async => await ctrl.lockNow(),
      icon: isLocking
          ? const SizedBox(
              height: 16,
              width: 16,
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2,
              ),
            )
          : Icon(
              Icons.lock_outlined,
              color: isSelected ? Colors.white : _kRed,
              size: 19,
            ),
      label: Text(
        isLocking ? "Locking..." : "Lock",
        style: TextStyle(
          color: isSelected ? Colors.white : _kRed,
          fontWeight: FontWeight.w800,
          fontSize: 13,
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? _kRed : _kRed.withOpacity(0.12),
        elevation: isSelected ? 2 : 0,
        side: BorderSide(
          color: _kRed,
          width: isSelected ? 1.8 : 1.2,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(35),
        ),
        padding: const EdgeInsets.symmetric(vertical: 14),
      ),
    );
  });
}

  // ── Dialogs ───────────────────────────────────────────────────
  Widget _confirmDialog({
    required IconData icon,
    required String title,
    required String message,
    required String confirmLabel,
  }) {
    return Dialog(
      backgroundColor: _kCard,
      insetPadding: const EdgeInsets.symmetric(horizontal: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _kOrangeBlue.withOpacity(0.12)),
              child: Icon(icon, color: _kBlueDark, size: 35),
            ),
            const SizedBox(height: 14),
            Text(title,
                style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: _kText)),
            const SizedBox(height: 8),
            Text(message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 13, color: _kMuted, height: 1.5)),
            const SizedBox(height: 22),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Get.back(result: false),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      side: const BorderSide(color: _kCardBorder),
                      foregroundColor: _kText,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                    child: const Text("Cancel",
                        style: TextStyle(fontWeight: FontWeight.w700)),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Get.back(result: true),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      backgroundColor: _kOrangeBlue,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                    child: Text(confirmLabel,
                        style: const TextStyle(
                            color: _kText, fontWeight: FontWeight.w800)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> onSpecialCommandTap(String title) async {
    if (title == 'Location') { showLocationPopup(); return; }
    if (title == 'Mobile No') {
      if (ctrl.actualDeviceId.isEmpty) {
        Get.snackbar("Error", "Device ID missing"); return;
      }
      if (Get.isDialogOpen ?? false) Get.back();
      showMobileNumberPopup(simNumbers: [], isLoading: true);
      List<String> numbers = [];
      try { numbers = await ctrl.fetchSimNumbers(); } catch (e) { debugPrint("❌ $e"); }
      if (Get.isDialogOpen ?? false) Get.back();
      showMobileNumberPopup(simNumbers: numbers, isLoading: false);
      return;
    }
    if (title == 'Offline Lock') {
      ctrl.handleOfflineCommand(true);
      showOfflineNumberDialog(isLock: true);
      return;
    }
    if (title == 'Offline Unlock') {
      ctrl.handleOfflineCommand(false);
      showOfflineNumberDialog(isLock: false);
      return;
    }
    if (title == 'Remove Key') { await ctrl.sendRemoveKeyCommand(); return; }
  }

  void showSchedulerDialog() {
    DateTime? selectedDate;
    TimeOfDay? selectedTime;
    bool isLoading = false;
    Get.dialog(Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 28),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: StatefulBuilder(builder: (context, setState) {
        return Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24), color: _kCard),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _kOrangeBlue.withOpacity(.12)),
              child: const Icon(Icons.lock_clock, color: Color.fromARGB(255, 248, 250, 251), size: 35),
            ),
            const SizedBox(height: 12),
            const Text("Schedule Lock",
                style: TextStyle(
                    fontSize: 22, fontWeight: FontWeight.w800, color: _kText)),
            const SizedBox(height: 4),
            const Text("Select date & time to lock device",
                style: TextStyle(color: _kMuted, fontSize: 12)),
            const SizedBox(height: 14),
            InkWell(
              onTap: () async {
                final picked = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2100));
                if (picked != null) setState(() => selectedDate = picked);
              },
              child: _pickerBox(
                  icon: Icons.calendar_today,
                  text: selectedDate == null
                      ? "Select Date"
                      : DateFormat("dd MMM yyyy").format(selectedDate!)),
            ),
            const SizedBox(height: 10),
            InkWell(
              onTap: () async {
                final picked = await showTimePicker(
                    context: context, initialTime: TimeOfDay.now());
                if (picked != null) setState(() => selectedTime = picked);
              },
              child: _pickerBox(
                  icon: Icons.access_time,
                  text: selectedTime == null
                      ? "Select Time"
                      : selectedTime!.format(context)),
            ),
            const SizedBox(height: 22),
            Row(children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: isLoading ? null : () => Get.back(),
                  style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      side: const BorderSide(color: _kCardBorder),
                      foregroundColor: _kText,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14))),
                  child: const Text("Cancel",
                      style: TextStyle(fontWeight: FontWeight.w700)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: isLoading
                      ? null
                      : () async {
                          if (selectedDate == null || selectedTime == null) {
                            Get.snackbar("Error", "Select date & time");
                            return;
                          }
                          setState(() => isLoading = true);
                          final dt = DateTime(
                              selectedDate!.year, selectedDate!.month,
                              selectedDate!.day, selectedTime!.hour,
                              selectedTime!.minute);
                          final formatted =
                              DateFormat("yyyy-MM-ddTHH:mm:ss").format(dt);
                          await ctrl.scheduleLockApi(formatted);
                          setState(() => isLoading = false);
                        },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: _kOrangeBlue,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14))),
                  child: isLoading
                      ? const SizedBox(
                          height: 16, width: 16,
                          child: CircularProgressIndicator(
                              color: _kText, strokeWidth: 2))
                      : const Text("Schedule",
                          style: TextStyle(
                              color: _kText, fontWeight: FontWeight.w800)),
                ),
              ),
            ]),
          ]),
        );
      }),
    ));
  }

  Widget _pickerBox({required IconData icon, required String text}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        color: _kBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _kCardBorder),
      ),
      child: Row(children: [
        Icon(icon, size: 28, color: const Color.fromARGB(255, 243, 245, 246)),
        const SizedBox(width: 10),
        Text(text, style: const TextStyle(fontSize: 13, color: _kText)),
      ]),
    );
  }

  void showOfflineNumberDialog({required bool isLock}) {
    final ctrl = Get.find<CustomerDetailV2Controller>();
    TextEditingController numberCtrl = TextEditingController();
    List<String> simNumbers = [];
    bool isLoading = true;
    bool isSending = false;
    bool isFetched = false;
    Get.dialog(Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: StatefulBuilder(builder: (context, setState) {
        if (isLoading && !isFetched) {
          isFetched = true;
          ctrl.fetchSimNumbers().then((list) {
            simNumbers = list;
            isLoading = false;
            if (simNumbers.isNotEmpty) numberCtrl.text = simNumbers.first;
            setState(() {});
          });
        }
        return Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24), color: _kCard),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _kOrangeBlue.withOpacity(.12)),
              child: Icon(isLock ? Icons.lock : Icons.lock_open,
                  color: const Color.fromARGB(255, 240, 246, 249), size: 35),
            ),
            const SizedBox(height: 14),
            Text(isLock ? "Offline Lock" : "Offline Unlock",
                style: const TextStyle(
                    fontSize: 22, fontWeight: FontWeight.w800, color: _kText)),
            const SizedBox(height: 28),
            if (isLoading)
              const CircularProgressIndicator(color: _kBlueDark)
            else if (simNumbers.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: _kCardBorder),
                    color: _kBg),
                child: Row(children: [
                  const Icon(Icons.phone, color: Color.fromARGB(255, 255, 255, 255)),
                  const SizedBox(width: 10),
                  Expanded(
                      child: Text(numberCtrl.text,
                          style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: _kText))),
                ]),
              )
            else
              TextField(
                controller: numberCtrl,
                keyboardType: TextInputType.number,
                maxLength: 10,
                style: const TextStyle(color: _kText),
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  hintText: "Enter mobile number",
                  hintStyle: const TextStyle(color: _kMuted),
                  counterText: "",
                  filled: true,
                  fillColor: _kBg,
                  prefixIcon: const Icon(Icons.phone, color: _kBlueDark),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: _kCardBorder)),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: _kCardBorder)),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: _kBlue)),
                ),
              ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isSending
                    ? null
                    : () async {
                        final number = numberCtrl.text.trim();
                        if (number.isEmpty || number.length < 10) {
                          Get.snackbar("Error", "Enter valid number");
                          return;
                        }
                        final confirm = await Get.dialog<bool>(
                          _confirmDialog(
                            icon: isLock ? Icons.lock : Icons.lock_open,
                            title: "Confirmation",
                            message: isLock
                                ? "Send offline lock to $number?"
                                : "Send offline unlock to $number?",
                            confirmLabel: "Yes",
                          ),
                        );
                        if (confirm != true) return;
                        setState(() => isSending = true);
                        await ctrl.sendOfflineCommandApi(
                            number: number, isLock: isLock);
                        if (Get.isDialogOpen == true) {
                          Navigator.of(Get.overlayContext!).pop();
                        }
                        Get.closeAllSnackbars();
                        Get.rawSnackbar(
                          message: isLock
                              ? "Offline Lock sent"
                              : "Offline Unlock sent",
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: _kGreen,
                        );
                        setState(() => isSending = false);
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _kOrangeBlue,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                child: isSending
                    ? const SizedBox(
                        height: 28, width: 28,
                        child: CircularProgressIndicator(
                            color: _kText, strokeWidth: 2))
                    : const Text("Send Command",
                        style: TextStyle(
                            color: _kText, fontWeight: FontWeight.w800)),
              ),
            ),
          ]),
        );
      }),
    ));
  }

  void showMobileNumberPopup(
      {required List<String> simNumbers, bool isLoading = false}) {
    Get.dialog(
      Dialog(
        backgroundColor: _kCard,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22)),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            if (isLoading) ...[
              const SizedBox(height: 10),
              const CircularProgressIndicator(color: _kBlueDark),
              const SizedBox(height: 14),
              const Text("Fetching SIM numbers...",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: _kMuted)),
            ] else ...[
              if (simNumbers.isEmpty) ...[
                const Icon(Icons.sim_card_alert_outlined,
                    size: 40, color: _kMuted),
                const SizedBox(height: 8),
                _simInfoRow("SIM Number", "Not available"),
              ] else
                ...simNumbers.asMap().entries.map((e) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: _simInfoRow("SIM ${e.key + 1}", e.value),
                    )),
            ],
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (Get.isDialogOpen ?? false) Get.back();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _kOrangeBlue,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30)),
                ),
                child: const Text("Dismiss",
                    style: TextStyle(
                        color: _kText, fontWeight: FontWeight.w800)),
              ),
            ),
          ]),
        ),
      ),
      barrierDismissible: false,
    );
  }

  Widget _simInfoRow(String label, String value) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _kCardBorder, width: 1.2),
        color: _kBg,
      ),
      child: Row(children: [
        Expanded(
          child: Text("$label  :",
              style: const TextStyle(
                  fontSize: 13, color: _kMuted, fontWeight: FontWeight.w500)),
        ),
        Text(value,
            style: const TextStyle(
                fontSize: 14, fontWeight: FontWeight.w800, color: _kText)),
      ]),
    );
  }

  Future<void> showLocationPopup() async {
    await ctrl.getLocationCommand();
    await ctrl.fetchDeviceLocation();
    ctrl.startAutoLocationRefresh(intervalMinutes: 5);
    Get.dialog(Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 14),
      child: Obx(() => Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(35),
              color: _kCard,
              border: Border.all(color: _kCardBorder),
            ),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Row(children: [
                InkWell(
                  onTap: () {
                    ctrl.stopAutoLocationRefresh();
                    Get.back();
                  },
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                        color: _kBg,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: _kCardBorder)),
                    child: const Icon(Icons.close, color: _kBlueDark, size: 22),
                  ),
                ),
                const Expanded(
                  child: Text("Device Location",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w800, color: _kText)),
                ),
                const SizedBox(width: 36),
              ]),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: _kBg,
                  border: Border.all(color: _kCardBorder),
                ),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text(ctrl.lastUpdatedText.value,
                      style: const TextStyle(color: _kMuted, fontSize: 11)),
                  const SizedBox(height: 8),
                  Row(children: [
                    const Icon(Icons.location_on, color: _kBlueDark, size: 38),
                    const SizedBox(width: 6),
                    Expanded(
                        child: Text(ctrl.deviceAddress.value,
                            style: const TextStyle(
                                fontSize: 13, color: _kText))),
                  ]),
                  const SizedBox(height: 8),
                  Row(children: [
                    Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                            color: _kGreen, shape: BoxShape.circle)),
                    const SizedBox(width: 6),
                    const Text("Live Tracking ON",
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: _kGreen)),
                  ]),
                  if (ctrl.isLocationLoading.value)
                    const Padding(
                        padding: EdgeInsets.only(top: 10),
                        child: Center(
                            child: CircularProgressIndicator(
                                color: _kBlueDark))),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.map_outlined,
                          size: 20, color: _kText),
                      label: const Text("View on Map",
                          style: TextStyle(color: _kText)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _kOrangeBlue,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(35)),
                      ),
                      onPressed: () =>
                          openMap(ctrl.latitude.value, ctrl.longitude.value),
                    ),
                  ),
                ]),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => ctrl.fetchDeviceLocation(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _kOrangeBlue,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(35)),
                  ),
                  child: const Text("Refresh Location",
                      style: TextStyle(
                          color: _kText, fontWeight: FontWeight.w800)),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    ctrl.stopAutoLocationRefresh();
                    Get.back();
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: _kCardBorder),
                    foregroundColor: _kText,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(35)),
                  ),
                  child: const Text("Cancel",
                      style: TextStyle(
                          color: _kMuted, fontWeight: FontWeight.w800)),
                ),
              ),
            ]),
          )),
    ));
  }

  void showAppUpdateDialog() {
    final ctrl = Get.find<CustomerDetailV2Controller>();
    Get.dialog(Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24), color: _kCard),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _kOrangeBlue.withOpacity(.12)),
            child: const Icon(Icons.system_update_outlined,
                color: _kBlueDark, size: 35),
          ),
          const SizedBox(height: 14),
          const Text("Update App",
              style: TextStyle(
                  fontSize: 22, fontWeight: FontWeight.w800, color: _kText)),
          const SizedBox(height: 8),
          const Text(
            "Are you sure you want to update the app on this device?",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: _kMuted, height: 1.5),
          ),
          const SizedBox(height: 22),
          Row(children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => Get.back(),
                style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    side: const BorderSide(color: _kCardBorder),
                    foregroundColor: _kText,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14))),
                child: const Text("Cancel",
                    style: TextStyle(fontWeight: FontWeight.w700)),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ElevatedButton(
                onPressed: () async {
                  final deviceId = ctrl.actualDeviceId;
                  if (deviceId.isEmpty) {
                    Get.back();
                    Get.snackbar("Error", "Device ID missing");
                    return;
                  }
                  try {
                    final req = DeviceCommandRequest(
                        deviceId: deviceId, commandType: "UPDATE_APP");
                    await ctrl.sendUpdateAppCommand(req);
                    if (Get.isDialogOpen == true) {
                      Navigator.of(Get.overlayContext!).pop();
                    }
                    Get.closeAllSnackbars();
                    Get.rawSnackbar(
                        message: "App update command sent",
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor: _kGreen,
                        margin: const EdgeInsets.all(12),
                        borderRadius: 12,
                        duration: const Duration(seconds: 2));
                  } catch (e) {
                    Get.back();
                    Get.snackbar("Error", "Failed to send command");
                  }
                },
                style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    backgroundColor: _kOrangeBlue,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14))),
                child: const Text("Update",
                    style: TextStyle(
                        color: _kText, fontWeight: FontWeight.w800)),
              ),
            ),
          ]),
        ]),
      ),
    ));
  }

  void _showFullImage(String imageUrl) {
    Get.dialog(
      Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          children: [
            Center(
              child: Hero(
                tag: imageUrl,
                child: InteractiveViewer(
                  minScale: 0.8,
                  maxScale: 4,
                  child: Image.network(imageUrl, fit: BoxFit.contain),
                ),
              ),
            ),
            Positioned(
              top: MediaQuery.of(Get.context!).padding.top + 10,
              right: 16,
              child: GestureDetector(
                onTap: () => Get.back(),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.close,
                      color: Colors.white, size: 22),
                ),
              ),
            ),
          ],
        ),
      ),
      barrierColor: Colors.black.withOpacity(0.95),
      transitionDuration: const Duration(milliseconds: 300),
      transitionCurve: Curves.easeInOut,
    );
  }

  // ── Helpers ───────────────────────────────────────────────────
  Widget _card({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _kCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _kCardBorder, width: 0.8),
        boxShadow: [
          BoxShadow(
            color: _kBlue.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _sectionTitle(String text) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 28,
          decoration: BoxDecoration(
              color: _kBlueDark,
              borderRadius: BorderRadius.circular(4)),
        ),
        const SizedBox(width: 8),
        Text(text,
            style: const TextStyle(
                fontSize: 14, fontWeight: FontWeight.w800, color: _kText)),
      ],
    );
  }

  String fmtMoney(num v)        => "₹ ${v.toStringAsFixed(2)}";
  String fmtDate(String v)      => (v.trim().isEmpty || v == "-") ? "-" : formatApiDate(v);
  String fmtTenureMonths(int m) => m > 0 ? "$m Months" : "-";
  String fmtPercent(double p) {
    final val = (p <= 1) ? (p * 100) : p;
    return "${val.round()}%";
  }
}