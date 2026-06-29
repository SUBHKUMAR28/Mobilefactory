
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:mobilefactory/app/routes/app_routes.dart';
// import 'package:mobilefactory/modules/customer_listing/customer_listing_v2_page.dart';
// import 'package:mobilefactory/modules/notifications/notification_page.dart';
// import 'package:mobilefactory/modules/retailer/Add_new_key/new_key_controller.dart';
// import 'package:mobilefactory/modules/retailer/Add_new_key/new_key_screen.dart';
// import 'package:mobilefactory/modules/retailer/dashboard/retailer_dashboard_controller.dart';
// import 'package:mobilefactory/modules/retailer/key_balance/key_transactions_page.dart';
// import 'package:mobilefactory/modules/retailer/total_user/key_details_page.dart';

// enum NewKeyEntry { android, running, iphone }

// // ─── GLOBAL COLORS ────────────────────────────────────────────────────────────
// const _kOrange      = Color(0xFFE85D04);
// const _kOrangeLight = Color(0xFFFF7A2F);
// const _kBg          = Color(0xFFFFF5EE);
// const _kCard        = Colors.white;
// const _kNavy        = Color(0xFF0B2A76);

// class RetailerDashboard extends StatefulWidget {
//   const RetailerDashboard({super.key});

//   @override
//   State<RetailerDashboard> createState() => _RetailerDashboardState();
// }

// class _RetailerDashboardState extends State<RetailerDashboard> {
//   @override
//   Widget build(BuildContext context) {
//     final c = Get.put(RetailerDashboardController());

//     return Scaffold(
//       backgroundColor: _kBg,
//       body: RefreshIndicator(
//         color: _kOrange,
//         onRefresh: () => c.refreshAll(),
//         child: CustomScrollView(
//           physics: const AlwaysScrollableScrollPhysics(),
//           slivers: [
//             // ── HEADER (chota) ──────────────────────────────────────────
//             SliverToBoxAdapter(child: _DashHeader(c: c)),

