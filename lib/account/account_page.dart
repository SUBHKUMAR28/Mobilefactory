

// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:mobilefactory/account/account_controller.dart';
// import 'package:mobilefactory/account/add_video_banner_screen.dart';
// import 'package:mobilefactory/account/contact_support_screen.dart';
// import 'package:mobilefactory/account/widget/frp_email_dialog.dart';
// import 'package:mobilefactory/account/widget/setting_tile.dart';
// import 'package:mobilefactory/app/utils/common_bottom_button.dart';
// import 'package:mobilefactory/modules/retailer/dashboard/retailer_dashboard_controller.dart';
// import 'package:mobilefactory/modules/two_factor_auth/all_auth_setup/change_password.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:mobilefactory/modules/distributor/dashboard/distributor_dash_controller.dart';
// import 'package:mobilefactory/app/constants/app_colors.dart';
// import 'package:mobilefactory/modules/retailer/dashboard/retailer_dashboard_controller.dart';

// // ─── COLORS ──────────────────────────────────────────────────────────────────
// const _kOrange      = Color(0xFFFF7A2F);
// const _kBg          = Color(0xFFFFF5EE);
// const _kLogoutOrange = Color(0xFFFF6F00);
// const _kLogoutBg    = Color(0xFFFFECD8);

// class RetailAccountPage extends StatelessWidget {
//   RetailAccountPage({super.key});

//   final controller = Get.find<AccountController>();
//   final dashCtrl = Get.find<RetailerDashboardController>(); 

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: _kBg,
//       body: Column(
//         children: [
//           // ── HEADER ─────────────────────────────────────────────────────────
//           _Header(controller: controller),

//           // ── SCROLLABLE BODY ────────────────────────────────────────────────
//           Expanded(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // ── MAIN SETTINGS ─────────────────────────────────────────
//                   _SectionLabel("Main Settings"),
//                   const SizedBox(height: 8),

//                   SettingsTile(
//                     icon: "assets/accounts/account.svg",
//                     title: "Edit Profile",
//                     onTap: () => controller.onProfileClicked(),
//                   ),
//                   SettingsTile(
//                     icon: "assets/accounts/password.svg",
//                     title: "Change Password",
//                     onTap: () => ChangePasswordDialog.show(),
//                   ),
//                   SettingsTile(
//                     icon: "assets/accounts/email.svg",
//                     title: "Custom FRP Email",
//                     onTap: () => FrpEmailDialog.show(),
//                   ),
//                   SettingsTile(
//                     icon: "assets/accounts/update.svg",
//                     title: "App Update",
//                     onTap: () {
//                       final dash = Get.find<RetailerDashboardController>();
//                       controller.checkForUpdateManual(dash.appUpdateData);
//                     },
//                   ),
//                   _KeyDetailsSection(dashCtrl: dashCtrl),

//                   SettingsTile(
//                     icon: "assets/accounts/help.svg",
//                     title: "Live Support",
//                     onTap: () =>  ContactSupportScreen(),
//                   ),
//                   const _KeyVideoDropdown(),

//                   const SizedBox(height: 120),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),

//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//       floatingActionButton: CommonLogoutBottomButton(
//         title: "Logout",
//         buttonColor: _kLogoutOrange,
//         backgroundColor: _kLogoutBg,
//         onTap: () => controller.showLogoutSheet(context),
//       ),
//     );
//   }
// }

// // ─── KEY VIDEO DROPDOWN ───────────────────────────────────────────────────────
// class _KeyVideoDropdown extends StatefulWidget {
//   const _KeyVideoDropdown();

//   @override
//   State<_KeyVideoDropdown> createState() => _KeyVideoDropdownState();
// }

// class _KeyVideoDropdownState extends State<_KeyVideoDropdown>
//     with SingleTickerProviderStateMixin {
//   bool _open = false;
//   late AnimationController _ctrl;
//   late Animation<double> _fade;

//   // ── YouTube links — aap yahan apne actual links daalo ──────────────────────
// static const _newKeyUrl = "https://youtu.be/-0eEB3Pkcf0";
// static const _runningKeyUrl = "https://youtu.be/KQryAyr7rkw";

//   @override
//   void initState() {
//     super.initState();
//     _ctrl = AnimationController(
//         vsync: this, duration: const Duration(milliseconds: 220));
//     _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut);
//   }

//   @override
//   void dispose() {
//     _ctrl.dispose();
//     super.dispose();
//   }

//   void _toggle() {
//     setState(() => _open = !_open);
//     _open ? _ctrl.forward() : _ctrl.reverse();
//   }

