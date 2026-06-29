// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:mobilefactory/modules/distributor/add_retailer/add_retailer_page.dart';
// import 'package:mobilefactory/modules/distributor/total_retailer/retailer_card.dart';
// import 'package:mobilefactory/modules/distributor/total_retailer/retailer_controller.dart';



// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';
// // import 'package:mobilefactory/modules/distributor/add_retailer/add_retailer_page.dart';
// // import 'package:mobilefactory/modules/distributor/total_retailer/retailer_card.dart';
// // import 'package:mobilefactory/modules/distributor/total_retailer/retailer_controller.dart';

// class TotalRetailerListPage extends StatelessWidget {
//   final String title;
//   const TotalRetailerListPage({super.key, required this.title});


//   @override
//   Widget build(BuildContext context) {

//     // final type = title.toLowerCase().contains("active")
//     //     ? RetailerListType.active
//     //     : title.toLowerCase().contains("today")
//     //     ? RetailerListType.today
//     //     : RetailerListType.total;

//     final lower = title.toLowerCase();

//     // final isDistributor = lower.contains("distributor") && !lower.contains("sub");
//     // final isSubDistributor = lower.contains("sub distributor");

//     print("lower is >>>>>>>>>>${lower}");
//     final isDistributor = lower.contains("distributor") && !lower.contains("sub");
//     final isSubDistributor = lower.contains("sub distributor");
//     final isSubRetailer = lower.contains("sub-retailer"); // 👈 FIRST CHECK
//     final isRetailer = lower.contains("retailer") && !isSubRetailer;
//     // final isRetailer = lower.contains("retailer");
//     // final isSubRetailer = lower.contains("sub-retailer");
//     print("is Sub retailr >>>>>>>>>${isSubRetailer}");

//     // final status = lower.contains("active")
//     //     ? "active"
//     //     : lower.contains("deactive")
//     //     ? "inactive"
//     //     : null;
//     final status = lower.contains("deactive")
//         ? "inactive"   // 👈 API expects this
//         : lower.contains("active")
//         ? "active"
//         : null;

//     final type = lower.contains("today")
//         ? RetailerListType.today
//         : RetailerListType.total;


//     // final c = Get.put(RetailerController(listType: type), tag: title);

//     final c = Get.put(
//       RetailerController(
//         listType: type,
//         vendorType: isDistributor
//             ? "distributor"
//             : isSubDistributor
//             ? "sub_distributor"
//             : isSubRetailer
//             ? "retailer"   // ✅ FIXED
//             : isRetailer
//             ? "vendor"
//             : null,

//         status: status,
//         tag: title, // 🔥 ADD THIS

//       ),
//       tag: title,
//     );
//     return Scaffold(
//       backgroundColor: const Color(0xFFF6F8FF),
//       body: Column(
//         children: [
//           Container(
//             padding: const EdgeInsets.only(left: 8, right: 8, top: 50),
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [Color(0xFFDCE6FF), Color(0xFFF6F8FF)],
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//               ),
//             ),
//             child: Row(
//               children: [
//                 _circleBtn(Icons.arrow_back, () {
//                   Get.delete<RetailerController>(tag: title, force: true);
//                   Get.back();
//                 }),
//                 const SizedBox(width: 10),
//                 Text(
//                   title,maxLines:  1 ,
//                   style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
//                 ),
//                 const Spacer(),
//                 ElevatedButton.icon(
//                   onPressed: () => Get.to(AddRetailerPage()),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color(0xFF3D5CFF),
//                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
//                     padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//                   ),
//                   icon: const Icon(Icons.add, size: 15, color: Colors.white),
//                   label: const Text("Add Retailers", style: TextStyle(color: Colors.white)),
//                 ),
//               ],
//             ),
//           ),

//           const SizedBox(height: 10),

//           Padding(
//             padding: const EdgeInsets.all(16),
//             child: Container(
//               height: 48,
//               padding: const EdgeInsets.symmetric(horizontal: 14),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(30),
//                 boxShadow: const [BoxShadow(color: Color(0x14000000), blurRadius: 8)],
//               ),
//               child: Row(
//                 children: [
//                   const Icon(Icons.search, color: Colors.grey),
//                   const SizedBox(width: 10),
//                   Expanded(
//                     child: TextField(
//                       controller: c.searchCtrl,
//                       decoration: const InputDecoration(
//                         hintText: "Search name, ID, mobile, email",
//                         border: InputBorder.none,
//                       ),
//                     ),
//                   )
//                 ],
//               ),
//             ),
//           ),

