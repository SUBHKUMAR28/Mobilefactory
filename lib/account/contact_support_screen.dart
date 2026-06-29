
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:url_launcher/url_launcher.dart';

// // ─── COLORS ──────────────────────────────────────────────────────────────────
// const _kBg        = Color(0xFFFFF5EE);
// const _kBorder    = Color(0xFFF0D0B0);
// const _kTextDark  = Color(0xFF2A1500);
// const _kTextMuted = Color(0xFFC08060);
// const _kOrange    = Color(0xFFE85D04);

// // ─── CONTACT DATA — yahan apne actual numbers/email daalo ────────────────────
// const String _supportEmail = "support@lockpe.com";

// const List<String> _phoneNumbers = [
//   "+919876543210",
//   // "+919123456789",
//   // "+918765432109",
//   // "+917654321098",
// ];

// const List<String> _whatsappNumbers = [
//   "+919876543210",
//   // "+919123456789",
//   // "+918765432109",
//   // "+917654321098",
// ];

// // ─── SHOW FUNCTION — call this from onTap ────────────────────────────────────
// void  ContactSupportScreen () {
//   Get.bottomSheet(
//     const _LiveSupportSheet(),
//     isScrollControlled: true,
//     backgroundColor: Colors.transparent,
//   );
// }

// // ─── BOTTOM SHEET ────────────────────────────────────────────────────────────
// class _LiveSupportSheet extends StatelessWidget {
//   const _LiveSupportSheet();

//   Future<void> _openEmail() async {
//     final uri = Uri(scheme: 'mailto', path: _supportEmail);
//     if (await canLaunchUrl(uri)) {
//       await launchUrl(uri);
//     } else {
//       Get.snackbar("Error", "Could not open email app",
//           snackPosition: SnackPosition.BOTTOM);
//     }
//   }

//   Future<void> _openPhone(String number) async {
//     final uri = Uri(scheme: 'tel', path: number);
//     if (await canLaunchUrl(uri)) {
//       await launchUrl(uri);
//     } else {
//       Get.snackbar("Error", "Could not open dialer",
//           snackPosition: SnackPosition.BOTTOM);
//     }
//   }

//   Future<void> _openWhatsApp(String number) async {
//     // number mein + aur spaces nahi hone chahiye
//     final clean = number.replaceAll(RegExp(r'[^\d]'), '');
//     final uri = Uri.parse("https://wa.me/$clean");
//     if (await canLaunchUrl(uri)) {
//       await launchUrl(uri, mode: LaunchMode.externalApplication);
//     } else {
//       Get.snackbar("Error", "WhatsApp not installed",
//           snackPosition: SnackPosition.BOTTOM);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: const BoxDecoration(
//         color: _kBg,
//         borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // ── HANDLE ─────────────────────────────────────────────────────────
//           Container(
//             width: 40,
//             height: 4,
//             margin: const EdgeInsets.only(top: 12, bottom: 4),
//             decoration: BoxDecoration(
//               color: _kBorder,
//               borderRadius: BorderRadius.circular(4),
//             ),
//           ),

//           // ── HEADER ─────────────────────────────────────────────────────────
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
//             child: Row(
//               children: [
//                 Container(
//                   width: 42,
//                   height: 42,
//                   decoration: BoxDecoration(
//                     color: const Color(0xFFFFF0E6),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child:
//                       const Icon(Icons.headset_mic_outlined, color: _kOrange, size: 22),
//                 ),
//                 const SizedBox(width: 12),
//                 const Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text("Live Support",
//                         style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.w600,
//                             color: _kTextDark)),
//                     SizedBox(height: 2),
//                     Text("We're here to help you",
//                         style: TextStyle(fontSize: 12, color: _kTextMuted)),
//                   ],
//                 ),
//                 const Spacer(),
//                 GestureDetector(
//                   onTap: () => Get.back(),
//                   child: Container(
//                     width: 30,
//                     height: 30,
//                     decoration: BoxDecoration(
//                       color: const Color(0xFFF0D0B0),
//                       shape: BoxShape.circle,
//                     ),
//                     child: const Icon(Icons.close, size: 16, color: Color(0xFFA05020)),
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           Container(height: 0.5, color: _kBorder, margin: const EdgeInsets.symmetric(horizontal: 18)),