//   Future<void> _launch(String url) async {
//     final uri = Uri.parse(url);
//     if (await canLaunchUrl(uri)) {
//       await launchUrl(uri, mode: LaunchMode.externalApplication);
//     } else {
//       Get.snackbar("Error", "Could not open link",
//           snackPosition: SnackPosition.BOTTOM);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         // ── HEADER TILE ─────────────────────────────────────────────────────
//         GestureDetector(
//           onTap: _toggle,
//           child: Container(
//             margin: const EdgeInsets.only(bottom: 1),
//             padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: _open
//                   ? const BorderRadius.vertical(top: Radius.circular(14))
//                   : BorderRadius.circular(14),
//               border: Border.all(color: const Color(0xFFF0D0B0), width: 0.5),
//             ),
//             child: Row(
//               children: [
//                 Container(
//                   width: 36,
//                   height: 36,
//                   decoration: BoxDecoration(
//                     color: const Color(0xFFFFF0E6),
//                     borderRadius: BorderRadius.circular(9),
//                   ),
//                   child: const Center(
//                     child: Icon(Icons.video_library_outlined,
//                         size: 19, color: Color(0xFFE85D04)),
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 const Expanded(
//                   child: Text(
//                     "Key Installation Video",
//                     style: TextStyle(
//                       fontSize: 13,
//                       fontWeight: FontWeight.w500,
//                       color: Color(0xFF2A1500),
//                     ),
//                   ),
//                 ),
//                 AnimatedRotation(
//                   turns: _open ? 0.5 : 0,
//                   duration: const Duration(milliseconds: 220),
//                   child: const Icon(Icons.keyboard_arrow_down,
//                       color: Color(0xFFC08060), size: 20),
//                 ),
//               ],
//             ),
//           ),
//         ),

//         // ── DROPDOWN ────────────────────────────────────────────────────────
//         if (_open)
//           FadeTransition(
//             opacity: _fade,
//             child: Container(
//               decoration: BoxDecoration(
//                 color: const Color(0xFFFFF8F3),
//                 borderRadius: const BorderRadius.vertical(
//                     bottom: Radius.circular(14)),
//                 border: Border.all(
//                     color: const Color(0xFFF0D0B0), width: 0.5),
//               ),
//               child: Column(
//                 children: [
//                   _dropItem(
//                     icon: Icons.android,
//                     iconColor: const Color(0xFF1B8A4C),
//                     iconBg: const Color(0xFFE6F4EA),
//                     label: "New Key",
//                     sublabel: "Android key installation guide",
//                     onTap: () => _launch(_newKeyUrl),
//                   ),
//                   const Divider(height: 1, color: Color(0xFFF0D0B0)),
//                   _dropItem(
//                     icon: Icons.play_circle_outline,
//                     iconColor: const Color(0xFFE85D04),
//                     iconBg: const Color(0xFFFFF0E6),
//                     label: "Running Key",
//                     sublabel: "Running key installation guide",
//                     onTap: () => _launch(_runningKeyUrl),
//                   ),
//                 ],
//               ),
//             ),
//           ),

//         const SizedBox(height: 8),
//       ],
//     );
//   }

//   Widget _dropItem({
//     required IconData icon,
//     required Color iconColor,
//     required Color iconBg,
//     required String label,
//     required String sublabel,
//     required VoidCallback onTap,
//   }) {
//     return InkWell(
//       onTap: onTap,
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
//         child: Row(
//           children: [
//             Container(
//               width: 34,
//               height: 34,
//               decoration: BoxDecoration(
//                 color: iconBg,
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: Icon(icon, size: 18, color: iconColor),
//             ),
//             const SizedBox(width: 12),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(label,
//                       style: const TextStyle(
//                           fontSize: 13,
//                           fontWeight: FontWeight.w500,
//                           color: Color(0xFF2A1500))),
//                   const SizedBox(height: 2),
//                   Text(sublabel,
//                       style: const TextStyle(
//                           fontSize: 11, color: Color(0xFFA06030))),
//                 ],
//               ),
//             ),
//             const Icon(Icons.open_in_new,
//                 size: 15, color: Color(0xFFC08060)),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ─── HEADER ───────────────────────────────────────────────────────────────────
// class _Header extends StatelessWidget {
//   final AccountController controller;
//   const _Header({required this.controller});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       color: _kOrange,
//       padding: EdgeInsets.only(
//         top: MediaQuery.of(context).padding.top + 10,
//         left: 18,
//         right: 18,
//         bottom: 16,
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Back + Title
//           Row(
//             children: [
//               GestureDetector(
//                 onTap: () => Get.back(),
//                 child: const Icon(Icons.arrow_back, color: Colors.white, size: 22),
//               ),
//               const SizedBox(width: 12),
//               const Text(
//                 "Account",
//                 style: TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.white,
//                 ),
//               ),
//             ],
//           ),

//           const SizedBox(height: 16),

//           // Profile row
//           GestureDetector(
//             onTap: controller.onProfileClicked,
//             child: Row(
//               children: [
//                 // Avatar
//                 Obx(() {
//                   final image = controller.userImage.value;
//                   return CircleAvatar(
//                     radius: 28,
//                     backgroundColor: Colors.white.withOpacity(0.25),
//                     child: ClipOval(
//                       child: (image.isNotEmpty && image.startsWith("http"))
//                           ? Image.network(
//                               image,
//                               width: 56,
//                               height: 56,
//                               fit: BoxFit.cover,
//                               errorBuilder: (_, __, ___) => SvgPicture.asset(
//                                 "assets/accounts/account.svg",
//                                 width: 32,
//                                 height: 32,
//                               ),
//                             )
//                           : SvgPicture.asset(
//                               "assets/accounts/account.svg",
//                               width: 32,
//                               height: 32,
//                             ),
//                     ),
//                   );
//                 }),

//                 const SizedBox(width: 14),

//                 // Name + email
//                 Expanded(
//                   child: Obx(() => Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         "Hi, ${controller.userName.value}!",
//                         style: const TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.w700,
//                           color: Colors.white,
//                         ),
//                       ),
//                       const SizedBox(height: 3),
//                       Text(
//                         controller.email.value,
//                         style: TextStyle(
//                           fontSize: 12.5,
//                           color: Colors.white.withOpacity(0.82),
//                         ),
//                       ),
//                     ],
//                   )),
//                 ),

//                 const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.white),
//               ],
//             ),
//           ),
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
//           fontSize: 13,
//           fontWeight: FontWeight.w700,
//           color: Color(0xFFC85000),
//           letterSpacing: 0.3,
//         ),
//       );
// }

// // ─── DISTRIBUTOR ACCOUNT PAGE (unchanged from original) ───────────────────────
// class DistributorAccountPage extends StatelessWidget {
//   DistributorAccountPage({super.key});

//   final controller = Get.put(AccountController());

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFFAEFE7),
//       body: Column(
//         children: [
//           Container(
//             width: double.infinity,
//             color: _kOrange,
//             padding: EdgeInsets.only(
//               top: MediaQuery.of(context).padding.top + 10,
//               left: 18,
//               right: 18,
//               bottom: 16,
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     GestureDetector(
//                       onTap: () => Get.back(),
//                       child: const Icon(Icons.arrow_back, color: Colors.white, size: 22),
//                     ),
//                     const SizedBox(width: 12),
//                     const Text(
//                       "Account",
//                       style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.w600,
//                         color: Colors.white,
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 16),
//                 GestureDetector(
//                   onTap: controller.onProfileClicked,
//                   child: Row(
//                     children: [
//                       Obx(() {
//                         final image = controller.userImage.value;
//                         return CircleAvatar(
//                           radius: 28,
//                           backgroundColor: const Color(0xFFFFF5EE),
//                           child: ClipOval(
//                             child: (image.isNotEmpty && image.startsWith("http"))
//                                 ? Image.network(
//                                     image,
//                                     width: 56,
//                                     height: 56,
//                                     fit: BoxFit.cover,
//                                     errorBuilder: (_, __, ___) => SvgPicture.asset(
//                                       "assets/accounts/account.svg",
//                                       width: 32,
//                                       height: 32,
//                                     ),
//                                   )
//                                 : SvgPicture.asset(
//                                     "assets/accounts/account.svg",
//                                     width: 32,
//                                     height: 32,
//                                   ),
//                           ),
//                         );
//                       }),
//                       const SizedBox(width: 14),
//                       Expanded(
//                         child: Obx(() => Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               "Hi, ${controller.userName.value}!",
//                               style: const TextStyle(
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.w700,
//                                 color: Color(0xFF1B1D28),
//                               ),
//                             ),
//                             const SizedBox(height: 3),
//                             Text(
//                               controller.email.value,
//                               style: const TextStyle(
//                                 fontSize: 12.5,
//                                 color: Colors.black54,
//                               ),
//                             ),
//                           ],
//                         )),
//                       ),
//                       const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.white),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Expanded(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   _SectionLabel("Main Settings"),
//                   const SizedBox(height: 8),
//                   SettingsTile(
//                     icon: "assets/accounts/account.svg",
//                     title: "Manage Accounts",
//                     onTap: () => controller.onMenuTap("/manageAccount"),
//                   ),
//                   SettingsTile(
//                     icon: "assets/accounts/update.svg",
//                     title: "App Update",
//                     onTap: () {
//                       final dash = Get.find<DistributorDashController>();
//                       controller.checkForUpdateManual(dash.appUpdateData);
//                     },
//                   ),
//                   SettingsTile(
//                     icon: "assets/accounts/auth.svg",
//                     title: "Two-Factor Authentication",
//                     onTap: () => controller.onMenuTap("/two_factor_auth"),
//                   ),
//                   SettingsTile(
//                     icon: "assets/accounts/password.svg",
//                     title: "Change Password",
//                     onTap: () => ChangePasswordDialog.show(),
//                   ),
//                   const SizedBox(height: 6),
//                   _SectionLabel("Support & Feedback"),
//                   const SizedBox(height: 8),
//                   SettingsTile(
//                     icon: "assets/accounts/help.svg",
//                     title: "Customer Support",
//                     onTap: () => Get.to(() => ContactSupportScreen()),
//                   ),
//                   const SizedBox(height: 120),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//       floatingActionButton: CommonLogoutBottomButton(
//         title: "Logout",
//         onTap: () => controller.showLogoutSheet(context),
//       ),
//     );
//   }
// }
// class _KeyDetailsSection extends StatelessWidget {
//   final RetailerDashboardController dashCtrl;
//   const _KeyDetailsSection({required this.dashCtrl});

