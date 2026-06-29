

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:mobilefactory/app/utils/date_formate.dart';
// import 'package:mobilefactory/model/user_model.dart';
// import 'package:mobilefactory/modules/customer_listing/customer_details/customer_detail_v2_controller.dart';
// import 'package:mobilefactory/modules/customer_listing/customer_details/customer_detail_v2_page.dart';
// import 'package:mobilefactory/modules/retailer/Add_new_key/new_key_controller.dart';
// import 'package:mobilefactory/modules/retailer/dashboard/dashboard_retailer.dart';
// import 'package:mobilefactory/modules/retailer/edit_key/edit_key.dart';

// import 'customer_listing_v2_controller.dart';

// class CustomerListingV2Page extends StatelessWidget {
//   final String? title;
//   CustomerListingV2Page({super.key, this.title});

//   final _scrollCtrl = ScrollController();

//   @override
//   Widget build(BuildContext context) {
//     if (Get.isRegistered<CustomerListingV2Controller>()) {
//       Get.delete<CustomerListingV2Controller>(force: true);
//     }
//     final CustomerListingV2Controller c = Get.put(CustomerListingV2Controller());

//     _scrollCtrl.addListener(() {
//       if (_scrollCtrl.position.pixels >= _scrollCtrl.position.maxScrollExtent - 200) {
//         c.loadMore();
//       }
//     });

//     final appBarTitle =
//         (title != null && title!.trim().isNotEmpty) ? title!.trim() : "Users";

//     return Scaffold(
//       // backgroundColor: const Color.fromARGB(255, 252, 249, 246),
//    backgroundColor:Color.fromARGB(255, 255, 237, 210),
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         leading: const BackButton(color: Colors.black),
//         title: Text(appBarTitle, style: const TextStyle(color: Colors.black)),
//         centerTitle: true,
//       ),
//       body: Column(
//         children: [
//           _searchBar(c),
//           Expanded(
//             child: Obx(() {
//               if (c.isLoading.value) {
//                 return const Center(child: CircularProgressIndicator());
//               }

//               if (c.filteredUsers.isEmpty) {
//                 return const Center(child: Text("No users found"));
//               }

//               return RefreshIndicator(
//                 onRefresh: () => c.refreshList(),
//                 child: ListView.builder(
//                   controller: _scrollCtrl,
//                   physics: const AlwaysScrollableScrollPhysics(),
//                   padding: const EdgeInsets.all(16),
//                   itemCount: c.filteredUsers.length + 1,
//                   itemBuilder: (_, i) {
//                     if (i == c.filteredUsers.length) {
//                       return Obx(() {
//                         if (c.isLoadingMore.value) {
//                           return const Padding(
//                             padding: EdgeInsets.symmetric(vertical: 16),
//                             child: Center(child: CircularProgressIndicator()),
//                           );
//                         }
//                         return const SizedBox(height: 20);
//                       });
//                     }
//                     return _userCard(c.filteredUsers[i], context, c);
//                   },
//                 ),
//               );
//             }),
//           )
//         ],
//       ),
//     );
//   }

//   Widget _searchBar(CustomerListingV2Controller c) {
//     return Padding(
//       padding: const EdgeInsets.all(16),
//       child: TextField(
//         onChanged: (v) => c.search.value = v,
//         decoration: InputDecoration(
//           hintText: 'Search name, mobile, IMEI',
//           prefixIcon: const Icon(Icons.search),
//           filled: true,
//           fillColor: Colors.white,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(30),
//             borderSide: BorderSide.none,
//           ),
//         ),
//       ),
//     );
//   }

//   // ─────────────────────────────────────────
//   //  MAIN CARD — Photo jaisa exact layout
//   //  Card click = View Details
//   //  Right side = QR icon + Edit icon
//   // ─────────────────────────────────────────