//           Expanded(
//             child: Obx(() {
//               if (c.isLoading.value) {
//                 return const Center(
//                   child: CircularProgressIndicator(strokeWidth: 2.5, color: Color(0xFF3D5CFF)),
//                 );
//               }

//               if (c.filteredList.isEmpty) {
//                 return const Center(
//                   child: Text("No Retailers Found", style: TextStyle(fontSize: 14, color: Colors.grey)),
//                 );
//               }

//               return ListView.builder(
//                 controller: c.scrollController, // 🔥 ADD THIS

//                 padding: const EdgeInsets.symmetric(horizontal: 16),
//                 itemCount: c.filteredList.length,
//                 itemBuilder: (_, i) => RetailerCard(
//                   retailer: c.filteredList[i],
//                   controller: c, // ✅ pass controller so toggle works (tag issue solved)
//                 ),
//               );
//             }),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _circleBtn(IconData icon, VoidCallback onTap) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         height: 40,
//         width: 40,
//         decoration: BoxDecoration(color: Colors.white.withOpacity(0.5), shape: BoxShape.circle),
//         child: Icon(icon),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobilefactory/modules/distributor/add_retailer/add_retailer_page.dart';
import 'package:mobilefactory/modules/distributor/total_retailer/retailer_card.dart';
import 'package:mobilefactory/modules/distributor/total_retailer/retailer_controller.dart';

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

class TotalRetailerListPage extends StatelessWidget {
  final String title;
  const TotalRetailerListPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final lower = title.toLowerCase();

    print("lower is >>>>>>>>>>${lower}");
    final isDistributor = lower.contains("distributor") && !lower.contains("sub");
    final isSubDistributor = lower.contains("sub distributor");
    final isSubRetailer = lower.contains("sub-retailer");
    final isRetailer = lower.contains("retailer") && !isSubRetailer;
    print("is Sub retailr >>>>>>>>>${isSubRetailer}");

    final status = lower.contains("inactive") || lower.contains("deactive")
        ? "inactive"
        : lower.contains("active")
        ? "active"
        : null;

    final type = lower.contains("today")
        ? RetailerListType.today
        : RetailerListType.total;

    final c = Get.put(
      RetailerController(
        listType: type,
        vendorType: isDistributor
            ? "distributor"
            : isSubDistributor
            ? "sub_distributor"
            : isSubRetailer
            ? "retailer"
            : isRetailer
            ? "vendor"
            : null,
        status: status,
        tag: title,
      ),
      tag: title,
    );

    return Scaffold(
      backgroundColor: _kBg,
      body: Column(
        children: [
          // ── Header ──
          Container(
            padding: const EdgeInsets.only(left: 8, right: 8, top: 50, bottom: 12),
            decoration: const BoxDecoration(
              color: Color(0xFF0F1E3D),
              border: Border(
                bottom: BorderSide(color: _kCardBorder, width: 1),
              ),
            ),
            child: Row(
              children: [
                _circleBtn(Icons.arrow_back, () {
                  Get.delete<RetailerController>(tag: title, force: true);
                  Get.back();
                }),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: _kText,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton.icon(
                  onPressed: () => Get.to(AddRetailerPage()),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _kBlue,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24)),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    elevation: 0,
                  ),
                  icon: const Icon(Icons.add, size: 15, color: Colors.white),
                  label: const Text("Add Retailers",
                      style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          ),

          // ── Search ──
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: _kCard,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: _kCardBorder, width: 1),
              ),
              child: Row(
                children: [
                  const Icon(Icons.search, color: _kMuted),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: c.searchCtrl,
                      style: const TextStyle(color: _kText),
                      decoration: const InputDecoration(
                        hintText: "Search name, ID, mobile, email",
                        hintStyle: TextStyle(color: _kMuted),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── List ──
          Expanded(
            child: Obx(() {
              if (c.isLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(
                      strokeWidth: 2.5, color: _kBlueDark),
                );
              }

              if (c.filteredList.isEmpty) {
                return const Center(
                  child: Text("No Retailers Found",
                      style: TextStyle(fontSize: 14, color: _kMuted)),
                );
              }

              return ListView.builder(
                controller: c.scrollController,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: c.filteredList.length,
                itemBuilder: (_, i) => RetailerCard(
                  retailer: c.filteredList[i],
                  controller: c,
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _circleBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          color: _kCard,
          shape: BoxShape.circle,
          border: Border.all(color: _kCardBorder, width: 1),
        ),
        child: Icon(icon, color: _kBlueDark),
      ),
    );
  }
}