//   void _showKeyDetailsSheet(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder: (_) => Obx(() {
//         final newKey     = dashCtrl.androidKeyTotal.value;
//         final runningKey = dashCtrl.runningKeyTotal.value;
//         final totalKey   = newKey + runningKey;
//         final available  = dashCtrl.androidAvailable.value;
//         final keyBalance = dashCtrl.keyBalance.value; // ✅ Key Balance

//         return Container(
//           decoration: const BoxDecoration(
//             color: Color(0xFFFFF5EE),
//             borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
//           ),
//           padding: const EdgeInsets.fromLTRB(20, 0, 20, 30),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [

//               // ── DRAG HANDLE ───────────────────────────────────────────────
//               Center(
//                 child: Container(
//                   margin: const EdgeInsets.only(top: 12, bottom: 18),
//                   width: 40,
//                   height: 4,
//                   decoration: BoxDecoration(
//                     color: const Color(0xFFE0C4B0),
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ),
//               ),

//               // ── HEADER ────────────────────────────────────────────────────
//               Row(
//                 children: [
//                   Container(
//                     width: 44,
//                     height: 44,
//                     decoration: BoxDecoration(
//                       color: const Color(0xFFFFF0E6),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: const Icon(Icons.key_outlined,
//                         size: 22, color: Color(0xFFE85D04)),
//                   ),
//                   const SizedBox(width: 12),
//                   const Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           "Key Details",
//                           style: TextStyle(
//                             fontSize: 17,
//                             fontWeight: FontWeight.w700,
//                             color: Color(0xFF2A1500),
//                           ),
//                         ),
//                         SizedBox(height: 2),
//                         Text(
//                           "Your key summary",
//                           style: TextStyle(
//                             fontSize: 12,
//                             color: Color(0xFFA06030),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   GestureDetector(
//                     onTap: () => Get.back(),
//                     child: Container(
//                       width: 34,
//                       height: 34,
//                       decoration: BoxDecoration(
//                         color: const Color(0xFFFFE0C8),
//                         shape: BoxShape.circle,
//                       ),
//                       child: const Icon(Icons.close,
//                           size: 18, color: Color(0xFFE85D04)),
//                     ),
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 20),
//               Container(height: 1, color: const Color(0xFFF0D0B0)),
//               const SizedBox(height: 20),