//   Widget _userCard(UserModel u, BuildContext context, CustomerListingV2Controller c) {
//     return GestureDetector(
//       onTap: () {
//         // Poora card click pe View Details
//         Get.to(
//           () => CustomerDetailV2Page(),
//           arguments: {
//             "customerId": u.deviceId,
//             "deviceId": u.deviceId,
//           },
//           binding: BindingsBuilder(() {
//             Get.put(CustomerDetailV2Controller());
//             Get.put(NewKeyController(entry: NewKeyEntry.android));
//           }),
//         );
//       },
//       child: Container(
//         margin: const EdgeInsets.only(bottom: 16),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(16),
//           boxShadow: const [
//             BoxShadow(color: Colors.black12, blurRadius: 6),
//           ],
//         ),
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
//           child: Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Left: Product Image
//               _avatar(u),
//               const SizedBox(width: 14),

//               // Center: All text info
//               Expanded(child: _details(u)),

//               // Right: QR + Edit icons (photo jaisa)
//               _rightActions(u, context, c),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _avatar(UserModel u) {
//     final String? imageUrl =
//         u.productImage.isNotEmpty ? u.productImage.first : null;

//     return ClipRRect(
//       borderRadius: BorderRadius.circular(10),
//       child: Container(
//         width: 72,
//         height: 82,
//         color: const Color(0xffEEF1FF),
//         child: imageUrl == null
//             ? const Icon(Icons.image_not_supported, size: 28, color: Colors.grey)
//             : Image.network(
//                 imageUrl,
//                 fit: BoxFit.cover,
//                 errorBuilder: (_, __, ___) =>
//                     const Icon(Icons.broken_image, size: 28, color: Colors.grey),
//                 loadingBuilder: (context, child, progress) {
//                   if (progress == null) return child;
//                   return const Center(
//                     child: SizedBox(
//                       width: 16,
//                       height: 16,
//                       child: CircularProgressIndicator(strokeWidth: 2),
//                     ),
//                   );
//                 },
//               ),
//       ),
//     );
//   }

//   Widget _details(UserModel u) {
//     final date = formatApiDate(u.createdDate);

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         // Key ID — bold
//         Text(
//           'Key ID : ${u.keyId}',
//           style: const TextStyle(
//             fontWeight: FontWeight.bold,
//             fontSize: 14,
//             color: Color(0xFF1A1A2E),
//           ),
//         ),
//         const SizedBox(height: 3),
//         Text(
//           'Name : ${u.name}',
//           style: const TextStyle(fontSize: 13, color: Color(0xFF333333)),
//         ),
//         const SizedBox(height: 2),
//         Text(
//           'Mobile : ${u.mobile}',
//           style: const TextStyle(fontSize: 13, color: Color(0xFF333333)),
//         ),
//         const SizedBox(height: 2),
//         Text(
//           'IMEI :${u.imei}',
//           maxLines: 1,
//           overflow: TextOverflow.ellipsis,
//           style: const TextStyle(fontSize: 12, color: Color(0xFF555555)),
//         ),
//         const SizedBox(height: 2),
//         Text(
//           'Loan by : ${u.loanBy}',
//           style: const TextStyle(fontSize: 13, color: Color(0xFF333333)),
//         ),
//         const SizedBox(height: 2),
//         Text(
//           'Created on : $date',
//           style: const TextStyle(fontSize: 12, color: Color(0xFF666666)),
//         ),
//         const SizedBox(height: 6),
//         // Status line — bold label + colored value
//         _statusRow(_statusLabel(u.status)),
        
//       ],
//     );
//   }

//   /// Returns a clean display label for each status
//   String _statusLabel(UserStatus s) {
//     switch (s) {
//       case UserStatus.active:
//         return 'Active';
//       case UserStatus.pending:
//         return 'Pending';
//       case UserStatus.locked:
//         return 'Lock';
//       case UserStatus.removed:
//         return 'Remove';
//     }
//   }

//   Widget _statusRow(String status) {
//     final Color statusColor;
//     final lc = status.toLowerCase();
//     if (lc == 'active') {
//       statusColor = const Color(0xFF22C55E);   // green
//     } else if (lc == 'pending') {
//       statusColor = const Color(0xFFF59E0B);   // amber
//     } else if (lc == 'lock') {
//       statusColor = const Color(0xFFE85D04);   // orange
//     } else {
//       statusColor = const Color(0xFFEF4444);   // red (remove)
//     }