//             // ── BODY ───────────────────────────────────────────────────
//             SliverToBoxAdapter(
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 14),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [

//                     // BANNER
//                     const SizedBox(height: 14),
//                     BannerCarousel(),

//                     // ── QUICK ACTIONS (3 cards: Add New Key, Customer List, Add Running Key) ──
//                     const SizedBox(height: 22),
//                     _SectionLabel("QUICK ACTIONS"),
//                     const SizedBox(height: 22),
//                     _QuickActionsRow(c: c),

//                     // ── ANDROID KEY & RUNNING KEY ──────────────────────
//                     const SizedBox(height: 22),
//                     _SectionLabel("ANDROID KEY & RUNNING KEY"),
//                     const SizedBox(height: 22),

//                     Obx(() => _KeyCard(
//                           iconPath: "assets/icons/android_new.svg",
//                           iconBg: const Color(0xFFE6F4EA),
//                           iconStroke: const Color(0xFF1B8A4C),
//                           label: "Android Key",
//                           total: c.androidKeyTotal.value,
//                           active: c.androidKeyActive.value,
//                           lock: c.androidKeyLock.value,
//                           remove: c.androidKeyRemove.value,
//                           pending: c.androidKeyPending.value,
//                         )),
//                     const SizedBox(height: 12),
//                     Obx(() => _KeyCard(
//                           iconPath: "assets/icons/android_new.svg",
//                           iconBg: const Color(0xFFFFF1E6),
//                           iconStroke: _kOrange,
//                           label: "Running Key",
//                           total: c.runningKeyTotal.value,
//                           active: c.runningKeyActive.value,
//                           lock: c.runningKeyLock.value,
//                           remove: c.runningKeyRemove.value,
//                           pending: c.runningKeyPending.value,
//                         )),

//                     // ── 4 STAT CARDS ───────────────────────────────────
//                     const SizedBox(height: 22),
//                     _DeviceKeyStatsRow(c: c),

//                     const SizedBox(height: 40),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ─── HEADER (CHOTA) ───────────────────────────────────────────────────────────
// class _DashHeader extends StatelessWidget {
//   final RetailerDashboardController c;
//   RetailerDashboardController get controller =>
//     Get.find<RetailerDashboardController>();
//   const _DashHeader({required this.c});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           colors: [_kOrange, _kOrangeLight],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//       ),
//       padding: EdgeInsets.only(
//         top: MediaQuery.of(context).padding.top + 6, // ← chota (12 se 6)
//         left: 14,
//         right: 14,
//         bottom: 10,                                   // ← chota (16 se 10)
//       ),
//       child: Row(
//         children: [
//           // Profile avatar
//           GestureDetector(
//             onTap: () => Get.toNamed(AppRoutes.RETAIL_ACCOUNT_PAGE),
//             child: Obx(() {
//               final img = c.profileImage.value;
//               return CircleAvatar(
//                 radius: 20,                           // ← chota (26 se 20)
//                 backgroundColor: Colors.white.withOpacity(0.25),
//                 backgroundImage: (img.isNotEmpty && img.startsWith("http"))
//                     ? NetworkImage(img)
//                     : const AssetImage("assets/images/profile.png")
//                         as ImageProvider,
//                 child: (img.isEmpty)
//                     ? Text(
//                         c.name.value.isNotEmpty
//                             ? c.name.value[0].toUpperCase()
//                             : "U",
//                         style: const TextStyle(
//                           color: Colors.white,
//                           fontWeight: FontWeight.bold,
//                           fontSize: 16,
//                         ),
//                       )
//                     : null,
//               );
//             }),
//           ),
//           const SizedBox(width: 10),

//           // Name + email
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Obx(() => Text(
//                       "Hi, ${c.name.value}",
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 16,               // ← chota (19 se 16)
//                         fontWeight: FontWeight.w800,
//                         letterSpacing: 0.2,
//                       ),
//                     )),
//                 const SizedBox(height: 2),
//                 Obx(() => Text(
//                       c.email.value,
//                       style: TextStyle(
//                         color: Colors.white.withOpacity(0.88),
//                         fontSize: 11,              // ← chota (12.5 se 11)
//                       ),
//                     )),
//               ],
//             ),
//           ),

//           // // Notification bell
//           GestureDetector(
//   onTap: () async {
//     await controller.refreshData();
//   },
//   child: Container(
//     width: 38,
//     height: 38,
//     decoration: BoxDecoration(
//       color: Colors.white.withOpacity(0.18),
//       shape: BoxShape.circle,
//       border: Border.all(
//         color: Colors.white.withOpacity(0.35),
//         width: 1,
//       ),
//     ),
//     child: const Icon(
//       Icons.refresh,
//       color: Colors.white,
//       size: 19,
//     ),
//   ),
// )
//           // Stack(
//           //   alignment: Alignment.topRight,
//           //   children: [
//           //     GestureDetector(
//           //       onTap: () => Get.to(NotificationPage()),
//           //       child: Container(
//           //         width: 38,                        // ← chota (44 se 38)
//           //         height: 38,
//           //         decoration: BoxDecoration(
//           //           color: Colors.white.withOpacity(0.18),
//           //           shape: BoxShape.circle,
//           //           border: Border.all(
//           //               color: Colors.white.withOpacity(0.35), width: 1),
//           //         ),
//           //         child: const Icon(
//           //           Icons.notifications_outlined,
//           //           color: Colors.white,
//           //           size: 19,                       // ← chota (22 se 19)
//           //         ),
//           //       ),
//           //     ),
//           //     Positioned(
//           //       top: 0,
//           //       right: 0,
//           //       child: Container(
//           //         width: 16,
//           //         height: 16,
//           //         decoration: BoxDecoration(
//           //           color: Colors.red.shade600,
//           //           shape: BoxShape.circle,
//           //           border: Border.all(color: Colors.white, width: 1.5),
//           //         ),
//           //         child: const Center(
//           //           child: Text("0",
//           //               style: TextStyle(color: Colors.white, fontSize: 8)),
//           //         ),
//           //       ),
//           //     ),
//           //   ],
//           // ),
//         ],
//       ),
//     );
//   }
// }

// // ─── SECTION LABEL ────────────────────────────────────────────────────────────
// class _SectionLabel extends StatelessWidget {
//   final String text;
//   const _SectionLabel(this.text);

//   @override
//   Widget build(BuildContext context) => Text(
//         text,
//         style: const TextStyle(
//           color: _kOrange,
//           fontSize: 12.5,
//           fontWeight: FontWeight.w800,
//           letterSpacing: 0.7,
//         ),
//       );
// }

// // ─── QUICK ACTIONS (Add New Key | Customer List | Add Running Key) ─────────────
// class _QuickActionsRow extends StatelessWidget {
//   final RetailerDashboardController c;
//   const _QuickActionsRow({required this.c});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         // Add New Key
//         Expanded(
//           child: _QACard(
//             title: "Add New Key",
//             iconPath: "assets/icons/android_new.svg",
//             iconBg: const Color(0xFFE6F4EA),
//             onTap: () => openNewKey(NewKeyEntry.android, "Add Android Key"),
//           ),
//         ),
//         const SizedBox(width: 10),

//         // ── Customer List (iPhone ki jagah) ──
//         Expanded(
//           child: _QACard(
//             title: "Customer List",
//             iconPath: "assets/icons/total_user.svg",
//             iconBg: const Color(0xFFFFF0E6),
//             onTap: () => Get.to(
//               CustomerListingV2Page(title: "All Customers"),
//               arguments: {"type": "total", "deviceType": "ALL", "key_type": 0},
//             ),
//           ),
//         ),
//         const SizedBox(width: 10),

//         // Add Running Key
//         Expanded(
//           child: _QACard(
//             title: "Add Running Key",
//             iconPath: "assets/icons/android_new.svg",
//             iconBg: const Color(0xFFFFF1E6),
//             onTap: () => openNewKey(NewKeyEntry.running, "Add Running Key"),
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _QACard extends StatelessWidget {
//   final String title;
//   final String iconPath;
//   final Color iconBg;
//   final VoidCallback onTap;

//   const _QACard({
//     required this.title,
//     required this.iconPath,
//     required this.iconBg,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         height: 108,
//         decoration: BoxDecoration(
//           color: _kCard,
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(color: const Color(0xFFFFE0CC), width: 1),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.orange.withOpacity(0.07),
//               blurRadius: 10,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Container(
//               width: 48,
//               height: 48,
//               decoration: BoxDecoration(
//                 color: iconBg,
//                 borderRadius: BorderRadius.circular(14),
//               ),
//               child: Center(
//                 child: SvgPicture.asset(iconPath, width: 28, height: 28),
//               ),
//             ),
//             const SizedBox(height: 22),
//             Text(
//               title,
//               textAlign: TextAlign.center,
//               style: const TextStyle(
//                 fontSize: 11.5,
//                 fontWeight: FontWeight.w700,
//                 color: _kNavy,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ─── KEY STAT CARD ────────────────────────────────────────────────────────────
// class _KeyCard extends StatelessWidget {
//   final String iconPath;
//   final Color iconBg;
//   final Color iconStroke;
//   final String label;
//   final int total;
//   final int active;
//   final int lock;
//   final int remove;
//   final int pending;

//   const _KeyCard({
//     required this.iconPath,
//     required this.iconBg,
//     required this.iconStroke,
//     required this.label,
//     required this.total,
//     required this.active,
//     required this.lock,
//     required this.remove,
//     required this.pending,
//   });

//   Map<String, dynamic> _listArgs(String statusType) {
//     int keyType = label == "Android Key" ? 1 : 2;
//     return {"type": statusType.toLowerCase(), "key_type": keyType};
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: _kCard,
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(color: const Color(0xFFFFE0CC), width: 1),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.orange.withOpacity(0.07),
//             blurRadius: 12,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//       child: Column(
//         children: [
//           Row(
//             children: [
//               Container(
//                 width: 36,
//                 height: 36,
//                 decoration: BoxDecoration(
//                   color: iconBg,
//                   borderRadius: BorderRadius.circular(10),
//                   border: Border.all(
//                       color: iconStroke.withOpacity(0.35), width: 1.2),
//                 ),
//                 child: Center(
//                   child: SvgPicture.asset(iconPath, width: 20, height: 20),
//                 ),
//               ),
//               const SizedBox(width: 10),
//               Text(
//                 label,
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w800,
//                   color: _kNavy,
//                 ),
//               ),
//               const Spacer(),
//               Text(
//                 total.toString(),
//                 style: const TextStyle(
//                   fontSize: 22,
//                   fontWeight: FontWeight.w900,
//                   color: Colors.black87,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 12),
//           Container(
//             padding: const EdgeInsets.symmetric(vertical: 10),
//             decoration: BoxDecoration(
//               color: const Color(0xFFF8F9FF),
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Row(
//               children: [
//                 _sub("Active", active, const Color(0xFF1B8A4C), () {
//                   Get.to(() => CustomerListingV2Page(),
//                       arguments: _listArgs("ACTIVE"));
//                 }),
//                 _sub("Lock", lock, _kOrange, () {
//                   Get.to(() => CustomerListingV2Page(),
//                       arguments: _listArgs("LOCK"));
//                 }),
//                 _sub("Remove", remove, const Color(0xFFD32F2F), () {
//                   Get.to(() => CustomerListingV2Page(),
//                       arguments: _listArgs("REMOVE"));
//                 }),
//                 _sub("Pending", pending, const Color(0xFF2D5BE3), () {
//                   Get.to(() => CustomerListingV2Page(),
//                       arguments: _listArgs("PENDING"));
//                 }),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _sub(String lbl, int val, Color col, VoidCallback onTap) {
//     return Expanded(
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(8),
//         child: Padding(
//           padding: const EdgeInsets.symmetric(vertical: 4),
//           child: Column(
//             children: [
//               Text(lbl,
//                   style: const TextStyle(
//                       fontSize: 10.5,
//                       color: Colors.black45,
//                       fontWeight: FontWeight.w600)),
//               const SizedBox(height: 5),
//               Text(val.toString(),
//                   style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.w800,
//                       color: col)),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ─── 4 STAT CARDS ─────────────────────────────────────────────────────────────
// class _DeviceKeyStatsRow extends StatelessWidget {
//   final RetailerDashboardController c;
//   const _DeviceKeyStatsRow({required this.c});

//   @override
//   Widget build(BuildContext context) {
//     return Obx(() => Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Expanded(
//               child: _StatCard(
//                 iconPath: "assets/icons/android2.svg",
//                 iconBg: const Color(0xFFEAF7ED),
//                 label: "Key\nBalance",
//                 value: c.keyBalance.value.toString(),
//                 valueColor: const Color(0xFF0E8345),
//                 borderColor: const Color(0xFFB2DFCA),
//                 onTap: () => Get.to(KeyTransactionsPage()),
//               ),
//             ),
//             const SizedBox(width: 7),
//             Expanded(
//               child: _StatCard(
//                 iconPath: "assets/icons/android_new.svg",
//                 iconBg: const Color(0xFFFFF1E6),
//                 label: "Used\nKey",
//                 value: (c.androidKeyTotal.value + c.runningKeyTotal.value).toString(),
//                 valueColor: _kOrange,
//                 borderColor: const Color(0xFFFFD0B0),
//                 onTap: () => Get.to(
//                   CustomerListingV2Page(title: "Used Keys"),
//                   arguments: {"type": "total", "deviceType": "ALL", "key_type": 0},
//                 ),
//               ),
//             ),
//             const SizedBox(width: 7),
//             Expanded(
//               child: _StatCard(
//                 iconPath: "assets/icons/total_user.svg",
//                 iconBg: const Color(0xFFE8F0FF),
//                 label: "Total\nDevices",
//                 value: c.totalUsers.value.toString(),
//                 valueColor: const Color(0xFF2D5BE3),
//                 borderColor: const Color(0xFFB8CCFF),
//                 onTap: () => Get.to(
//                   CustomerListingV2Page(title: "Total Devices"),
//                   arguments: {"type": "active_pending", "deviceType": "ALL", "key_type": 0},
//                 ),
//               ),
//             ),
//             const SizedBox(width: 7),
//             Expanded(
//               child: _StatCard(
//                 iconPath: "assets/icons/active_user.svg",
//                 iconBg: const Color(0xFFE6F4EA),
//                 label: "Active\nDevices",
//                 value: c.activeUsers.value.toString(),
//                 valueColor: const Color(0xFF1B8A4C),
//                 borderColor: const Color(0xFFB2DFCA),
//                 onTap: () => Get.to(
//                   CustomerListingV2Page(title: "Active Devices"),
//                   arguments: {"type": "active", "deviceType": "ALL", "key_type": 0},
//                 ),
//               ),
//             ),
//           ],
//         ));
//   }
// }

// class _StatCard extends StatelessWidget {
//   final String iconPath;
//   final Color iconBg;
//   final String label;
//   final String value;
//   final Color valueColor;
//   final Color borderColor;
//   final VoidCallback onTap;

//   const _StatCard({
//     required this.iconPath,
//     required this.iconBg,
//     required this.label,
//     required this.value,
//     required this.valueColor,
//     required this.borderColor,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         decoration: BoxDecoration(
//           color: _kCard,
//           borderRadius: BorderRadius.circular(14),
//           border: Border.all(color: borderColor, width: 1.2),
//           boxShadow: [
//             BoxShadow(
//               color: valueColor.withOpacity(0.08),
//               blurRadius: 8,
//               offset: const Offset(0, 3),
//             ),
//           ],
//         ),
//         padding: const EdgeInsets.all(9),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Container(
//                   width: 28,
//                   height: 28,
//                   decoration: BoxDecoration(
//                     color: iconBg,
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child:
//                       Center(child: SvgPicture.asset(iconPath, width: 16, height: 16)),
//                 ),
//                 Icon(Icons.arrow_outward_rounded,
//                     size: 12, color: valueColor.withOpacity(0.6)),
//               ],
//             ),
//             const SizedBox(height: 8),
//             Text(value,
//                 style: TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.w900,
//                     color: valueColor,
//                     height: 1)),
//             const SizedBox(height: 3),
//             Text(label,
//                 style: const TextStyle(
//                     fontSize: 9.5,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.black54,
//                     height: 1.2)),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ─── BANNER CAROUSEL ──────────────────────────────────────────────────────────
// class BannerCarousel extends StatelessWidget {
//   const BannerCarousel({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final c = Get.find<RetailerDashboardController>();
//     return Column(
//       children: [
//         SizedBox(
//           height: 190,
//           child: Obx(() {
//             final banners = c.bannerList;
//             return PageView.builder(
//               controller: c.pageController,
//               itemCount: banners.isEmpty ? 1 : banners.length,
//               onPageChanged: (i) => c.currentBanner.value = i,
//               itemBuilder: (_, i) {
//                 final img =
//                     banners.isEmpty ? "assets/images/logo.png" : banners[i];
//                 return _BannerCard(imagePath: img);
//               },
//             );
//           }),
//         ),
//         const SizedBox(height: 22),
//         Obx(() {
//           final total = c.bannerList.isEmpty ? 1 : c.bannerList.length;
//           return Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: List.generate(total, (i) {
//               final active = c.currentBanner.value == i;
//               return AnimatedContainer(
//                 duration: const Duration(milliseconds: 300),
//                 margin: const EdgeInsets.symmetric(horizontal: 3),
//                 width: active ? 22 : 7,
//                 height: 7,
//                 decoration: BoxDecoration(
//                   color: active ? _kOrange : Colors.grey.withOpacity(0.3),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               );
//             }),
//           );
//         }),
//       ],
//     );
//   }
// }

// class _BannerCard extends StatelessWidget {
//   final String imagePath;
//   const _BannerCard({required this.imagePath});

//   @override
//   Widget build(BuildContext context) {
//     final isNet = imagePath.startsWith("http");
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(20),
//         child: isNet
//             ? Image.network(imagePath,
//                 fit: BoxFit.cover,
//                 width: double.infinity,
//                 loadingBuilder: (_, child, prog) =>
//                     prog == null ? child : const Center(child: CircularProgressIndicator()),
//                 errorBuilder: (_, __, ___) =>
//                     Image.asset("assets/images/lock_pe.png", fit: BoxFit.cover))
//             : Image.asset(imagePath, fit: BoxFit.cover, width: double.infinity),
//       ),
//     );
//   }
// }

// // ─── OPEN NEW KEY ─────────────────────────────────────────────────────────────
// void openNewKey(NewKeyEntry entry, String title) {
//   Get.to(
//     () => NewKeyScreen(entry: entry, title: title),
//     binding: BindingsBuilder(() {
//       Get.put(NewKeyController(entry: entry), tag: entry.name);
//     }),
//   );
// }

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:mobilefactory/app/routes/app_routes.dart';
import 'package:mobilefactory/modules/customer_listing/customer_listing_v2_page.dart';
import 'package:mobilefactory/modules/retailer/Add_new_key/new_key_controller.dart';
import 'package:mobilefactory/modules/retailer/Add_new_key/new_key_screen.dart';
import 'package:mobilefactory/modules/retailer/dashboard/retailer_dashboard_controller.dart';
import 'package:mobilefactory/modules/retailer/key_balance/key_transactions_page.dart';
import 'package:mobilefactory/modules/distributor/total_retailer/total_retailer_list_page.dart';
enum NewKeyEntry { android, running, iphone }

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

class RetailerDashboard extends StatefulWidget {
  const RetailerDashboard({super.key});

  @override
  State<RetailerDashboard> createState() => _RetailerDashboardState();
}

class _RetailerDashboardState extends State<RetailerDashboard> {
  @override
  Widget build(BuildContext context) {
    final c = Get.isRegistered<RetailerDashboardController>()
        ? Get.find<RetailerDashboardController>()
        : Get.put(RetailerDashboardController());

    return Scaffold(
      backgroundColor: _kBg,
      body: RefreshIndicator(
        color: _kBlueDark,
        onRefresh: () => c.refreshAll(),
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(child: _DashHeader(c: c)),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 14),
                    BannerCarousel(),

                    const SizedBox(height: 14),
                    _SectionLabel("QUICK ACTIONS"),
                    const SizedBox(height: 10),
                    _QuickActionsRow(c: c),

                    const SizedBox(height: 11),
                    _SectionLabel("ANDROID KEY & RUNNING KEY"),
                    const SizedBox(height: 11),

                    // Obx(() => _KeyCard(
                    //       iconPath: "assets/icons/android_new.svg",
                    //       iconBg: const Color(0xFF0E2A1E),
                    //       iconStroke: _kGreen,
                    //       label: "New Devices ",
                    //       total: c.androidKeyTotal.value,
                    //       active: c.androidKeyActive.value,
                    //       lock: c.androidKeyLock.value,
                    //       remove: c.androidKeyRemove.value,
                    //       pending: c.androidKeyPending.value,
                    //     )),
                    // const SizedBox(height: 12),
                    // Obx(() => _KeyCard(
                    //       iconPath: "assets/icons/android_new.svg",
                    //       iconBg: const Color(0xFF0E1A3A),
                    //       iconStroke: _kBlue,
                    //       label: "Running Devices",
                    //       total: c.runningKeyTotal.value,
                    //       active: c.runningKeyActive.value,
                    //       lock: c.runningKeyLock.value,
                    //       remove: c.runningKeyRemove.value,
                    //       pending: c.runningKeyPending.value,
                    //     )),
                    // New Devices Card
                    Obx(() => _KeyCard(
                          iconPath: "assets/icons/android_new.svg",
                          iconBg: const Color(0xFF0E2A1E),
                          iconStroke: _kGreen,
                          label: "New Devices",
                          total: c.androidKeyTotal.value,
                          active: c.androidKeyActive.value,
                          lock: c.androidKeyLock.value,
                          remove: c.androidKeyRemove.value,
                          pending: c.androidKeyPending.value,
                          keyType: 1, // ← New Devices
                        )),
                    const SizedBox(height: 12),

                    // Running Devices Card
                    Obx(() => _KeyCard(
                          iconPath: "assets/icons/android_new.svg",
                          iconBg: const Color(0xFF0E1A3A),
                          iconStroke: _kBlue,
                          label: "Running Devices",
                          total: c.runningKeyTotal.value,
                          active: c.runningKeyActive.value,
                          lock: c.runningKeyLock.value,
                          remove: c.runningKeyRemove.value,
                          pending: c.runningKeyPending.value,
                          keyType: 2, // ← Running Devices
                        )),
                    const SizedBox(height: 16),
                    // _SubRetailerCard(c: c),
                        Obx(() {
                          final userType = c.userType.value; // controller mein userType hoga
                          if (userType == 'retailer') return const SizedBox.shrink();
                          return _SubRetailerCard(c: c);
                        }),

                    const SizedBox(height:28),
                    _DeviceKeyStatsRow(c: c),
                    const SizedBox(height:28),
                    
// const SizedBox(height: 22),
// _SectionLabel("SUB RETAILER"),
// const SizedBox(height: 22),
 // ✅ c: c pass karo
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// subretailer card
// class _SubRetailerCard extends StatelessWidget {
//   final RetailerDashboardController c;
//   const _SubRetailerCard({required this.c});

//   @override
//   Widget build(BuildContext context) {
//     return Theme(
//       data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
//       child: Container(
//         decoration: BoxDecoration(
//           color: _kCard,
//           borderRadius: BorderRadius.circular(18),
//           border: Border.all(color: _kCardBorder),
//         ),
//         child: Obx(() => ExpansionTile(
//           tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
//           childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 2),
//           iconColor: const Color.fromARGB(255, 249, 250, 250),
//           collapsedIconColor: _kBlueDark,
//          title: Row(
//   children: [
//     Container(
//       width: 44,
//       height: 40,
//       decoration: BoxDecoration(
//         color: const Color(0xFF0E1A3A), // same as running devices
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(
//           color: _kBlue.withOpacity(0.4),
//           width: 1.2,
//         ),
//       ),
//       child: Center(
//         child: SvgPicture.asset(
//           "assets/icons/active_user.svg",
//           width: 26,
//           height: 26,
//           colorFilter: ColorFilter.mode(
//             const Color.fromARGB(255, 56, 158, 48).withOpacity(0.85),
//             BlendMode.srcIn,
//           ),
//         ),
//       ),
//     ),

//     const SizedBox(width: 14),

//     const Text(
//       "Sub Retailer",
//       style: TextStyle(
//         color: _kText, // same as running devices
//         fontSize: 16,
//         fontWeight: FontWeight.w800,
//       ),
//     ),
//   ],

// ),
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: [
//                 _subStat(
//                   "Total",
//                    c.totalSubRetailer.value,
//                   const Color.fromARGB(255, 246, 246, 247),
//                   onTap: () => Get.to(
//                     () => TotalRetailerListPage(title: "Total Sub-Retailer"),
//                   ),
//                 ),
//                 _subStat(
//                   "Active",
//                   c.activeSubRetailer.value,
//                   const Color.fromARGB(255, 249, 250, 250),
//                   onTap: () => Get.to(
//                     () => TotalRetailerListPage(title: "Active Sub-Retailer"),
//                   ),
//                 ),
//                 _subStat(
//                   "Inactive",
//                   c.deActiveSubRetailer.value,
//                   const Color.fromARGB(255, 251, 251, 251),
//                   onTap: () => Get.to(
//                     () => TotalRetailerListPage(title: "Inactive Sub-Retailer"),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         )),
//       ),
//     );
//   }

//   Widget _subStat(String label, int value, Color color, {VoidCallback? onTap}) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Column(
//         children: [
//           Text(value.toString(),
//               style: TextStyle(
//                   fontSize: 20, fontWeight: FontWeight.w800, color: color)),
//           const SizedBox(height: 4),
//           Text(label, style: const TextStyle(fontSize: 10, color: Color.fromARGB(255, 252, 253, 253))),
//         ],
//       ),
//     );
//   }
// }
class _SubRetailerCard extends StatefulWidget {
  final RetailerDashboardController c;
  const _SubRetailerCard({required this.c});

  @override
  State<_SubRetailerCard> createState() => _SubRetailerCardState();
}

class _SubRetailerCardState extends State<_SubRetailerCard>
    with SingleTickerProviderStateMixin {
  bool _expanded = false;
  late AnimationController _animCtrl;
  late Animation<double> _expandAnim;

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );
    _expandAnim = CurvedAnimation(
      parent: _animCtrl,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() => _expanded = !_expanded);
    _expanded ? _animCtrl.forward() : _animCtrl.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.c;

    return Container(
      decoration: BoxDecoration(
        color: _kCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _kCardBorder, width: 1),
        boxShadow: [
          BoxShadow(
            color: _kBlue.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Obx(() => Column(
            children: [
              GestureDetector(
                onTap: _toggle,
                behavior: HitTestBehavior.opaque,
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 40,
                      decoration: BoxDecoration(
                        color: const Color(0xFF0E1A3A),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _kBlue.withOpacity(0.4),
                          width: 1.2,
                        ),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          "assets/icons/active_user.svg",
                          width: 25,
                          height: 25,
                          colorFilter: ColorFilter.mode(
                            const Color.fromARGB(255, 67, 179, 55)
                                .withOpacity(0.85),
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text(
                        "Sub Retailer",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: _kText,
                        ),
                      ),
                    ),
                    Text(
                      c.totalSubRetailer.value.toString(),
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        color: _kText,
                      ),
                    ),
                    const SizedBox(width: 8),
                    AnimatedRotation(
                      turns: _expanded ? 0.5 : 0,
                      duration: const Duration(milliseconds: 250),
                      child: const Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: _kMuted,
                        size: 22,
                      ),
                    ),
                  ],
                ),
              ),

              SizeTransition(
                sizeFactor: _expandAnim,
                axisAlignment: -1,
                child: Column(
                  children: [
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1A2B45),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          _subStat(
                            "Total",
                            c.totalSubRetailer.value,
                            Colors.white,
                            onTap: () => Get.to(
                              () => TotalRetailerListPage(
                                title: "Total Sub-Retailer",
                              ),
                            ),
                          ),
                          _subStat(
                            "Active",
                            c.activeSubRetailer.value,
                            Colors.white,
                            onTap: () => Get.to(
                              () => TotalRetailerListPage(
                                title: "Active Sub-Retailer",
                              ),
                            ),
                          ),
                          _subStat(
                            "Inactive",
                            c.deActiveSubRetailer.value,
                            Colors.white,
                            onTap: () => Get.to(
                              () => TotalRetailerListPage(
                                title: "Inactive Sub-Retailer",
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          )),
    );
  }

  Widget _subStat(String label, int value, Color color, {VoidCallback? onTap}) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Column(
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 11.5,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                value.toString(),
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── HEADER ────────────────────────────────────────────────────────────────────
class _DashHeader extends StatelessWidget {
  final RetailerDashboardController c;
  RetailerDashboardController get controller =>
      Get.find<RetailerDashboardController>();
  const _DashHeader({required this.c});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0F1E3D), Color(0xFF162B56)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border(
          bottom: BorderSide(color: Color(0xFF1A6FC4), width: 1.5),
        ),
      ),
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 6,
        left: 14,
        right: 14,
        bottom: 10,
      ),
      child: Row(
        children: [
          // Profile avatar
          GestureDetector(
            onTap: () => Get.toNamed(AppRoutes.RETAIL_ACCOUNT_PAGE),
            child: Obx(() {
              final img = c.profileImage.value;
              return Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF1A3A6A),
                  border: Border.all(color: _kBlue, width: 1.5),
                  boxShadow: [
                    BoxShadow(
                      color: _kBlueDark.withOpacity(0.25),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: ClipOval(
                  child: (img.isNotEmpty && img.startsWith("http"))
                      ? Image.network(img, fit: BoxFit.cover)
                      : Center(
                          child: Text(
                            c.name.value.isNotEmpty
                                ? c.name.value[0].toUpperCase()
                                : "U",
                            style: const TextStyle(
                              color: _kText,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                ),
              );
            }),
          ),
          const SizedBox(width: 10),

          // Name + email
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Obx(() => Text(
                      "Hi, ${c.name.value}",
                      style: const TextStyle(
                        color: _kText,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.2,
                      ),
                    )),
                const SizedBox(height: 2),
                Obx(() => Text(
                      c.email.value,
                      style: const TextStyle(
                        color: _kMuted,
                        fontSize: 11,
                      ),
                    )),
              ],
            ),
          ),

          // Refresh button
          GestureDetector(
            onTap: () async => await controller.refreshData(),
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: const Color(0xFF1A2A4A),
                shape: BoxShape.circle,
                border: Border.all(color: _kBlue.withOpacity(0.5), width: 1),
              ),
              child: const Icon(Icons.refresh, color: _kBlueDark, size: 19),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── SECTION LABEL ─────────────────────────────────────────────────────────────
class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) => Text(
        text,
        style: const TextStyle(
          color: _kBlue,
          fontSize: 12.5,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.7,
        ),
      );
}

// ─── QUICK ACTIONS ─────────────────────────────────────────────────────────────
class _QuickActionsRow extends StatelessWidget {
  final RetailerDashboardController c;
  const _QuickActionsRow({required this.c});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _QACard(
            title: "Add New Key",
            iconPath: "assets/icons/android_new.svg",
            iconBg: const Color(0xFF0E2A1E),
            onTap: () => openNewKey(NewKeyEntry.android, "Add Android Key"),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _QACard(
            title: "Total Users",
            iconPath: "assets/icons/total_user.svg",
            iconBg: const Color(0xFF0E1A3A),
            onTap: () => Get.to(
              CustomerListingV2Page(title: "All Customers"),
              arguments: {"type": "total", "deviceType": "ALL", "key_type": 0},
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _QACard(
            title: "Add Running Key",
            iconPath: "assets/icons/android_new.svg",
            iconBg: const Color(0xFF0A1A30),
            onTap: () => openNewKey(NewKeyEntry.running, "Add Running Key"),
          ),
        ),
      ],
    );
  }
}

class _QACard extends StatelessWidget {
  final String title;
  final String iconPath;
  final Color iconBg;
  final VoidCallback onTap;

  const _QACard({
    required this.title,
    required this.iconPath,
    required this.iconBg,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 95,
        decoration: BoxDecoration(
          color: const Color(0xFF162236),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _kCardBorder, width: 1),
          boxShadow: [
            BoxShadow(
              color: _kBlue.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: _kBlue.withOpacity(0.2), width: 1),
              ),
              child: Center(
                child: SvgPicture.asset(
                  iconPath,
                  width: 25,
                  height: 25,
                  colorFilter: ColorFilter.mode(
                      const Color.fromARGB(255, 87, 178, 48).withOpacity(0.85), BlendMode.srcIn),
                ),
              ),
            ),
            const SizedBox(height:10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: _kText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── KEY CARD ──────────────────────────────────────────────────────────────────
// class _KeyCard extends StatelessWidget {
//   final String iconPath;
//   final Color iconBg;
//   final Color iconStroke;
//   final String label;
//   final int total, active, lock, remove, pending;

//   const _KeyCard({
//     required this.iconPath,
//     required this.iconBg,
//     required this.iconStroke,
//     required this.label,
//     required this.total,
//     required this.active,
//     required this.lock,
//     required this.remove,
//     required this.pending,
//   });

//   Map<String, dynamic> _listArgs(String statusType) {
//     int keyType = label == "Android Key" ? 1 : 2;
//     return {"type": statusType.toLowerCase(), "key_type": keyType};
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: _kCard,
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(color: _kCardBorder, width: 1),
//         boxShadow: [
//           BoxShadow(
//             color: _kBlue.withOpacity(0.08),
//             blurRadius: 12,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//       child: Column(
//         children: [
//           Row(
//             children: [
//               Container(
//                 width: 36,
//                 height: 36,
//                 decoration: BoxDecoration(
//                   color: iconBg,
//                   borderRadius: BorderRadius.circular(10),
//                   border: Border.all(
//                       color: iconStroke.withOpacity(0.4), width: 1.2),
//                 ),
//                 child: Center(
//                   child: SvgPicture.asset(iconPath, width: 20, height: 20),
//                 ),
//               ),
//               const SizedBox(width: 10),
//               Text(
//                 label,
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w800,
//                   color: _kText,
//                 ),
//               ),
//               const Spacer(),
//               Text(
//                 total.toString(),
//                 style: const TextStyle(
//                   fontSize: 22,
//                   fontWeight: FontWeight.w900,
//                   color: _kText,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 12),
//           Container(
//             padding: const EdgeInsets.symmetric(vertical: 10),
//             decoration: BoxDecoration(
//               color: const Color(0xFF0D1520),
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Row(
//               children: [
//                 _sub("Active", active, _kGreen, () {
//                   Get.to(() => CustomerListingV2Page(),
//                       arguments: _listArgs("ACTIVE"));
//                 }),
//                 _sub("Lock", lock, _kBlueDark, () {
//                   Get.to(() => CustomerListingV2Page(),
//                       arguments: _listArgs("LOCK"));
//                 }),
//                 _sub("Remove", remove, const Color(0xFFD32F2F), () {
//                   Get.to(() => CustomerListingV2Page(),
//                       arguments: _listArgs("REMOVE"));
//                 }),
//                 _sub("Pending", pending, const Color.fromARGB(255, 248, 227, 104), () {
//                   Get.to(() => CustomerListingV2Page(),
//                       arguments: _listArgs("PENDING"));
//                 }),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _sub(String lbl, int val, Color col, VoidCallback onTap) {
//     return Expanded(
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(8),
//         child: Padding(
//           padding: const EdgeInsets.symmetric(vertical: 4),
//           child: Column(
//             children: [
//               Text(lbl,
//                   style: TextStyle(
//                       fontSize: 10.5,
//                       color: _kMuted,
//                       fontWeight: FontWeight.w600)),
//               const SizedBox(height: 5),
//               Text(val.toString(),
//                   style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.w800,
//                       color: col)),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
// ─── KEY CARD (Expandable) ─────────────────────────────────────────────────────
class _KeyCard extends StatefulWidget {
  final String iconPath;
  final Color iconBg;
  final Color iconStroke;
  final String label;
  final int total, active, lock, remove, pending;
  final int keyType; // 1 = New Devices, 2 = Running Devices

  const _KeyCard({
    required this.iconPath,
    required this.iconBg,
    required this.iconStroke,
    required this.label,
    required this.total,
    required this.active,
    required this.lock,
    required this.remove,
    required this.pending,
    required this.keyType,
  });

  @override
  State<_KeyCard> createState() => _KeyCardState();
}

class _KeyCardState extends State<_KeyCard>
    with SingleTickerProviderStateMixin {
  bool _expanded = false;
  late AnimationController _animCtrl;
  late Animation<double> _expandAnim;

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );
    _expandAnim = CurvedAnimation(
      parent: _animCtrl,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() => _expanded = !_expanded);
    _expanded ? _animCtrl.forward() : _animCtrl.reverse();
  }

  Map<String, dynamic> _listArgs(String statusType) {
    return {
      "type": statusType.toLowerCase(),
      "key_type": widget.keyType,
      "deviceType": widget.keyType == 1 ? "NEW" : "RUNNING",
    };
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: _kCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _kCardBorder, width: 1),
        boxShadow: [
          BoxShadow(
            color: _kBlue.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical:8),
      child: Column(
        children: [
          // ── Header Row ──────────────────────────────────────────────
          GestureDetector(
            onTap: _toggle,
            behavior: HitTestBehavior.opaque,
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 40,
                  decoration: BoxDecoration(
                    color: widget.iconBg,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                        color: widget.iconStroke.withOpacity(0.4), width: 1.2),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      widget.iconPath,
                      width: 25,
                      height: 25,
                      colorFilter: ColorFilter.mode(
                          const Color.fromARGB(255, 67, 179, 55).withOpacity(0.85), BlendMode.srcIn),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    widget.label,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: _kText,
                    ),
                  ),
                ),
                Text(
                  widget.total.toString(),
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: _kText,
                  ),
                ),
                const SizedBox(width: 8),
                AnimatedRotation(
                  turns: _expanded ? 0.5 : 0,
                  duration: const Duration(milliseconds: 250),
                  child: const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: _kMuted,
                    size: 22,
                  ),
                ),
              ],
            ),
          ),

          // ── Expandable Stats Row ─────────────────────────────────────
          SizeTransition(
            sizeFactor: _expandAnim,
            axisAlignment: -1,
            child: Column(
              children: [
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A2B45),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      _sub(
                        "Active",
                        widget.active,
                        const Color.fromARGB(255, 251, 252, 252),
                        () => Get.to(
                          () => CustomerListingV2Page(
                              title: "${widget.label} - Active"),
                          arguments: _listArgs("ACTIVE"),
                        ),
                      ),
                      _sub(
                        "Lock",
                        widget.lock,
                        const Color.fromARGB(255, 253, 254, 254),
                        () => Get.to(
                          () => CustomerListingV2Page(
                              title: "${widget.label} - Lock"),
                          arguments: _listArgs("LOCK"),
                        ),
                      ),
                      _sub(
                        "Remove",
                        widget.remove,
                        const Color.fromARGB(255, 251, 249, 249),
                        () => Get.to(
                          () => CustomerListingV2Page(
                              title: "${widget.label} - Remove"),
                          arguments: _listArgs("REMOVE"),
                        ),
                      ),
                      _sub(
                        "Pending",
                        widget.pending,
                        const Color.fromARGB(255, 251, 250, 249),
                        () => Get.to(
                          () => CustomerListingV2Page(
                              title: "${widget.label} - Pending"),
                          arguments: _listArgs("PENDING"),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sub(String lbl, int val, Color col, VoidCallback onTap) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Column(
            children: [
              Text(
                lbl,
                style: const TextStyle(
                  fontSize: 11.5,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                val.toString(),
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: col,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
// // ─── 4 STAT CARDS ──────────────────────────────────────────────────────────────
// class _DeviceKeyStatsRow extends StatelessWidget {
//   final RetailerDashboardController c;
//   const _DeviceKeyStatsRow({required this.c});

//   @override
//   Widget build(BuildContext context) {
//     return Obx(() => Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Expanded(
//               child: _StatCard(
//                 iconPath: "assets/icons/android2.svg",
//                 iconBg: const Color(0xFF0E2A1E),
//                 label: "Key\nBalance",
//                 value: c.keyBalance.value.toString(),
//                 valueColor: _kGreen,
//                 borderColor: _kGreen.withOpacity(0.4),
//                 onTap: () => Get.to(KeyTransactionsPage()),
//               ),
//             ),
//             const SizedBox(width: 7),
//             Expanded(
//               child: _StatCard(
//                 iconPath: "assets/icons/android_new.svg",
//                 iconBg: const Color(0xFF0E1A3A),
//                 label: "Used\nKey",
//                 value: (c.androidKeyTotal.value + c.runningKeyTotal.value)
//                     .toString(),
//                 valueColor: _kBlueDark,
//                 borderColor: _kBlue.withOpacity(0.4),
//                 onTap: () => Get.to(
//                   CustomerListingV2Page(title: "Used Keys"),
//                   arguments: {
//                     "type": "total",
//                     "deviceType": "ALL",
//                     "key_type": 0
//                   },
//                 ),
//               ),
//             ),
//             const SizedBox(width: 7),
//             Expanded(
//               child: _StatCard(
//                 iconPath: "assets/icons/total_user.svg",
//                 iconBg: const Color(0xFF0A1230),
//                 label: "Total\nDevices",
//                 value: c.totalUsers.value.toString(),
//                 valueColor: _kOrangeBlue,
//                 borderColor: _kOrangeBlue.withOpacity(0.4),
//                 onTap: () => Get.to(
//                   CustomerListingV2Page(title: "Total Devices"),
//                   arguments: {
//                     "type": "active_pending",
//                     "deviceType": "ALL",
//                     "key_type": 0
//                   },
//                 ),
//               ),
//             ),
//             const SizedBox(width: 7),
//             Expanded(
//               child: _StatCard(
//                 iconPath: "assets/icons/active_user.svg",
//                 iconBg: const Color(0xFF0E2A1E),
//                 label: "Active\nDevices",
//                 value: c.activeUsers.value.toString(),
//                 valueColor: _kGreen,
//                 borderColor: _kGreen.withOpacity(0.4),
//                 onTap: () => Get.to(
//                   CustomerListingV2Page(title: "Active Devices"),
//                   arguments: {
//                     "type": "active",
//                     "deviceType": "ALL",
//                     "key_type": 0
//                   },
//                 ),
//               ),
//             ),
//           ],
//         ));
//   }
// }
class _DeviceKeyStatsRow extends StatelessWidget {
  final RetailerDashboardController c;
  const _DeviceKeyStatsRow({required this.c});

  @override
  Widget build(BuildContext context) {
    return Obx(() => Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _StatCard(
                iconPath: "assets/icons/android2.svg",
                iconBg: const Color(0xFF0E2A1E),
                label: "Key\nBalance",
                value: c.keyBalance.value.toString(),
                valueColor: _kGreen,
                borderColor: _kGreen.withOpacity(0.4),
                onTap: () => Get.to(KeyTransactionsPage()),
              ),
            ),
            const SizedBox(width: 7),
            Expanded(
              child: _StatCard(
                iconPath: "assets/icons/android_new.svg",
                iconBg: const Color(0xFF0E1A3A),
                label: "Used\nKey",
                value: (c.androidKeyTotal.value + c.runningKeyTotal.value).toString(),
                valueColor: _kBlueDark,
                borderColor: _kBlue.withOpacity(0.4),
                onTap: () => Get.to(
                  CustomerListingV2Page(title: "Used Keys"),
                  arguments: {"type": "total", "deviceType": "ALL", "key_type": 0},
                ),
              ),
            ),
            const SizedBox(width: 7),
            Expanded(
              child: _StatCard(
                iconPath: "assets/icons/total_user.svg",
                iconBg: const Color(0xFF0A1230),
                label: "Total\nDevices",
                value: c.totalUsers.value.toString(),
                valueColor: _kOrangeBlue,
                borderColor: _kOrangeBlue.withOpacity(0.4),
                onTap: () => Get.to(
                  CustomerListingV2Page(title: "Total Devices"),
                  arguments: {"type": "active_pending", "deviceType": "ALL", "key_type": 0},
                ),
              ),
            ),
            const SizedBox(width: 7),
            Expanded(
              child: _StatCard(
                iconPath: "assets/icons/active_user.svg",
                iconBg: const Color(0xFF0E2A1E),
                label: "Active\nDevices",
                value: c.activeUsers.value.toString(),
                valueColor: _kGreen,
                borderColor: _kGreen.withOpacity(0.4),
                onTap: () => Get.to(
                  CustomerListingV2Page(title: "Active Devices"),
                  arguments: {"type": "active", "deviceType": "ALL", "key_type": 0},
                ),
              ),
            ),
          ],
        ));
  }
}
// class _StatCard extends StatelessWidget {
//   final String iconPath;
//   final Color iconBg;
//   final String label;
//   final String value;
//   final Color valueColor;
//   final Color borderColor;
//   final VoidCallback onTap;

//   const _StatCard({
//     required this.iconPath,
//     required this.iconBg,
//     required this.label,
//     required this.value,
//     required this.valueColor,
//     required this.borderColor,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         decoration: BoxDecoration(
//           color: _kCard,
//           borderRadius: BorderRadius.circular(14),
//           border: Border.all(color: borderColor, width: 1.2),
//           boxShadow: [
//             BoxShadow(
//               color: valueColor.withOpacity(0.1),
//               blurRadius: 8,
//               offset: const Offset(0, 3),
//             ),
//           ],
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [

//             // ── Icon — top border pe centered ──
//             Transform.translate(
//               offset: const Offset(0, -18),
//               child: Container(
//                 width: 38,
//                 height: 38,
//                 decoration: BoxDecoration(
//                   color: iconBg,
//                   shape: BoxShape.circle,
//                   border: Border.all(color: borderColor, width: 1.5),
//                   boxShadow: [
//                     BoxShadow(
//                       color: valueColor.withOpacity(0.2),
//                       blurRadius: 8,
//                     ),
//                   ],
//                 ),
//                 child: Center(
//                   child: SvgPicture.asset(
//                     iconPath,
//                     width: 20,
//                     height: 20,
//                   ),
//                 ),
//               ),
//             ),

//             // ── Value + Label ──
//             Padding(
//               padding: const EdgeInsets.only(
//                 left: 8,
//                 right: 8,
//                 bottom: 10,
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   Text(
//                     value,
//                     style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.w900,
//                       color: valueColor,
//                       height: 1,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     label,
//                     textAlign: TextAlign.center,
//                     style: const TextStyle(
//                       fontSize: 9.5,
//                       fontWeight: FontWeight.w600,
//                       color: _kMuted,
//                       height: 1.2,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
class _StatCard extends StatelessWidget {
  final String iconPath;
  final Color iconBg;
  final String label;
  final String value;
  final Color valueColor;
  final Color borderColor;
  final VoidCallback onTap;

  const _StatCard({
    required this.iconPath,
    required this.iconBg,
    required this.label,
    required this.value,
    required this.valueColor,
    required this.borderColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: _kCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: borderColor, width: 1.2),
          boxShadow: [
            BoxShadow(
              color: valueColor.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Transform.translate(
              offset: const Offset(0, -20),
              child: Container(
                width: 36,
                height: 30,
                decoration: BoxDecoration(
                  color: iconBg,
                  shape: BoxShape.circle,
                  border: Border.all(color: borderColor, width: 1.5),
                  boxShadow: [
                    BoxShadow(
                      color: valueColor.withOpacity(0.2),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Center(
                  child: SvgPicture.asset(
                    iconPath,
                    width: 20,
                    height: 20,
                    colorFilter: ColorFilter.mode(
                        const Color.fromARGB(255, 41, 155, 35).withOpacity(0.85), BlendMode.srcIn),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 8, right: 8, bottom: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      color: valueColor,
                      height: 1,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    label,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 9.5,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// class _StatCard extends StatelessWidget {
//   final String iconPath;
//   final Color iconBg;
//   final String label;
//   final String value;
//   final Color valueColor;
//   final Color borderColor;
//   final VoidCallback onTap;

//   const _StatCard({
//     required this.iconPath,
//     required this.iconBg,
//     required this.label,
//     required this.value,
//     required this.valueColor,
//     required this.borderColor,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         decoration: BoxDecoration(
//           color: _kCard,
//           borderRadius: BorderRadius.circular(14),
//           border: Border.all(color: borderColor, width: 1.2),
//           boxShadow: [
//             BoxShadow(
//               color: valueColor.withOpacity(0.1),
//               blurRadius: 8,
//               offset: const Offset(0, 3),
//             ),
//           ],
//         ),
//         padding: const EdgeInsets.all(9),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Container(
//                   width: 28,
//                   height: 28,
//                   decoration: BoxDecoration(
//                     color: iconBg,
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: Center(
//                       child:
//                           SvgPicture.asset(iconPath, width: 16, height: 16)),
//                 ),
//                 Icon(Icons.arrow_outward_rounded,
//                     size: 12, color: valueColor.withOpacity(0.6)),
//               ],
//             ),
//             const SizedBox(height: 8),
//             Text(value,
//                 style: TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.w900,
//                     color: valueColor,
//                     height: 1)),
//             const SizedBox(height: 3),
//             Text(label,
//                 style: const TextStyle(
//                     fontSize: 9.5,
//                     fontWeight: FontWeight.w600,
//                     color: _kMuted,
//                     height: 1.2)),
//           ],
//         ),
//       ),
//     );
//   }
// }

// ─── BANNER CAROUSEL ───────────────────────────────────────────────────────────
class BannerCarousel extends StatelessWidget {
  const BannerCarousel({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<RetailerDashboardController>();
    return Column(
      children: [
        SizedBox(
          height: 170,
          child: Obx(() {
            final banners = c.bannerList;
            return PageView.builder(
              controller: c.pageController,
              itemCount: banners.isEmpty ? 1 : banners.length,
              onPageChanged: (i) => c.currentBanner.value = i,
              itemBuilder: (_, i) {
                final img =
                    banners.isEmpty ? "assets/images/logo.png" : banners[i];
                return _BannerCard(imagePath: img);
              },
            );
          }),
        ),
        const SizedBox(height: 10),
        Obx(() {
          final total = c.bannerList.isEmpty ? 1 : c.bannerList.length;
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(total, (i) {
              final active = c.currentBanner.value == i;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: active ? 22 : 7,
                height: 7,
                decoration: BoxDecoration(
                  color: active ? _kBlue : _kCardBorder,
                  borderRadius: BorderRadius.circular(10),
                ),
              );
            }),
          );
        }),
      ],
    );
  }
}

class _BannerCard extends StatelessWidget {
  final String imagePath;
  const _BannerCard({required this.imagePath});

  @override
  Widget build(BuildContext context) {
    final isNet = imagePath.startsWith("http");
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: isNet
            ? Image.network(imagePath,
                fit: BoxFit.cover,
                width: double.infinity,
                loadingBuilder: (_, child, prog) => prog == null
                    ? child
                    : const Center(child: CircularProgressIndicator()),
                errorBuilder: (_, __, ___) => Image.asset(
                    "assets/images/logo.png",
                    fit: BoxFit.cover))
            : Image.asset(imagePath, fit: BoxFit.cover, width: double.infinity),
      ),
    );
  }
}

// ─── OPEN NEW KEY ──────────────────────────────────────────────────────────────
void openNewKey(NewKeyEntry entry, String title) {
  Get.to(
    () => NewKeyScreen(entry: entry, title: title),
    binding: BindingsBuilder(() {
      Get.put(NewKeyController(entry: entry), tag: entry.name);
    }),
  );
}