//               // ── SECTION LABEL ─────────────────────────────────────────────
//               const Text(
//                 "KEY SUMMARY",
//                 style: TextStyle(
//                   fontSize: 11,
//                   fontWeight: FontWeight.w700,
//                   color: Color(0xFFE85D04),
//                   letterSpacing: 1.2,
//                 ),
//               ),
//               const SizedBox(height: 12),

//               // ── 5 ROWS LINE BY LINE ───────────────────────────────────────
//               _sheetRow(
//                 label: "New Key",
//                 count: newKey,
//                 icon: Icons.add_circle_outline,
//                 iconColor: const Color(0xFF1B8A4C),
//                 iconBg: const Color(0xFFE6F4EA),
//                 countColor: const Color(0xFF1B8A4C),
//               ),
//               _sheetRow(
//                 label: "Running Key",
//                 count: runningKey,
//                 icon: Icons.play_circle_outline,
//                 iconColor: const Color(0xFFE85D04),
//                 iconBg: const Color(0xFFFFF0E6),
//                 countColor: const Color(0xFFE85D04),
//               ),
//               _sheetRow(
//                 label: "Total Key",
//                 count: totalKey,
//                 icon: Icons.key_outlined,
//                 iconColor: const Color(0xFF185FA5),
//                 iconBg: const Color(0xFFE8F0FF),
//                 countColor: const Color(0xFF185FA5),
//               ),
//               // _sheetRow(
//               //   label: "Available",
//               //   count: available,
//               //   icon: Icons.inventory_2_outlined,
//               //   iconColor: const Color(0xFF7B1FA2),
//               //   iconBg: const Color(0xFFF3E5F5),
//               //   countColor: const Color(0xFF7B1FA2),
//               // ),
//               _sheetRow(
//                 label: "Key Balance",
//                 count: keyBalance,
//                 icon: Icons.account_balance_wallet_outlined,
//                 iconColor: const Color(0xFFC77800),
//                 iconBg: const Color(0xFFFFF8E1),
//                 countColor: const Color(0xFFC77800),
//               ),