//     return RichText(
//       text: TextSpan(
//         style: const TextStyle(fontSize: 13),
//         children: [
//           const TextSpan(
//             text: 'Status: ',
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               color: Color(0xFF333333),
//             ),
//           ),
//           TextSpan(
//             text: status,
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               color: statusColor,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ─────────────────────────────────────────
//   //  RIGHT SIDE ICONS
//   //  Photo mein exactly aisa dikh raha:
//   //  - QR code icon (upar)
//   //  - Edit icon bordered box (neeche)
//   // ─────────────────────────────────────────

//   Widget _rightActions(UserModel u, BuildContext context, CustomerListingV2Controller c) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         // QR Icon — tap karne pe QR dikhega
//         GestureDetector(
//           onTap: () {
//             c.openUserQr(u);
//           },
//           child: const Icon(
//             Icons.qr_code_2,
//             size: 40,
//             color: Color(0xFF1A1A2E),
//           ),
//         ),
//         const SizedBox(height: 16),
//         // Edit Icon — tap karne pe edit page
//         GestureDetector(
//           onTap: () {
//             Get.to(
//               () => EditKeyScreen(
//                 title: "Edit Customer",
//                 entry: _entryFromUserV2(u),
//                 keyId: u.keyId,
//                 deviceId: u.deviceId,
//               ),
//               arguments: {
//                 "user": u,
//               },
//             );
//           },
//           behavior: HitTestBehavior.opaque,
//           child: Container(
//             padding: const EdgeInsets.all(7),
//             decoration: BoxDecoration(
//               border: Border.all(color: const Color(0xFFBBBBBB), width: 1.2),
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: const Icon(
//               Icons.edit_outlined,
//               size: 22,
//               color: Color(0xFF444444),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// // ─────────────────────────────────────────
// //  Vertical Dashed Divider (unchanged)
// // ─────────────────────────────────────────

// class VerticalDashedDivider extends StatelessWidget {
//   final double height;
//   final Color color;

//   const VerticalDashedDivider({
//     super.key,
//     this.height = 80,
//     this.color = const Color(0xFFD6DEEB),
//   });

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: height,
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: List.generate(
//           12,
//           (index) => Container(
//             width: 1.2,
//             height: 6,
//             color: color,
//           ),
//         ),
//       ),
//     );
//   }
// }

// NewKeyEntry _entryFromUserV2(dynamic u) {
//   final t = (u.deviceType ?? u.keyType ?? "").toString().toUpperCase();

//   if (t.contains("IPHONE") || t.contains("IOS")) return NewKeyEntry.iphone;
//   if (t.contains("RUNNING")) return NewKeyEntry.running;
//   return NewKeyEntry.android;
// }

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:mobilefactory/app/utils/date_formate.dart';
// import 'package:mobilefactory/model/user_model.dart';
// import 'package:mobilefactory/modules/customer_listing/customer_details/customer_detail_v2_controller.dart';
// import 'package:mobilefactory/modules/customer_listing/customer_details/customer_detail_v2_page.dart';
// import 'package:mobilefactory/modules/retailer/Add_new_key/new_key_controller.dart';
// import 'package:mobilefactory/modules/retailer/dashboard/dashboard_retailer.dart';
// import 'package:mobilefactory/modules/retailer/edit_key/edit_key.dart';

// import 'customer_listing_v2_controller.dart';

// // ─── GLOBAL COLORS ─────────────────────────────────────────────────────────────
// const _kBlue       = Color(0xFF1A6FC4);
// const _kBlueDark   = Color(0xFF0A9EF5);
// const _kBg         = Color(0xFF0D1117);
// const _kCard       = Color(0xFF111927);
// const _kCardBorder = Color(0xFF1A3A5A);
// const _kText       = Color(0xFFE8EAF0);
// const _kMuted      = Color(0xFF4A6A9A);
// const _kGreen      = Color(0xFF1B8A4C);
// const _kOrangeBlue = Color(0xFF2D5BE3);
// // ───────────────────────────────────────────────────────────────────────────────

// class CustomerListingV2Page extends StatelessWidget {
//   final String? title;
//   CustomerListingV2Page({super.key, this.title});

//   final _scrollCtrl = ScrollController();

//   @override
//   Widget build(BuildContext context) {
//     if (Get.isRegistered<CustomerListingV2Controller>()) {
//       Get.delete<CustomerListingV2Controller>(force: true);
//     }
//     final CustomerListingV2Controller c = Get.put(CustomerListingV2Controller());

//     _scrollCtrl.addListener(() {
//       if (_scrollCtrl.position.pixels >= _scrollCtrl.position.maxScrollExtent - 200) {
//         c.loadMore();
//       }
//     });

//     final appBarTitle =
//         (title != null && title!.trim().isNotEmpty) ? title!.trim() : "Users";

//     return Scaffold(
//       backgroundColor: _kBg,
//       appBar: AppBar(
//         backgroundColor: _kCard,
//         elevation: 0,
//         leading: const BackButton(color: _kText),
//         title: Text(appBarTitle,
//             style: const TextStyle(color: _kText, fontWeight: FontWeight.w700)),
//         centerTitle: true,
//         bottom: PreferredSize(
//           preferredSize: const Size.fromHeight(1),
//           child: Container(height: 1, color: _kCardBorder),
//         ),
//       ),
//       body: Column(
//         children: [
//           _searchBar(c),
//           Expanded(
//             child: Obx(() {
//               if (c.isLoading.value) {
//                 return const Center(
//                     child: CircularProgressIndicator(color: _kBlueDark));
//               }

//               if (c.filteredUsers.isEmpty) {
//                 return Center(
//                   child: Text("No users found",
//                       style: const TextStyle(color: _kMuted, fontSize: 14)),
//                 );
//               }

//               return RefreshIndicator(
//                 color: _kBlueDark,
//                 backgroundColor: _kCard,
//                 onRefresh: () => c.refreshList(),
//                 child: ListView.builder(
//                   controller: _scrollCtrl,
//                   physics: const AlwaysScrollableScrollPhysics(),
//                   padding: const EdgeInsets.all(16),
//                   itemCount: c.filteredUsers.length + 1,
//                   itemBuilder: (_, i) {
//                     if (i == c.filteredUsers.length) {
//                       return Obx(() {
//                         if (c.isLoadingMore.value) {
//                           return const Padding(
//                             padding: EdgeInsets.symmetric(vertical: 16),
//                             child: Center(
//                                 child: CircularProgressIndicator(
//                                     color: _kBlueDark)),
//                           );
//                         }
//                         return const SizedBox(height: 20);
//                       });
//                     }
//                     return _userCard(c.filteredUsers[i], context, c);
//                   },
//                 ),
//               );
//             }),
//           )
//         ],
//       ),
//     );
//   }

//   Widget _searchBar(CustomerListingV2Controller c) {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
//       child: TextField(
//         onChanged: (v) => c.search.value = v,
//         style: const TextStyle(color: _kText, fontSize: 14),
//         decoration: InputDecoration(
//           hintText: 'Search name, mobile, IMEI',
//           hintStyle: const TextStyle(color: _kMuted, fontSize: 13),
//           prefixIcon: const Icon(Icons.search, color: _kMuted),
//           filled: true,
//           fillColor: _kCard,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(30),
//             borderSide: const BorderSide(color: _kCardBorder, width: 1),
//           ),
//           enabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(30),
//             borderSide: const BorderSide(color: _kCardBorder, width: 1),
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(30),
//             borderSide: const BorderSide(color: _kBlue, width: 1.5),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _userCard(UserModel u, BuildContext context,
//       CustomerListingV2Controller c) {
//     return GestureDetector(
//       onTap: () {
//         Get.to(
//           () => CustomerDetailV2Page(),
//           arguments: {
//             "customerId": u.deviceId,
//             "deviceId": u.deviceId,
//           },
//           binding: BindingsBuilder(() {
//             Get.put(CustomerDetailV2Controller());
//             Get.put(NewKeyController(entry: NewKeyEntry.android));
//           }),
//         );
//       },
//       child: Container(
//         margin: const EdgeInsets.only(bottom: 14),
//         decoration: BoxDecoration(
//           color: _kCard,
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(color: _kCardBorder, width: 1),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.3),
//               blurRadius: 8,
//               offset: const Offset(0, 3),
//             ),
//           ],
//         ),
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
//           child: Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               _avatar(u),
//               const SizedBox(width: 14),
//               Expanded(child: _details(u)),
//               _rightActions(u, context, c),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _avatar(UserModel u) {
//     final String? imageUrl =
//         u.productImage.isNotEmpty ? u.productImage.first : null;

//     return ClipRRect(
//       borderRadius: BorderRadius.circular(10),
//       child: Container(
//         width: 72,
//         height: 82,
//         color: const Color(0xFF1A2535),
//         child: imageUrl == null
//             ? const Icon(Icons.image_not_supported,
//                 size: 28, color: _kMuted)
//             : Image.network(
//                 imageUrl,
//                 fit: BoxFit.cover,
//                 errorBuilder: (_, __, ___) =>
//                     const Icon(Icons.broken_image, size: 28, color: _kMuted),
//                 loadingBuilder: (context, child, progress) {
//                   if (progress == null) return child;
//                   return const Center(
//                     child: SizedBox(
//                       width: 16,
//                       height: 16,
//                       child: CircularProgressIndicator(
//                           strokeWidth: 2, color: _kBlueDark),
//                     ),
//                   );
//                 },
//               ),
//       ),
//     );
//   }

//   Widget _details(UserModel u) {
//     final date = formatApiDate(u.createdDate);

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           'Key ID : ${u.keyId}',
//           style: const TextStyle(
//             fontWeight: FontWeight.bold,
//             fontSize: 14,
//             color: _kBlueDark,
//           ),
//         ),
//         const SizedBox(height: 4),
//         _infoRow('Name', u.name),
//         _infoRow('Mobile', u.mobile),
//         _infoRowEllipsis('IMEI', u.imei),
//         _infoRow('Loan by', u.loanBy),
//         _infoRow('Created on', date),
//         const SizedBox(height: 6),
//         _statusRow(_statusLabel(u.status)),
//       ],
//     );
//   }

//   Widget _infoRow(String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 2),
//       child: RichText(
//         text: TextSpan(
//           style: const TextStyle(fontSize: 13),
//           children: [
//             TextSpan(
//               text: '$label : ',
//               style: const TextStyle(color: _kMuted, fontWeight: FontWeight.w500),
//             ),
//             TextSpan(
//               text: value,
//               style: const TextStyle(color: _kText),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _infoRowEllipsis(String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 2),
//       child: Row(
//         children: [
//           Text('$label : ',
//               style: const TextStyle(
//                   fontSize: 13,
//                   color: _kMuted,
//                   fontWeight: FontWeight.w500)),
//           Expanded(
//             child: Text(
//               value,
//               maxLines: 1,
//               overflow: TextOverflow.ellipsis,
//               style: const TextStyle(fontSize: 13, color: _kText),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   String _statusLabel(UserStatus s) {
//     switch (s) {
//       case UserStatus.active:   return 'Active';
//       case UserStatus.pending:  return 'Pending';
//       case UserStatus.locked:   return 'Lock';
//       case UserStatus.removed:  return 'Remove';
//     }
//   }

//   Widget _statusRow(String status) {
//     final Color statusColor;
//     final lc = status.toLowerCase();
//     if (lc == 'active') {
//       statusColor = _kGreen;
//     } else if (lc == 'pending') {
//       statusColor = const Color(0xFFF59E0B);
//     } else if (lc == 'lock') {
//       statusColor = const Color(0xFFE85D04);
//     } else {
//       statusColor = const Color(0xFFEF4444);
//     }

//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//       decoration: BoxDecoration(
//         color: statusColor.withOpacity(0.12),
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: statusColor.withOpacity(0.4), width: 1),
//       ),
//       child: RichText(
//         text: TextSpan(
//           style: const TextStyle(fontSize: 12),
//           children: [
//             const TextSpan(
//               text: 'Status: ',
//               style: TextStyle(
//                   fontWeight: FontWeight.w600, color: _kMuted),
//             ),
//             TextSpan(
//               text: status,
//               style: TextStyle(
//                   fontWeight: FontWeight.w700, color: statusColor),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _rightActions(UserModel u, BuildContext context,
//       CustomerListingV2Controller c) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         // QR icon
//         GestureDetector(
//           onTap: () => c.openUserQr(u),
//           child: const Icon(Icons.qr_code_2, size: 40, color: _kBlueDark),
//         ),
//         const SizedBox(height: 16),
//         // Edit icon
//         GestureDetector(
//           onTap: () {
//             Get.to(
//               () => EditKeyScreen(
//                 title: "Edit Customer",
//                 entry: _entryFromUserV2(u),
//                 keyId: u.keyId,
//                 deviceId: u.deviceId,
//               ),
//               arguments: {"user": u},
//             );
//           },
//           behavior: HitTestBehavior.opaque,
//           child: Container(
//             padding: const EdgeInsets.all(7),
//             decoration: BoxDecoration(
//               border: Border.all(color: _kCardBorder, width: 1.2),
//               borderRadius: BorderRadius.circular(8),
//               color: _kCard,
//             ),
//             child: const Icon(Icons.edit_outlined,
//                 size: 22, color: _kMuted),
//           ),
//         ),
//       ],
//     );
//   }
// }

