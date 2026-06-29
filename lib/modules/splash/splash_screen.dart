
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'splash_controller.dart';

// class SplashScreen extends GetView<SplashController> {
//   const SplashScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Obx(() {
//           return Transform.scale(
//             scale: controller.scale.value,
//             child: Transform.rotate(
//               angle: controller.rotation.value,
//               child: Image.asset(
//                 "assets/images/logo.png",
//                 width: 150,
//               ),
//             ),
//           );
//         }),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'splash_controller.dart';

class SplashScreen extends GetView<SplashController> {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Center(
        child: Obx(() {
          return Transform.scale(
            scale: controller.scale.value,
            child: Container(
              width: 200,
              height: 200,

              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),

              child: ClipOval(
                child: Image.asset(
                  "assets/images/logo.png",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}