//               const SizedBox(height: 10),
//             ],
//           ),
//         );
//       }),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () => _showKeyDetailsSheet(context),
//       child: Container(
//         margin: const EdgeInsets.only(bottom: 8),
//         padding: const EdgeInsets.all(14),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(14),
//           border: Border.all(color: const Color(0xFFF0D0B0), width: 0.5),
//         ),
//         // ✅ Sirf header row — neeche cards NAHI
//         child: Row(
//           children: [
//             Container(
//               width: 36,
//               height: 36,
//               decoration: BoxDecoration(
//                 color: const Color(0xFFFFF0E6),
//                 borderRadius: BorderRadius.circular(9),
//               ),
//               child: const Icon(Icons.key_outlined,
//                   size: 19, color: Color(0xFFE85D04)),
//             ),
//             const SizedBox(width: 12),
//             const Expanded(
//               child: Text(
//                 "Key Details",
//                 style: TextStyle(
//                   fontSize: 13,
//                   fontWeight: FontWeight.w500,
//                   color: Color(0xFF2A1500),
//                 ),
//               ),
//             ),
//             const Icon(Icons.chevron_right,
//                 color: Color(0xFFC08060), size: 20),
//           ],
//         ),
//       ),
//     );
//   }

//   // ── SHEET ROW — line by line ───────────────────────────────────────────────
//   Widget _sheetRow({
//     required String label,
//     required int count,
//     required IconData icon,
//     required Color iconColor,
//     required Color iconBg,
//     required Color countColor,
//   }) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 10),
//       padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: const Color(0xFFF0D0B0), width: 0.5),
//         boxShadow: [
//           BoxShadow(
//             color: iconColor.withOpacity(0.04),
//             blurRadius: 6,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           // ── ICON ──────────────────────────────────────────────────────────
//           Container(
//             width: 38,
//             height: 38,
//             decoration: BoxDecoration(
//               color: iconBg,
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Icon(icon, size: 19, color: iconColor),
//           ),
//           const SizedBox(width: 14),

//           // ── LABEL ─────────────────────────────────────────────────────────
//           Expanded(
//             child: Text(
//               label,
//               style: const TextStyle(
//                 fontSize: 14,
//                 fontWeight: FontWeight.w500,
//                 color: Color(0xFF2A1500),
//               ),
//             ),
//           ),

//           // ── COUNT BADGE ───────────────────────────────────────────────────
//           Container(
//             padding: const EdgeInsets.symmetric(
//                 horizontal: 16, vertical: 6),
//             decoration: BoxDecoration(
//               color: iconBg,
//               borderRadius: BorderRadius.circular(20),
//               border: Border.all(
//                   color: iconColor.withOpacity(0.2), width: 0.8),
//             ),
//             child: Text(
//               count.toString(),
//               style: TextStyle(
//                 fontSize: 15,
//                 fontWeight: FontWeight.w800,
//                 color: countColor,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:mobilefactory/account/account_controller.dart';
import 'package:mobilefactory/account/add_video_banner_screen.dart';
import 'package:mobilefactory/account/contact_support_screen.dart';
import 'package:mobilefactory/account/widget/frp_email_dialog.dart';
import 'package:mobilefactory/account/widget/setting_tile.dart';
import 'package:mobilefactory/app/utils/common_bottom_button.dart';
import 'package:mobilefactory/modules/retailer/dashboard/retailer_dashboard_controller.dart';
import 'package:mobilefactory/modules/two_factor_auth/all_auth_setup/change_password.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:mobilefactory/modules/distributor/dashboard/distributor_dash_controller.dart';
import 'package:mobilefactory/app/constants/app_colors.dart';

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

