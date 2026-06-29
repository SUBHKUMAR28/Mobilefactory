
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:mobilefactory/app/constants/app_colors.dart';
// import 'key_transactions_controller.dart';

// // ─── COLORS ───────────────────────────────────────────────────────────────────
// const _kOrange     = Color(0xFFFF7A2F);
// const _kOrangeDark = Color(0xFFFF6F00);
// const _kBg         = Color(0xFFFFF5EE);
// const _kCard       = Colors.white;
// const _kBorder     = Color(0xFFF0D0B0);
// const _kIconBg     = Color(0xFFFFF0E6);
// const _kIconColor  = Color(0xFFE85D04);
// const _kTextDark   = Color(0xFF2A1500);
// const _kTextMuted  = Color(0xFFC0A090);

// class KeyTransactionsPage extends StatelessWidget {
//   KeyTransactionsPage({super.key});

//   final ctrl = Get.put(KeyTransactionsController());

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: _kBg,
//       body: Column(
//         children: [
//           // ── BHAGWA HEADER ──────────────────────────────────────────────────
//           _buildHeader(),

//           // ── BODY ───────────────────────────────────────────────────────────
//           Expanded(
//             child: RefreshIndicator(
//               color: _kOrangeDark,
//               onRefresh: () async => await ctrl.fetchFirstPage(),
//               child: Obx(() => SingleChildScrollView(
//                 controller: ctrl.scrollController,
//                 physics: const AlwaysScrollableScrollPhysics(),
//                 padding: const EdgeInsets.symmetric(
//                     horizontal: 16, vertical: 16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     _transactionList(),

//                     if (ctrl.isLoadingMore.value)
//                       const Center(
//                         child: Padding(
//                           padding: EdgeInsets.all(16),
//                           child: CircularProgressIndicator(
//                               color: _kOrangeDark),
//                         ),
//                       ),

