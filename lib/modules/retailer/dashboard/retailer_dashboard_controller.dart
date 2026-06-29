
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:mobilefactory/app/services/profile_api_services.dart';
import 'package:mobilefactory/app/services/retailer_dashboard_service.dart';
import 'package:mobilefactory/app/services/key_summary_service.dart';
import 'package:mobilefactory/model/dashboard_response.dart';
import 'package:mobilefactory/modules/retailer/qr_code/qr_dialog_helper.dart';

class RetailerDashboardController extends GetxController {

  final name = ''.obs;
  final email = ''.obs;
  final profileImage = 'assets/images/profile.png'.obs;
  final userId = ''.obs;

  final isLoading = false.obs;
  final isDashboardLoading = false.obs;

  final _profileService = ProfileService();
  final _dashboardService = RetailerDashboardService();
  final _keySummaryService = KeySummaryService();

  // ✅ Customer Stats
  final totalUsers = 0.obs;
  final activeUsers = 0.obs;
  final lockUser = 0.obs;
  final todayActivation = 0.obs;

  // ✅ Sub Retailer
  final totalSubRetailer   = 0.obs;
  final activeSubRetailer  = 0.obs;
  final deActiveSubRetailer = 0.obs;

  // ✅ Key balance
  final keyBalance   = 0.obs;
  final upcomingEmi  = 0.obs;

  // ✅ Availability
  final androidAvailable = 0.obs;
  final iphoneAvailable  = 0.obs;

  // ─── ANDROID KEY STATS (New Key) ──────────────────────────────────────────
  final androidKeyTotal   = 0.obs;
  final androidKeyActive  = 0.obs;
  final androidKeyLock    = 0.obs;
  final androidKeyRemove  = 0.obs;
  final androidKeyPending = 0.obs;

  // ─── RUNNING KEY STATS ────────────────────────────────────────────────────
  final runningKeyTotal   = 0.obs;
  final runningKeyActive  = 0.obs;
  final runningKeyLock    = 0.obs;
  final runningKeyRemove  = 0.obs;
  final runningKeyPending = 0.obs;

  // ─── BANNER ───────────────────────────────────────────────────────────────
  final bannerPage   = 0.obs;
  RxInt currentBanner = 0.obs;
  final bannerList   = <String>[].obs;
  PageController pageController = PageController();

  // ─── QR ───────────────────────────────────────────────────────────────────
  bool _qrDialogOpenedOnce = false;

  final runningQrUrl    = ''.obs;
  final newKeyQrUrl     = ''.obs;
  final runningQrLabel  = ''.obs;
  final runningEnrollLink = ''.obs;
  final newKeyQrLabel   = ''.obs;
  final newKeyEnrollLink = ''.obs;

  DashAppUpdate? appUpdateData;
  final userType = ''.obs;

  Timer? _timer;