class RetailAccountPage extends StatelessWidget {
  RetailAccountPage({super.key});

  final controller = Get.find<AccountController>();
  final dashCtrl   = Get.find<RetailerDashboardController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,
      body: Column(
        children: [
          _Header(controller: controller),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SectionLabel("Main Settings"),
                  const SizedBox(height: 8),
                      SettingsTile(
                    icon: "assets/accounts/update.svg",
                    title: "App Update",
                    onTap: () {
                      final dash = Get.find<RetailerDashboardController>();
                      controller.checkForUpdateManual(dash.appUpdateData);
                    },
                  ),
                  const SizedBox(height: 8),
                  SettingsTile(
                    icon: "assets/accounts/account.svg",
                    title: "Edit Profile",
                    onTap: () => controller.onProfileClicked(),
                  ),
                     SettingsTile(
                    icon: "assets/accounts/email.svg",
                    title: "Custom FRP Email",
                    onTap: () => FrpEmailDialog.show(),
                  ),
                  SettingsTile(
                    icon: "assets/accounts/password.svg",
                    title: "Change Password",
                    onTap: () => ChangePasswordDialog.show(),
                  ),
               
              
                
                  SettingsTile(
                    icon: "assets/accounts/help.svg",
                    title: "Customer Support",
                    onTap: () => ContactSupportScreen(),
                  ),
                  const _KeyVideoDropdown(),
                  _KeyDetailsSection(dashCtrl: dashCtrl),
                  const SizedBox(height: 120),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: CommonLogoutBottomButton(
        title: "Logout",
        buttonColor: _kOrangeBlue,
        backgroundColor: _kCard,
        onTap: () => controller.showLogoutSheet(context),
      ),
    );
  }
}

// ─── KEY VIDEO DROPDOWN ───────────────────────────────────────
class _KeyVideoDropdown extends StatefulWidget {
  const _KeyVideoDropdown();

  @override
  State<_KeyVideoDropdown> createState() => _KeyVideoDropdownState();
}

class _KeyVideoDropdownState extends State<_KeyVideoDropdown>
    with SingleTickerProviderStateMixin {
  bool _open = false;
  late AnimationController _ctrl;
  late Animation<double> _fade;

  static const _newKeyUrl     = "";//new ker installation video url
  static const _runningKeyUrl = "";//running key installation video url

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 220));
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() => _open = !_open);
    _open ? _ctrl.forward() : _ctrl.reverse();
  }

  Future<void> _launch(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      Get.snackbar("Error", "Could not open link",
          snackPosition: SnackPosition.BOTTOM);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ── HEADER TILE ───────────────────────────────────────
        GestureDetector(
          onTap: _toggle,
          child: Container(
            margin: const EdgeInsets.only(bottom: 1),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            decoration: BoxDecoration(
              color: _kCard,
              borderRadius: _open
                  ? const BorderRadius.vertical(top: Radius.circular(14))
                  : BorderRadius.circular(14),
              border: Border.all(color: _kCardBorder, width: 1),
            ),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: _kBg,
                    borderRadius: BorderRadius.circular(9),
                    border: Border.all(color: _kCardBorder),
                  ),
                  child: const Center(
                    child: Icon(Icons.video_library_outlined,
                        size: 19, color: _kBlueDark),
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    "Key Installation Video",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: _kText,
                    ),
                  ),
                ),
                AnimatedRotation(
                  turns: _open ? 0.5 : 0,
                  duration: const Duration(milliseconds: 220),
                  child: const Icon(Icons.keyboard_arrow_down,
                      color: _kMuted, size: 20),
                ),
              ],
            ),
          ),
        ),

        // ── DROPDOWN ──────────────────────────────────────────
        if (_open)
          FadeTransition(
            opacity: _fade,
            child: Container(
              decoration: BoxDecoration(
                color: _kBg,
                borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(14)),
                border: Border.all(color: _kCardBorder, width: 1),
              ),
              child: Column(
                children: [
                  _dropItem(
                    icon: Icons.android,
                    iconColor: const Color(0xFF1B8A4C),
                    iconBg: _kGreen.withOpacity(0.12),
                    label: "New Key",
                    sublabel: "Android key installation guide",
                    onTap: () => _launch(_newKeyUrl),
                  ),
                  const Divider(height: 1, color: _kCardBorder),
                  _dropItem(
                    icon: Icons.play_circle_outline,
                    iconColor: _kBlueDark,
                    iconBg: _kBlue.withOpacity(0.12),
                    label: "Running Key",
                    sublabel: "Running key installation guide",
                    onTap: () => _launch(_runningKeyUrl),
                  ),
                ],
              ),
            ),
          ),

        const SizedBox(height: 8),
      ],
    );
  }

  Widget _dropItem({
    required IconData icon,
    required Color iconColor,
    required Color iconBg,
    required String label,
    required String sublabel,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, size: 18, color: iconColor),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: _kText)),
                  const SizedBox(height: 2),
                  Text(sublabel,
                      style: const TextStyle(
                          fontSize: 11, color: _kMuted)),
                ],
              ),
            ),
            const Icon(Icons.open_in_new, size: 15, color: _kMuted),
          ],
        ),
      ),
    );
  }
}