//                     const SizedBox(height: 30),
//                   ],
//                 ),
//               )),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ── HEADER ──────────────────────────────────────────────────────────────────
//   Widget _buildHeader() {
//     return Container(
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           colors: [Color(0xFFFF8C42), Color(0xFFFF6F00)],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.only(
//           bottomLeft: Radius.circular(28),
//           bottomRight: Radius.circular(28),
//         ),
//       ),
//       child: SafeArea(
//         bottom: false,
//         child: Padding(
//           padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
//           child: Column(
//             children: [
//               // ── TOP ROW ──────────────────────────────────────────────────
//               Row(
//                 children: [
//                   GestureDetector(
//                     onTap: () => Get.back(),
//                     child: Container(
//                       width: 38,
//                       height: 38,
//                       decoration: BoxDecoration(
//                         color: Colors.white.withOpacity(0.2),
//                         shape: BoxShape.circle,
//                       ),
//                       child: const Icon(Icons.arrow_back,
//                           color: Colors.white, size: 20),
//                     ),
//                   ),
//                   const SizedBox(width: 14),
//                   const Text(
//                     "Key Transactions",
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontWeight: FontWeight.w700,
//                       fontSize: 20,
//                       letterSpacing: 0.3,
//                     ),
//                   ),
//                   const Spacer(),
//                   Container(
//                     padding: const EdgeInsets.all(8),
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.18),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: const Icon(Icons.receipt_long_outlined,
//                         color: Colors.white, size: 20),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // ── TRANSACTION LIST ────────────────────────────────────────────────────────
//   Widget _transactionList() {
//     return Obx(() {
//       final list = ctrl.filteredTransactions;

//       if (ctrl.isLoading.value) {
//         return const Center(
//           child: Padding(
//             padding: EdgeInsets.only(top: 60),
//             child: CircularProgressIndicator(color: _kOrangeDark),
//           ),
//         );
//       }

//       if (list.isEmpty) {
//         return Padding(
//           padding: const EdgeInsets.only(top: 60),
//           child: Center(
//             child: Column(
//               children: [
//                 Container(
//                   width: 70,
//                   height: 70,
//                   decoration: BoxDecoration(
//                     color: _kIconBg,
//                     shape: BoxShape.circle,
//                     border: Border.all(color: _kBorder, width: 1),
//                   ),
//                   child: const Icon(Icons.receipt_outlined,
//                       size: 32, color: _kIconColor),
//                 ),
//                 const SizedBox(height: 14),
//                 const Text(
//                   "No Transactions Found",
//                   style: TextStyle(
//                     fontSize: 15,
//                     fontWeight: FontWeight.w600,
//                     color: _kTextDark,
//                   ),
//                 ),
//                 const SizedBox(height: 6),
//                 const Text(
//                   "Pull down to refresh",
//                   style: TextStyle(fontSize: 12, color: _kTextMuted),
//                 ),
//               ],
//             ),
//           ),
//         );
//       }

//       return ListView.builder(
//         shrinkWrap: true,
//         physics: const NeverScrollableScrollPhysics(),
//         itemCount: list.length,
//         itemBuilder: (_, i) => _transactionCard(list[i]),
//       );
//     });
//   }

//   // ── TRANSACTION CARD ────────────────────────────────────────────────────────
//   Widget _transactionCard(TransactionModel t) {
//     final isCredit = t.isCredit;
//     final color =
//         isCredit ? const Color(0xFF2E7D32) : const Color(0xFFC62828);
//     final bgColor =
//         isCredit ? const Color(0xFFE8F5E9) : const Color(0xFFFFEBEE);
//     final icon = isCredit ? Icons.call_received : Icons.call_made;
//     final label = isCredit ? "Credit" : "Debit";

//     return Container(
//       margin: const EdgeInsets.only(bottom: 12),
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: _kCard,
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(color: _kBorder, width: 0.5),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.orange.withOpacity(0.05),
//             blurRadius: 8,
//             offset: const Offset(0, 3),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           // ── ICON ─────────────────────────────────────────────────────────
//           Container(
//             width: 46,
//             height: 46,
//             decoration: BoxDecoration(
//               color: bgColor,
//               shape: BoxShape.circle,
//               border: Border.all(
//                   color: color.withOpacity(0.25), width: 1),
//             ),
//             child: Icon(icon, color: color, size: 20),
//           ),

//           const SizedBox(width: 12),

//           // ── INFO ──────────────────────────────────────────────────────────
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 8, vertical: 3),
//                       decoration: BoxDecoration(
//                         color: bgColor,
//                         borderRadius: BorderRadius.circular(20),
//                       ),
//                       child: Text(
//                         label,
//                         style: TextStyle(
//                           fontSize: 11,
//                           color: color,
//                           fontWeight: FontWeight.w700,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 6),
//                     Expanded(
//                       child: Text(
//                         t.title,
//                         style: const TextStyle(
//                           fontSize: 13,
//                           fontWeight: FontWeight.w600,
//                           color: _kTextDark,
//                         ),
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 5),
//                 Text(
//                   t.name,
//                   style: const TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w600,
//                     color: _kTextDark,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Row(
//                   children: [
//                     const Icon(Icons.access_time_outlined,
//                         size: 11, color: _kTextMuted),
//                     const SizedBox(width: 4),
//                     Text(
//                       '${t.date}  •  ${t.time}',
//                       style: const TextStyle(
//                           fontSize: 11, color: _kTextMuted),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),

//           const SizedBox(width: 10),

//           // ── AMOUNT ────────────────────────────────────────────────────────
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.end,
//             children: [
//               Text(
//                 t.amount,
//                 style: TextStyle(
//                   fontSize: 17,
//                   fontWeight: FontWeight.w800,
//                   color: color,
//                 ),
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 "keys",
//                 style: TextStyle(
//                   fontSize: 11,
//                   color: color.withOpacity(0.6),
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobilefactory/app/constants/app_colors.dart';
import 'key_transactions_controller.dart';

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

class KeyTransactionsPage extends StatelessWidget {
  KeyTransactionsPage({super.key});