  // ─── AUTO SLIDE ───────────────────────────────────────────────────────────
  void autoSlide() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!pageController.hasClients || bannerList.length <= 1) return;
      int next = (currentBanner.value + 1) % bannerList.length;
      pageController.animateToPage(
        next,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    });
  }

  // ─── FETCH PROFILE ────────────────────────────────────────────────────────
  Future<void> fetchProfile() async {
    isLoading.value = true;
    final resp = await _profileService.getProfile();
    isLoading.value = false;

    if (resp?.status != 200 || resp?.data?.user == null) {
      debugPrint("❌ Failed to load profile");
      return;
    }

    final user = resp!.data!.user!;
    name.value  = user.displayName;
    email.value = user.email ?? '';
    debugPrint("✅ PROFILE LOADED — Name: ${name.value}, Email: ${email.value}");
  }

  // ─── FETCH DASHBOARD ──────────────────────────────────────────────────────
  Future<void> fetchRetailerDashboard() async {
    isDashboardLoading.value = true;
    final resp = await _dashboardService.getRetailerDashboard();
    isDashboardLoading.value = false;

    if (resp == null || resp.success != true || resp.data == null) {
      debugPrint("❌ Failed to load dashboard: ${resp?.message}");
      return;
    }

    final d = resp.data!;

    // ── BANNERS ──────────────────────────────────────────────────────────────
    bannerList.value = (d.banners as List)
        .where((b) => b["isActive"] == true)
        .map<String>((b) => b["imageUrl"] ?? "")
        .where((url) => url.isNotEmpty)
        .toList();

    // ── USER ─────────────────────────────────────────────────────────────────
    userId.value       = d.user?.id ?? "";
    profileImage.value = d.user?.profileImage ?? '';
    name.value         = d.user?.name  ?? name.value;
    email.value        = d.user?.email ?? email.value;
    userType.value     = d.user?.type  ?? "";
    debugPrint("🔥 USER TYPE: ${userType.value}");

    // ── QR ───────────────────────────────────────────────────────────────────
    runningQrUrl.value    = d.homeQR?.qrImageUrl    ?? "";
    runningEnrollLink.value = d.homeQR?.enrollmentLink ?? "";
    newKeyQrUrl.value     = d.qrCodeRecord?.qrImageUrl    ?? "";
    newKeyEnrollLink.value = d.qrCodeRecord?.enrollmentLink ?? "";

    // ── CUSTOMER STATS ────────────────────────────────────────────────────────
    totalUsers.value     = d.customers?.self?.total    ?? 0;
    activeUsers.value    = d.customers?.self?.active   ?? 0;
    lockUser.value       = d.customers?.self?.lock     ?? 0;
    todayActivation.value = d.customers?.self?.newToday?.total ?? 0;
    upcomingEmi.value    = d.customers?.emi?.active    ?? 0;

    // ── SUB RETAILER ──────────────────────────────────────────────────────────
    final vendorState = d.vendorStats?.byType;
    totalSubRetailer.value    = vendorState?.retailer?.total    ?? 0;
    activeSubRetailer.value   = vendorState?.retailer?.active   ?? 0;
    deActiveSubRetailer.value = vendorState?.retailer?.inactive ?? 0;

    // ── KEY BALANCE ───────────────────────────────────────────────────────────
    keyBalance.value = d.keys?.totalBalance ?? 0;

    // ── ANDROID KEY & RUNNING KEY STATS ──────────────────────────────────────
    // These are now populated accurately by fetchKeySummary() in refreshAll().
    // We removed the fallback assignments here to prevent race conditions 
    // where this API might finish after fetchKeySummary and overwrite the stats to 0.

    // ── APP UPDATE ────────────────────────────────────────────────────────────
    checkAppUpdate(d.appUpdate);
    appUpdateData = d.appUpdate;

    // ── QR DIALOG AFTER ADD KEY ───────────────────────────────────────────────
    final args = Get.arguments;
    final shouldOpen  = (args is Map && args["showQrAfterDashboard"] == true);
    final passedUserId = (args is Map) ? args["qrUserId"] ?? "" : "";

    if (passedUserId.isNotEmpty) {
      runningQrLabel.value = passedUserId;
      newKeyQrLabel.value  = passedUserId;
    }

    if (shouldOpen && !_qrDialogOpenedOnce) {
      _qrDialogOpenedOnce = true;
      args["showQrAfterDashboard"] = false;

      final source = args["source"];

      if (source == "afterAddKey") {
        debugPrint("🆕 SHOWING NEW KEY QR — URL: ${newKeyQrUrl.value}");
        if (newKeyQrUrl.value.isNotEmpty) {
          Future.delayed(const Duration(milliseconds: 200), () {
            QrDialogHelper.openFromDashboard(
              qrImageUrl: newKeyQrUrl.value,
              qrLabel: newKeyQrLabel.value,
              enrollmentLink: newKeyEnrollLink.value,
            );
          });
        }
      } else {
        debugPrint("🏠 SHOWING RUNNING KEY QR — URL: ${runningQrUrl.value}");
        if (runningQrUrl.value.isNotEmpty) {
          Future.delayed(const Duration(milliseconds: 200), () {
            QrDialogHelper.openFromDashboard(
              qrImageUrl: runningQrUrl.value,
              qrLabel: runningQrLabel.value,
              enrollmentLink: runningEnrollLink.value,
            );
          });
        }
      }
    }
     userType.value     = d.user?.type  ?? "";
     debugPrint("🔥 USER TYPE ++++++++++++++++++++++++++++++++++++++++++: ${userType.value}");
    debugPrint(
      "✅ DASH UPDATED: name=${name.value}, total=${totalUsers.value}, "
      "active=${activeUsers.value}, key=${keyBalance.value}, "
      "androidTotal=${androidKeyTotal.value}, runningTotal=${runningKeyTotal.value}",
      
    );
  }

  // ─── REFRESH ──────────────────────────────────────────────────────────────
  Future<void> refreshAll() async {
    await Future.wait([fetchRetailerDashboard(), fetchKeySummary()]);
  }

  // ─── FETCH KEY SUMMARY ────────────────────────────────────────────────────
  Future<void> fetchKeySummary() async {
    try {
      final resp = await _keySummaryService.getKeySummary();
      if (resp == null || resp.status != 200 || resp.data == null) return;
      
      final d = resp.data!;
      androidKeyTotal.value   = d.newKey;
      androidKeyActive.value  = d.total.active;
      androidKeyLock.value    = d.total.lock;
      androidKeyRemove.value  = d.total.remove;
      androidKeyPending.value = d.total.pending;

      runningKeyTotal.value   = d.runningKey;
      runningKeyActive.value  = d.running.active;
      runningKeyLock.value    = d.running.lock;
      runningKeyRemove.value  = d.running.remove;
      runningKeyPending.value = d.running.pending;

      androidAvailable.value = d.androidAvailable;
      iphoneAvailable.value = d.iphoneAvailable;
      
      debugPrint("✅ Dashboard Key Summary updated");
    } catch (e) {
      debugPrint("❌ Dashboard Key Summary error: $e");
    }
  }

  // ─── APP UPDATE ───────────────────────────────────────────────────────────
  Future<void> checkAppUpdate(DashAppUpdate? update) async {
    if (update == null) return;
    try {
      final packageInfo  = await PackageInfo.fromPlatform();
      final currentBuild = int.tryParse(packageInfo.buildNumber) ?? 0;
      final serverBuild  = int.tryParse(update.versionCode ?? "0") ?? 0;
      debugPrint("📱 BUILD: $currentBuild  🌐 SERVER BUILD: $serverBuild");
      if (serverBuild > currentBuild) _showUpdateDialog(update);
    } catch (e) {
      debugPrint("❌ Update check failed: $e");
    }
  }

  void _showUpdateDialog(DashAppUpdate update) {
    Get.dialog(
      WillPopScope(
        onWillPop: () async => !(update.forceUpdate ?? false),
        child: Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                colors: [Color(0xFFEEF2FF), Colors.white],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.system_update, size: 50, color: Colors.blue),
                const SizedBox(height: 10),
                const Text("Update Available 🚀",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text("Version ${update.versionName}",
                    style: const TextStyle(fontSize: 14)),
                const SizedBox(height: 10),
                Text(update.changelog ?? "",
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 13)),
                const SizedBox(height: 20),
                Row(
                  children: [
                    if (!(update.forceUpdate ?? false)) ...[
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Get.back(),
                          child: const Text("Later"),
                        ),
                      ),
                      const SizedBox(width: 10),
                    ],
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () async {
                          final urlString = update.downloadUrl ?? "";
                          if (urlString.isEmpty) {
                            Get.snackbar("Error", "Invalid download URL");
                            return;
                          }
                          final success = await launchUrl(
                            Uri.parse(urlString),
                            mode: LaunchMode.externalApplication,
                          );
                          if (!success) {
                            Get.snackbar("Error", "Unable to open update link");
                          }
                        },
                        child: const Text("Update Now"),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      barrierDismissible: !(update.forceUpdate ?? false),
    );
  }

  // ─── LIFECYCLE ────────────────────────────────────────────────────────────
  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      refreshAll();
    });
    autoSlide();
    
  }

  @override
  void onClose() {
    _timer?.cancel();
    pageController.dispose();
    super.onClose();
  }
Future<void> refreshData() async {
  try {
    isLoading.value = true;

    await refreshAll(); // yahi tumhara actual reload method hai

    update(); // UI rebuild
  } catch (e) {
    debugPrint("Refresh Error: $e");
  } finally {
    isLoading.value = false;
  }
}

}