// ─── HEADER ───────────────────────────────────────────────────
class _Header extends StatelessWidget {
  final AccountController controller;
  const _Header({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: _kCard,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 10,
        left: 18,
        right: 18,
        bottom: 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Back + Title
          Row(
            children: [
              GestureDetector(
                onTap: () => Get.back(),
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: _kBg,
                    shape: BoxShape.circle,
                    border: Border.all(color: _kCardBorder),
                  ),
                  child: const Icon(Icons.arrow_back,
                      color: Color.fromARGB(255, 246, 247, 249), size: 20),
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                "Account",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: _kText,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Profile row
          GestureDetector(
            onTap: controller.onProfileClicked,
            child: Row(
              children: [
                Obx(() {
                  final image = controller.userImage.value;
                  return CircleAvatar(
                    radius: 28,
                    backgroundColor: _kBg,
                    child: ClipOval(
                      child: (image.isNotEmpty && image.startsWith("http"))
                          ? Image.network(
                              image,
                              width: 56,
                              height: 56,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => SvgPicture.asset(
                                "assets/accounts/account.svg",
                                width: 32,
                                height: 32,
                              ),
                            )
                          : SvgPicture.asset(
                              "assets/accounts/account.svg",
                              width: 32,
                              height: 32,
                            ),
                    ),
                  );
                }),

                const SizedBox(width: 14),

                Expanded(
                  child: Obx(() => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Hi, ${controller.userName.value}!",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: _kText,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        controller.email.value,
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: Color.fromARGB(255, 192, 198, 208),
                        ),
                      ),
                    ],
                  )),
                ),

                const Icon(Icons.arrow_forward_ios,
                    size: 16, color: Color.fromARGB(255, 249, 252, 255)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── SECTION LABEL ────────────────────────────────────────────
class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) => Text(
        text,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: _kBlueDark,
          letterSpacing: 0.3,
        ),
      );
}

// ─── DISTRIBUTOR ACCOUNT PAGE ─────────────────────────────────
class DistributorAccountPage extends StatelessWidget {
  DistributorAccountPage({super.key});

  final controller = Get.put(AccountController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: _kCard,
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 10,
              left: 18,
              right: 18,
              bottom: 16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: _kBg,
                          shape: BoxShape.circle,
                          border: Border.all(color: _kCardBorder),
                        ),
                        child: const Icon(Icons.arrow_back,
                            color: _kText, size: 20),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      "Account",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: _kText,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                GestureDetector(
                  onTap: controller.onProfileClicked,
                  child: Row(
                    children: [
                      Obx(() {
                        final image = controller.userImage.value;
                        return CircleAvatar(
                          radius: 28,
                          backgroundColor: _kBg,
                          child: ClipOval(
                            child: (image.isNotEmpty &&
                                    image.startsWith("http"))
                                ? Image.network(
                                    image,
                                    width: 56,
                                    height: 56,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) =>
                                        SvgPicture.asset(
                                      "assets/accounts/account.svg",
                                      width: 32,
                                      height: 32,
                                    ),
                                  )
                                : SvgPicture.asset(
                                    "assets/accounts/account.svg",
                                    width: 32,
                                    height: 32,
                                  ),
                          ),
                        );
                      }),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Obx(() => Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Hi, ${controller.userName.value}!",
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: _kText,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              controller.email.value,
                              style: const TextStyle(
                                fontSize: 12.5,
                                color: _kMuted,
                              ),
                            ),
                          ],
                        )),
                      ),
                      const Icon(Icons.arrow_forward_ios,
                          size: 16, color: _kMuted),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SectionLabel("Main Settings"),
                  const SizedBox(height: 8),
                  SettingsTile(
                    icon: "assets/accounts/account.svg",
                    title: "Manage Accounts",
                    onTap: () => controller.onMenuTap("/manageAccount"),
                  ),
                  SettingsTile(
                    icon: "assets/accounts/update.svg",
                    title: "App Update",
                    onTap: () {
                      final dash = Get.find<DistributorDashController>();
                      controller.checkForUpdateManual(dash.appUpdateData);
                    },
                  ),
                  SettingsTile(
                    icon: "assets/accounts/auth.svg",
                    title: "Two-Factor Authentication",
                    onTap: () =>
                        controller.onMenuTap("/two_factor_auth"),
                  ),
                  SettingsTile(
                    icon: "assets/accounts/password.svg",
                    title: "Change Password",
                    onTap: () => ChangePasswordDialog.show(),
                  ),
                  const SizedBox(height: 6),
                  _SectionLabel("Support & Feedback"),
                  const SizedBox(height: 8),
                  SettingsTile(
                    icon: "assets/accounts/help.svg",
                    title: "Customer Support",
                    onTap: () => Get.to(() => ContactSupportScreen()),
                  ),
                  const SizedBox(height: 120),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: CommonLogoutBottomButton(
        title: "Logout",
        buttonColor: _kOrangeBlue,
        backgroundColor: _kCard,
        onTap: () => controller.showLogoutSheet(context),
      ),
    );
  }
}