// // ─────────────────────────────────────────
// //  Vertical Dashed Divider
// // ─────────────────────────────────────────
// class VerticalDashedDivider extends StatelessWidget {
//   final double height;
//   final Color color;

//   const VerticalDashedDivider({
//     super.key,
//     this.height = 80,
//     this.color = _kCardBorder,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: height,
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: List.generate(
//           12,
//           (index) => Container(width: 1.2, height: 6, color: color),
//         ),
//       ),
//     );
//   }
// }

// NewKeyEntry _entryFromUserV2(dynamic u) {
//   final t = (u.deviceType ?? u.keyType ?? "").toString().toUpperCase();
//   if (t.contains("IPHONE") || t.contains("IOS")) return NewKeyEntry.iphone;
//   if (t.contains("RUNNING")) return NewKeyEntry.running;
//   return NewKeyEntry.android;
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobilefactory/app/utils/date_formate.dart';
import 'package:mobilefactory/model/user_model.dart';
import 'package:mobilefactory/modules/customer_listing/customer_details/customer_detail_v2_controller.dart';
import 'package:mobilefactory/modules/customer_listing/customer_details/customer_detail_v2_page.dart';
import 'package:mobilefactory/modules/retailer/Add_new_key/new_key_controller.dart';
import 'package:mobilefactory/modules/retailer/dashboard/dashboard_retailer.dart';
import 'package:mobilefactory/modules/retailer/edit_key/edit_key.dart';

import 'customer_listing_v2_controller.dart';

// ─── GLOBAL COLORS ─────────────────────────────────────────────────────────────
const _kBlue       = Color(0xFF1A6FC4);
const _kBlueDark   = Color(0xFF0A9EF5);
const _kBg         = Color(0xFF0D1117);
const _kCard       = Color(0xFF111927);
const _kCardBorder = Color(0xFF1A3A5A);
const _kText       = Color(0xFFE8EAF0);
const _kMuted      = Color(0xFF4A6A9A);
const _kGreen      = Color(0xFF1B8A4C);
const _kOrangeBlue = Color(0xFF2D5BE3);
// ───────────────────────────────────────────────────────────────────────────────

class CustomerListingV2Page extends StatelessWidget {
  final String? title;
  CustomerListingV2Page({super.key, this.title});

  final _scrollCtrl = ScrollController();

  @override
  Widget build(BuildContext context) {
    if (Get.isRegistered<CustomerListingV2Controller>()) {
      Get.delete<CustomerListingV2Controller>(force: true);
    }
    final CustomerListingV2Controller c = Get.put(CustomerListingV2Controller());

    _scrollCtrl.addListener(() {
      if (_scrollCtrl.position.pixels >=
          _scrollCtrl.position.maxScrollExtent - 200) {
        c.loadMore();
      }
    });

    final appBarTitle =
        (title != null && title!.trim().isNotEmpty) ? title!.trim() : "Users";

    return Scaffold(
      backgroundColor: _kBg,
      appBar: AppBar(
        backgroundColor: _kCard,
        elevation: 0,
        leading: const BackButton(color: _kText),
        title: Text(appBarTitle,
            style: const TextStyle(
                color: _kText, fontWeight: FontWeight.w700)),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: _kCardBorder),
        ),
      ),
      body: Column(
        children: [
          _searchBar(c),
          Expanded(
            child: Obx(() {
              if (c.isLoading.value) {
                return const Center(
                    child: CircularProgressIndicator(color: _kBlueDark));
              }
              if (c.filteredUsers.isEmpty) {
                return Center(
                  child: Text("No users found",
                      style:
                          const TextStyle(color: _kMuted, fontSize: 14)),
                );
              }
              return RefreshIndicator(
                color: _kBlueDark,
                backgroundColor: _kCard,
                onRefresh: () => c.refreshList(),
                child: ListView.builder(
                  controller: _scrollCtrl,
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(16),
                  itemCount: c.filteredUsers.length + 1,
                  itemBuilder: (_, i) {
                    if (i == c.filteredUsers.length) {
                      return Obx(() {
                        if (c.isLoadingMore.value) {
                          return const Padding(
                            padding: EdgeInsets.symmetric(vertical: 16),
                            child: Center(
                                child: CircularProgressIndicator(
                                    color: _kBlueDark)),
                          );
                        }
                        return const SizedBox(height: 20);
                      });
                    }
                    return _userCard(c.filteredUsers[i], context, c);
                  },
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  // ── Search Bar ──────────────────────────────────────────────────────────────
  Widget _searchBar(CustomerListingV2Controller c) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
      child: TextField(
        onChanged: (v) => c.search.value = v,
        style: const TextStyle(color: _kText, fontSize: 14),
        decoration: InputDecoration(
          hintText: 'Search name, mobile, IMEI',
          hintStyle: const TextStyle(color: Color(0xFF8AAFD4), fontSize: 13),
          prefixIcon: const Icon(Icons.search, color: Colors.white),
          filled: true,
          fillColor: _kCard,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: const BorderSide(color: _kCardBorder, width: 1),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: const BorderSide(color: _kCardBorder, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: const BorderSide(color: _kBlue, width: 1.5),
          ),
        ),
      ),
    );
  }

  // ── User Card ───────────────────────────────────────────────────────────────
  Widget _userCard(UserModel u, BuildContext context,
      CustomerListingV2Controller c) {
    final String? imageUrl =
        u.productImage.isNotEmpty ? u.productImage.first : null;
    final date = formatApiDate(u.createdDate);
    final statusLabel = _statusLabel(u.status);
    final statusColor = _statusColor(u.status);

    return GestureDetector(
      onTap: () {
        Get.to(
          () => CustomerDetailV2Page(),
          arguments: {
            "customerId": u.deviceId,
            "deviceId": u.deviceId,
          },
          binding: BindingsBuilder(() {
            Get.put(CustomerDetailV2Controller());
            Get.put(NewKeyController(entry: NewKeyEntry.android));
          }),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          color: _kCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _kCardBorder, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Key ID Header ─────────────────────────────────────────
            Container(
              width: double.infinity,
              padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: _kBlue.withOpacity(0.12),
                borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16)),
                border: Border(
                    bottom: BorderSide(
                        color: _kCardBorder, width: 1)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.vpn_key_outlined,
                      size: 15, color: _kBlueDark),
                  const SizedBox(width: 6),
                  Text(
                    "Key ID : ${u.keyId}",
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: _kBlueDark,
                      letterSpacing: 0.3,
                    ),
                  ),
                ],
              ),
            ),

            // ── Body ─────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Right side: QR + Photo ──────────────────────────
                  
                  // ── Left side: Details ──────────────────────────────
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _infoRow(Icons.person_outline, u.name),
                        _infoRow(Icons.phone_outlined, u.mobile),
                        _infoRowEllipsis(
                            Icons.phone_android_outlined, u.imei),
                        _infoRow(Icons.business_outlined, u.loanBy),
                        _infoRow(Icons.calendar_today_outlined, date),
                        const SizedBox(height: 8),
                        // Status badge
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: statusColor.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                                color: statusColor.withOpacity(0.4),
                                width: 1),
                          ),
                          child: RichText(
                            text: TextSpan(
                              style: const TextStyle(fontSize: 12),
                              children: [
                                const TextSpan(
                                  text: 'Status : ',
                                  style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: _kMuted),
                                ),
                                TextSpan(
                                  text: statusLabel,
                                  style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      color: statusColor),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    children: [
                      // QR Code
                      GestureDetector(
                        onTap: () => c.openUserQr(u),
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.qr_code_2,
                              size: 36, color: Colors.black),
                        ),
                      ),
                      const SizedBox(height: 8),

                      // Photo — tap to edit
                      GestureDetector(
                        onTap: () {
                          Get.to(
                            () => EditKeyScreen(
                              title: "Edit Customer",
                              entry: _entryFromUserV2(u),
                              keyId: u.keyId,
                              deviceId: u.deviceId,
                            ),
                            arguments: {"user": u},
                          );
                        },
                        child: Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Container(
                                width: 62,
                                height: 68,
                                color: const Color(0xFF1A2535),
                                child: imageUrl == null
                                    ? const Icon(
                                        Icons.person_outline,
                                        size: 28,
                                        color: _kMuted,
                                      )
                                    : Image.network(
                                        imageUrl,
                                        fit: BoxFit.cover,
                                        errorBuilder: (_, __, ___) =>
                                            const Icon(Icons.broken_image,
                                                size: 28, color: _kMuted),
                                        loadingBuilder:
                                            (context, child, progress) {
                                          if (progress == null) return child;
                                          return const Center(
                                            child: SizedBox(
                                              width: 14,
                                              height: 14,
                                              child:
                                                  CircularProgressIndicator(
                                                      strokeWidth: 2,
                                                      color: _kBlueDark),
                                            ),
                                          );
                                        },
                                      ),
                              ),
                            ),
                            // Edit overlay icon
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                padding: const EdgeInsets.all(3),
                                decoration: BoxDecoration(
                                  color: _kBlue,
                                  borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(6),
                                    bottomRight: Radius.circular(8),
                                  ),
                                ),
                                child: const Icon(Icons.edit,
                                    size: 11, color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 12),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Info Row with icon ──────────────────────────────────────────────────────
  Widget _infoRow(IconData icon, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, size: 14, color: Colors.white),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 13, color: _kText),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRowEllipsis(IconData icon, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, size: 14, color: Colors.white),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 13, color: _kText),
            ),
          ),
        ],
      ),
    );
  }

  // ── Helpers ─────────────────────────────────────────────────────────────────
  String _statusLabel(UserStatus s) {
    switch (s) {
      case UserStatus.active:  return 'Active';
      case UserStatus.pending: return 'Pending';
      case UserStatus.locked:  return 'Lock';
      case UserStatus.removed: return 'Remove';
    }
  }

  Color _statusColor(UserStatus s) {
    switch (s) {
      case UserStatus.active:  return _kGreen;
      case UserStatus.pending: return const Color(0xFFF59E0B);
      case UserStatus.locked:  return const Color(0xFFE85D04);
      case UserStatus.removed: return const Color(0xFFEF4444);
    }
  }
}

// ─────────────────────────────────────────
//  Vertical Dashed Divider
// ─────────────────────────────────────────
class VerticalDashedDivider extends StatelessWidget {
  final double height;
  final Color color;

  const VerticalDashedDivider({
    super.key,
    this.height = 80,
    this.color = _kCardBorder,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(
          12,
          (index) =>
              Container(width: 1.2, height: 6, color: color),
        ),
      ),
    );
  }
}

NewKeyEntry _entryFromUserV2(dynamic u) {
  final t = (u.deviceType ?? u.keyType ?? "").toString().toUpperCase();
  if (t.contains("IPHONE") || t.contains("IOS")) return NewKeyEntry.iphone;
  if (t.contains("RUNNING")) return NewKeyEntry.running;
  return NewKeyEntry.android;
}