//           // ── SCROLLABLE CONTENT ──────────────────────────────────────────────
//           ConstrainedBox(
//             constraints: BoxConstraints(
//               maxHeight: MediaQuery.of(context).size.height * 0.72,
//             ),
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.fromLTRB(14, 14, 14, 28),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // ── EMAIL ─────────────────────────────────────────────────
//                   _SectionLabel("EMAIL"),
//                   const SizedBox(height: 8),
//                   _ContactCard(
//                     iconBg: const Color(0xFFFFF0E6),
//                     icon: Icons.email_outlined,
//                     iconColor: _kOrange,
//                     label: "Support email",
//                     value: _supportEmail,
//                     actionIcon: Icons.open_in_new,
//                     onTap: _openEmail,
//                   ),

//                   const SizedBox(height: 16),

//                   // ── PHONE ─────────────────────────────────────────────────
//                   _SectionLabel("PHONE"),
//                   const SizedBox(height: 8),
//                   ..._phoneNumbers.asMap().entries.map((e) => Padding(
//                         padding: const EdgeInsets.only(bottom: 8),
//                         child: _ContactCard(
//                           iconBg: const Color(0xFFE6F4EA),
//                           icon: Icons.phone_outlined,
//                           iconColor: const Color(0xFF1B8A4C),
//                           label: "Helpline ${e.key + 1}",
//                           value: _formatNumber(e.value),
//                           actionIcon: Icons.phone_forwarded_outlined,
//                           onTap: () => _openPhone(e.value),
//                         ),
//                       )),

//                   const SizedBox(height: 16),

//                   // ── WHATSAPP ──────────────────────────────────────────────
//                   _SectionLabel("WHATSAPP"),
//                   const SizedBox(height: 8),
//                   ..._whatsappNumbers.asMap().entries.map((e) => Padding(
//                         padding: const EdgeInsets.only(bottom: 8),
//                         child: _ContactCard(
//                           iconBg: const Color(0xFFE6F9F0),
//                           icon: Icons.chat_outlined,
//                           iconColor: const Color(0xFF0F6E56),
//                           label: "WhatsApp ${e.key + 1}",
//                           value: _formatNumber(e.value),
//                           actionIcon: Icons.open_in_new,
//                           onTap: () => _openWhatsApp(e.value),
//                         ),
//                       )),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // +919876543210 → +91 98765 43210 (display format)
//   String _formatNumber(String raw) {
//     final digits = raw.replaceAll(RegExp(r'[^\d]'), '');
//     if (digits.length == 12) {
//       return "+${digits.substring(0, 2)} ${digits.substring(2, 7)} ${digits.substring(7)}";
//     }
//     return raw;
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
//           fontSize: 11,
//           fontWeight: FontWeight.w600,
//           color: Color(0xFFC85000),
//           letterSpacing: 0.6,
//         ),
//       );
// }

// // ─── CONTACT CARD ─────────────────────────────────────────────────────────────
// class _ContactCard extends StatelessWidget {
//   final Color iconBg;
//   final IconData icon;
//   final Color iconColor;
//   final String label;
//   final String value;
//   final IconData actionIcon;
//   final VoidCallback onTap;