// ─── KEY DETAILS SECTION ──────────────────────────────────────
class _KeyDetailsSection extends StatelessWidget {
  final RetailerDashboardController dashCtrl;
  const _KeyDetailsSection({required this.dashCtrl});

  void _showKeyDetailsSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => Obx(() {
        final newKey     = dashCtrl.androidKeyTotal.value;
        final runningKey = dashCtrl.runningKeyTotal.value;
        final totalKey   = newKey + runningKey;
        final keyBalance = dashCtrl.keyBalance.value;

        return Container(
          decoration: const BoxDecoration(
            color: _kCard,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 30),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── DRAG HANDLE ─────────────────────────────────
              Center(
                child: Container(
                  margin: const EdgeInsets.only(top: 12, bottom: 18),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: _kCardBorder,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              // ── HEADER ──────────────────────────────────────
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: _kBg,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: _kCardBorder),
                    ),
                    child: const Icon(Icons.key_outlined,
                        size: 22, color: _kBlueDark),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Key Details",
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: _kText,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          "Your key summary",
                          style: TextStyle(
                            fontSize: 12,
                            color: _kMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: _kBg,
                        shape: BoxShape.circle,
                        border: Border.all(color: _kCardBorder),
                      ),
                      child: const Icon(Icons.close,
                          size: 18, color: Color.fromARGB(255, 244, 248, 253)),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),
              Container(height: 1, color: _kCardBorder),
              const SizedBox(height: 20),

              // ── SECTION LABEL ────────────────────────────────
              const Text(
                "KEY SUMMARY",
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: _kBlueDark,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 12),

              _sheetRow(
                label: "New Key",
                count: newKey,
                icon: Icons.add_circle_outline,
                iconColor: const Color(0xFF1B8A4C),
                iconBg: _kGreen.withOpacity(0.12),
                countColor: const Color(0xFF1B8A4C),
              ),
              _sheetRow(
                label: "Running Key",
                count: runningKey,
                icon: Icons.play_circle_outline,
                iconColor: _kBlueDark,
                iconBg: _kBlue.withOpacity(0.12),
                countColor: _kBlueDark,
              ),
              _sheetRow(
                label: "Total Key",
                count: totalKey,
                icon: Icons.key_outlined,
                iconColor: _kOrangeBlue,
                iconBg: _kOrangeBlue.withOpacity(0.12),
                countColor: _kOrangeBlue,
              ),
              _sheetRow(
                label: "Key Balance",
                count: keyBalance,
                icon: Icons.account_balance_wallet_outlined,
                iconColor: const Color(0xFFC77800),
                iconBg: const Color(0xFFC77800).withOpacity(0.12),
                countColor: const Color(0xFFC77800),
              ),

              const SizedBox(height: 10),
            ],
          ),
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showKeyDetailsSheet(context),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: _kCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _kCardBorder, width: 1),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: _kBg,
                borderRadius: BorderRadius.circular(9),
                border: Border.all(color: _kCardBorder),
              ),
              child: const Icon(Icons.key_outlined,
                  size: 19, color: _kBlueDark),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Text(
                "Key Details",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: _kText,
                ),
              ),
            ),
            const Icon(Icons.chevron_right, color: _kMuted, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _sheetRow({
    required String label,
    required int count,
    required IconData icon,
    required Color iconColor,
    required Color iconBg,
    required Color countColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: _kBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _kCardBorder, width: 1),
        boxShadow: [
          BoxShadow(
            color: _kBlue.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 19, color: iconColor),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: _kText,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
                horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                  color: iconColor.withOpacity(0.3), width: 0.8),
            ),
            child: Text(
              count.toString(),
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: countColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}