  final ctrl = Get.put(KeyTransactionsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: RefreshIndicator(
              color: _kBlueDark,
              backgroundColor: _kCard,
              onRefresh: () async => await ctrl.fetchFirstPage(),
              child: Obx(() => SingleChildScrollView(
                    controller: ctrl.scrollController,
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _transactionList(),
                        if (ctrl.isLoadingMore.value)
                          const Center(
                            child: Padding(
                              padding: EdgeInsets.all(16),
                              child: CircularProgressIndicator(
                                  color: _kBlueDark),
                            ),
                          ),
                        const SizedBox(height: 30),
                      ],
                    ),
                  )),
            ),
          ),
        ],
      ),
    );
  }

  // ── Header ───────────────────────────────────────────────────────────────────
  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1A3B8F), Color(0xFF0D1117)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
        border: Border(
          bottom: BorderSide(color: _kCardBorder, width: 1),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
          child: Row(
            children: [
              GestureDetector(
                onTap: () => Get.back(),
                child: Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    shape: BoxShape.circle,
                    border: Border.all(color: _kCardBorder, width: 1),
                  ),
                  child: const Icon(Icons.arrow_back,
                      color: _kText, size: 20),
                ),
              ),
              const SizedBox(width: 14),
              const Text(
                "Key Transactions",
                style: TextStyle(
                  color: _kText,
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                  letterSpacing: 0.3,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: _kBlueDark.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: _kCardBorder, width: 1),
                ),
                child: const Icon(Icons.receipt_long_outlined,
                    color: _kBlueDark, size: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Transaction List ─────────────────────────────────────────────────────────
  Widget _transactionList() {
    return Obx(() {
      final list = ctrl.filteredTransactions;

      if (ctrl.isLoading.value) {
        return const Center(
          child: Padding(
            padding: EdgeInsets.only(top: 60),
            child: CircularProgressIndicator(color: _kBlueDark),
          ),
        );
      }

      if (list.isEmpty) {
        return Padding(
          padding: const EdgeInsets.only(top: 60),
          child: Center(
            child: Column(
              children: [
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    color: _kCard,
                    shape: BoxShape.circle,
                    border: Border.all(color: _kCardBorder, width: 1),
                  ),
                  child: const Icon(Icons.receipt_outlined,
                      size: 32, color: _kMuted),
                ),
                const SizedBox(height: 14),
                const Text(
                  "No Transactions Found",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: _kText,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  "Pull down to refresh",
                  style: TextStyle(fontSize: 12, color: _kMuted),
                ),
              ],
            ),
          ),
        );
      }

      return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: list.length,
        itemBuilder: (_, i) => _transactionCard(list[i]),
      );
    });
  }

  // ── Transaction Card ─────────────────────────────────────────────────────────
  Widget _transactionCard(TransactionModel t) {
    final isCredit = t.isCredit;
    final color = isCredit
        ? const Color(0xFF1B8A4C)   // _kGreen
        : const Color(0xFFEF4444);  // red
    final bgColor = isCredit
        ? const Color(0xFF1B8A4C)
        : const Color(0xFFEF4444);
    final icon = isCredit ? Icons.call_received : Icons.call_made;
    final label = isCredit ? "Credit" : "Debit";

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _kCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _kCardBorder, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          // Icon
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: bgColor.withOpacity(0.12),
              shape: BoxShape.circle,
              border: Border.all(
                  color: bgColor.withOpacity(0.3), width: 1),
            ),
            child: Icon(icon, color: color, size: 20),
          ),

          const SizedBox(width: 12),

          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: bgColor.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: bgColor.withOpacity(0.3), width: 0.8),
                      ),
                      child: Text(
                        label,
                        style: TextStyle(
                          fontSize: 11,
                          color: color,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        t.title,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: _kText,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Text(
                  t.name,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: _kBlueDark,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.access_time_outlined,
                        size: 11, color: _kMuted),
                    const SizedBox(width: 4),
                    Text(
                      '${t.date}  •  ${t.time}',
                      style: const TextStyle(
                          fontSize: 11, color: _kMuted),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 10),

          // Amount
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                t.amount,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: color,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "keys",
                style: TextStyle(
                  fontSize: 11,
                  color: color.withOpacity(0.6),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}