//   const _ContactCard({
//     required this.iconBg,
//     required this.icon,
//     required this.iconColor,
//     required this.label,
//     required this.value,
//     required this.actionIcon,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Material(
//       color: Colors.white,
//       borderRadius: BorderRadius.circular(14),
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(14),
//         child: Container(
//           padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(14),
//             border: Border.all(color: _kBorder, width: 0.5),
//           ),
//           child: Row(
//             children: [
//               Container(
//                 width: 38,
//                 height: 38,
//                 decoration: BoxDecoration(
//                   color: iconBg,
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: Icon(icon, size: 20, color: iconColor),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(label,
//                         style: const TextStyle(
//                             fontSize: 11, color: _kTextMuted)),
//                     const SizedBox(height: 2),
//                     Text(value,
//                         style: const TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w500,
//                             color: _kTextDark)),
//                   ],
//                 ),
//               ),
//               Icon(actionIcon, size: 16, color: _kTextMuted),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:url_launcher/url_launcher.dart';

// // ─── COLORS (DARK THEME) ─────────────────────────────────────────────────────
// const _kBg        = Color(0xFF0D1117);
// const _kCard      = Color(0xFF111927);
// const _kBorder    = Color(0xFF1A3A5A);
// const _kTextDark  = Color(0xFFE8EAF0);
// const _kTextMuted = Color(0xFF8FA3BF);
// const _kOrange    = Color(0xFF0A9EF5);

// // ─── CONTACT DATA ────────────────────────────────────────────────────────────
// const String _supportEmail = "support@lockpe.com";

// const List<String> _phoneNumbers = [
//   "+919588342424",
// ];

// const List<String> _whatsappNumbers = [
//   "+919588342424",
// ];

// // ─── SHOW FUNCTION ───────────────────────────────────────────────────────────
// void ContactSupportScreen() {
//   Get.bottomSheet(
//     const _LiveSupportSheet(),
//     isScrollControlled: true,
//     backgroundColor: Colors.transparent,
//   );
// }

// // ─── BOTTOM SHEET ────────────────────────────────────────────────────────────
// class _LiveSupportSheet extends StatelessWidget {
//   const _LiveSupportSheet();

//   Future<void> _openEmail() async {
//     final uri = Uri(scheme: 'mailto', path: _supportEmail);
//     if (await canLaunchUrl(uri)) {
//       await launchUrl(uri);
//     } else {
//       Get.snackbar("Error", "Could not open email app");
//     }
//   }

//   Future<void> _openPhone(String number) async {
//     final uri = Uri(scheme: 'tel', path: number);
//     if (await canLaunchUrl(uri)) {
//       await launchUrl(uri);
//     } else {
//       Get.snackbar("Error", "Could not open dialer");
//     }
//   }

//   Future<void> _openWhatsApp(String number) async {
//     final clean = number.replaceAll(RegExp(r'[^\d]'), '');
//     final uri = Uri.parse("https://wa.me/$clean");

//     if (await canLaunchUrl(uri)) {
//       await launchUrl(uri, mode: LaunchMode.externalApplication);
//     } else {
//       Get.snackbar("Error", "WhatsApp not installed");
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: const BoxDecoration(
//         color: _kBg,
//         borderRadius: BorderRadius.vertical(
//           top: Radius.circular(24),
//         ),
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [

//           // Handle
//           Container(
//             width: 40,
//             height: 4,
//             margin: const EdgeInsets.only(top: 12, bottom: 4),
//             decoration: BoxDecoration(
//               color: _kBorder,
//               borderRadius: BorderRadius.circular(4),
//             ),
//           ),

//           // Header
//           Padding(
//             padding: const EdgeInsets.symmetric(
//               horizontal: 18,
//               vertical: 12,
//             ),
//             child: Row(
//               children: [

//                 Container(
//                   width: 42,
//                   height: 42,
//                   decoration: BoxDecoration(
//                     color: _kCard,
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: const Icon(
//                     Icons.headset_mic_outlined,
//                     color: _kOrange,
//                     size: 22,
//                   ),
//                 ),

//                 const SizedBox(width: 12),

//                 const Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "Live Support",
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w600,
//                         color: _kTextDark,
//                       ),
//                     ),
//                     SizedBox(height: 2),
//                     Text(
//                       "We're here to help you",
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: _kTextMuted,
//                       ),
//                     ),
//                   ],
//                 ),

//                 const Spacer(),

//                 GestureDetector(
//                   onTap: () => Get.back(),
//                   child: Container(
//                     width: 30,
//                     height: 30,
//                     decoration: const BoxDecoration(
//                       color: _kCard,
//                       shape: BoxShape.circle,
//                     ),
//                     child: const Icon(
//                       Icons.close,
//                       size: 16,
//                       color: _kTextDark,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           Container(
//             height: 0.5,
//             color: _kBorder,
//             margin: const EdgeInsets.symmetric(horizontal: 18),
//           ),

//           // Content
//           ConstrainedBox(
//             constraints: BoxConstraints(
//               maxHeight: MediaQuery.of(context).size.height * 0.72,
//             ),
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.fromLTRB(
//                 14, 14, 14, 28,
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [

//                   // Email
//                   _SectionLabel("EMAIL"),
//                   const SizedBox(height: 8),

//                   _ContactCard(
//                     iconBg: const Color(0xFF16202D),
//                     icon: Icons.email_outlined,
//                     iconColor: _kOrange,
//                     label: "Support email",
//                     value: _supportEmail,
//                     actionIcon: Icons.open_in_new,
//                     onTap: _openEmail,
//                   ),

//                   const SizedBox(height: 16),

//                   // Phone
//                   _SectionLabel("PHONE"),
//                   const SizedBox(height: 8),

//                   ..._phoneNumbers.asMap().entries.map(
//                     (e) => Padding(
//                       padding: const EdgeInsets.only(bottom: 8),
//                       child: _ContactCard(
//                         iconBg: const Color(0xFF16202D),
//                         icon: Icons.phone_outlined,
//                         iconColor: Colors.green,
//                         label: "Helpline ${e.key + 1}",
//                         value: _formatNumber(e.value),
//                         actionIcon: Icons.phone_forwarded_outlined,
//                         onTap: () => _openPhone(e.value),
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 16),

//                   // WhatsApp
//                   _SectionLabel("WHATSAPP"),
//                   const SizedBox(height: 8),

//                   ..._whatsappNumbers.asMap().entries.map(
//                     (e) => Padding(
//                       padding: const EdgeInsets.only(bottom: 8),
//                       child: _ContactCard(
//                         iconBg: const Color(0xFF16202D),
//                         icon: Icons.chat_outlined,
//                         iconColor: Colors.green,
//                         label: "WhatsApp ${e.key + 1}",
//                         value: _formatNumber(e.value),
//                         actionIcon: Icons.open_in_new,
//                         onTap: () => _openWhatsApp(e.value),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   String _formatNumber(String raw) {
//     final digits = raw.replaceAll(RegExp(r'[^\d]'), '');

//     if (digits.length == 12) {
//       return "+${digits.substring(0, 2)} "
//           "${digits.substring(2, 7)} "
//           "${digits.substring(7)}";
//     }

//     return raw;
//   }
// }

// // ─── SECTION LABEL ───────────────────────────────────────────────────────────
// class _SectionLabel extends StatelessWidget {
//   final String text;

//   const _SectionLabel(this.text);

//   @override
//   Widget build(BuildContext context) {
//     return Text(
//       text,
//       style: const TextStyle(
//         fontSize: 11,
//         fontWeight: FontWeight.w600,
//         color: _kOrange,
//         letterSpacing: 0.6,
//       ),
//     );
//   }
// }

// // ─── CONTACT CARD ────────────────────────────────────────────────────────────
// class _ContactCard extends StatelessWidget {
//   final Color iconBg;
//   final IconData icon;
//   final Color iconColor;
//   final String label;
//   final String value;
//   final IconData actionIcon;
//   final VoidCallback onTap;

//   const _ContactCard({
//     required this.iconBg,
//     required this.icon,
//     required this.iconColor,
//     required this.label,
//     required this.value,
//     required this.actionIcon,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Material(
//       color: _kCard,
//       borderRadius: BorderRadius.circular(14),
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(14),
//         child: Container(
//           padding: const EdgeInsets.symmetric(
//             horizontal: 14,
//             vertical: 13,
//           ),
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(14),
//             border: Border.all(
//               color: _kBorder,
//               width: 0.5,
//             ),
//           ),
//           child: Row(
//             children: [

//               Container(
//                 width: 38,
//                 height: 38,
//                 decoration: BoxDecoration(
//                   color: iconBg,
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: Icon(
//                   icon,
//                   size: 20,
//                   color: iconColor,
//                 ),
//               ),

//               const SizedBox(width: 12),

//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [

//                     Text(
//                       label,
//                       style: const TextStyle(
//                         fontSize: 11,
//                         color: _kTextMuted,
//                       ),
//                     ),

//                     const SizedBox(height: 2),

//                     Text(
//                       value,
//                       style: const TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w500,
//                         color: _kTextDark,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               const Icon(
//                 Icons.open_in_new,
//                 size: 16,
//                 color: _kTextMuted,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'contact_support_controller.dart'; // ← apna path sahi karo

const _kBg        = Color(0xFF0D1117);
const _kCard      = Color(0xFF111927);
const _kBorder    = Color(0xFF1A3A5A);
const _kTextDark  = Color(0xFFE8EAF0);
const _kTextMuted = Color(0xFF8FA3BF);
const _kOrange    = Color(0xFF0A9EF5);

void ContactSupportScreen() {
  Get.bottomSheet(
    const _LiveSupportSheet(),
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
  );
}

class _LiveSupportSheet extends StatelessWidget {
  const _LiveSupportSheet();

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(ContactSupportController()); // ← controller inject

    return Container(
      decoration: const BoxDecoration(
        color: _kBg,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Container(
            width: 40, height: 4,
            margin: const EdgeInsets.only(top: 12, bottom: 4),
            decoration: BoxDecoration(
              color: _kBorder,
              borderRadius: BorderRadius.circular(4),
            ),
          ),

          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            child: Row(
              children: [
                Container(
                  width: 42, height: 42,
                  decoration: BoxDecoration(
                    color: _kCard,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.headset_mic_outlined, color: _kOrange, size: 22),
                ),
                const SizedBox(width: 12),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Live Support",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: _kTextDark)),
                    SizedBox(height: 2),
                    Text("We're here to help you",
                        style: TextStyle(fontSize: 12, color: _kTextMuted)),
                  ],
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () => Get.back(),
                  child: Container(
                    width: 30, height: 30,
                    decoration: const BoxDecoration(color: _kCard, shape: BoxShape.circle),
                    child: const Icon(Icons.close, size: 16, color: _kTextDark),
                  ),
                ),
              ],
            ),
          ),

          Container(height: 0.5, color: _kBorder, margin: const EdgeInsets.symmetric(horizontal: 18)),

          // Content
          ConstrainedBox(
            constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.72),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(14, 14, 14, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // ── EMAIL ──
                  _SectionLabel("EMAIL"),
                  const SizedBox(height: 8),
                  _ContactCard(
                    iconBg: const Color(0xFF16202D),
                    icon: Icons.email_outlined,
                    iconColor: _kOrange,
                    label: "Support Email",
                    value: ctrl.supportEmail,
                    actionIcon: Icons.open_in_new,
                    onTap: () => ctrl.openEmail(),
                  ),

                  const SizedBox(height: 16),

                  // ── PHONE ──
                  _SectionLabel("PHONE"),
                  const SizedBox(height: 8),
                  ...ctrl.supportPhones.asMap().entries.map(
                    (e) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: _ContactCard(
                        iconBg: const Color(0xFF16202D),
                        icon: Icons.phone_outlined,
                        iconColor: Colors.green,
                        label: "Helpline ${e.key + 1}",
                        value: _formatNumber(e.value),
                        actionIcon: Icons.phone_forwarded_outlined,
                        onTap: () => ctrl.openPhone(e.value),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ── WHATSAPP ──
                  _SectionLabel("WHATSAPP"),
                  const SizedBox(height: 8),
                  ...ctrl.supportPhones.asMap().entries.map(
                    (e) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: _ContactCard(
                        iconBg: const Color(0xFF16202D),
                        icon: Icons.chat_outlined,
                        iconColor: Colors.green,
                        label: "WhatsApp ${e.key + 1}",
                        value: _formatNumber(e.value),
                        actionIcon: Icons.open_in_new,
                        onTap: () => ctrl.openWhatsApp(e.value),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatNumber(String raw) {
    final digits = raw.replaceAll(RegExp(r'[^\d]'), '');
    if (digits.length == 12) {
      return "+${digits.substring(0, 2)} ${digits.substring(2, 7)} ${digits.substring(7)}";
    }
    return raw;
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: const TextStyle(
            fontSize: 11, fontWeight: FontWeight.w600, color: _kOrange, letterSpacing: 0.6));
  }
}

class _ContactCard extends StatelessWidget {
  final Color iconBg;
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;
  final IconData actionIcon;
  final VoidCallback onTap;

  const _ContactCard({
    required this.iconBg,
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
    required this.actionIcon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: _kCard,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: _kBorder, width: 0.5),
          ),
          child: Row(
            children: [
              Container(
                width: 38, height: 38,
                decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(10)),
                child: Icon(icon, size: 20, color: iconColor),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label, style: const TextStyle(fontSize: 11, color: _kTextMuted)),
                    const SizedBox(height: 2),
                    Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: _kTextDark)),
                  ],
                ),
              ),
              const Icon(Icons.open_in_new, size: 16, color: _kTextMuted),
            ],
          ),
        ),
      ),
    );
  }
}