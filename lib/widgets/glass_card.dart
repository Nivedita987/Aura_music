// // import 'dart:ui';
// // import 'package:flutter/material.dart';

// // class GlassCard extends StatelessWidget {
// //   final Widget child;
// //   final double height;
// //   final double width;

// //   const GlassCard({
// //     super.key,
// //     required this.child,
// //     this.height = 160,
// //     this.width = double.infinity,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return ClipRRect(
// //       borderRadius: BorderRadius.circular(24),
// //       child: BackdropFilter(
// //         filter: ImageFilter.blur(
// //           sigmaX: 20,
// //           sigmaY: 20,
// //         ),
// //         child: Container(
// //           height: height,
// //           width: width,
// //           decoration: BoxDecoration(
// //             borderRadius: BorderRadius.circular(24),
// //             color: Colors.white.withValues(alpha: 0.08),
// //             border: Border.all(
// //               color: Colors.white.withValues(alpha: 0.1),
// //             ),
// //           ),
// //           child: child,
// //         ),
// //       ),
// //     );
// //   }
// // }




// import 'dart:ui';
// import 'package:flutter/material.dart';

// class GlassCard extends StatelessWidget {
//   final Widget child;
//   final double height;
//   final double width;

//   const GlassCard({
//     super.key,
//     required this.child,
//     this.height = 150,
//     this.width = double.infinity,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return ClipRRect(
//       borderRadius: BorderRadius.circular(24),

//       child: BackdropFilter(
//         filter: ImageFilter.blur(
//           sigmaX: 15,
//           sigmaY: 15,
//         ),

//         child: Container(
//           height: height,
//           width: width,

//           decoration: BoxDecoration(
//             borderRadius:
//                 BorderRadius.circular(24),

//             color:
//                 // Colors.white.withValues(alpha: 0.08),
//                 Colors.white.withValues(alpha: 0.04),
//             border: Border.all(
//               // color: Colors.white
//               //     .withValues(alpha: 0.1),
//                 color: Colors.white.withValues(alpha: 0.18),
//                  width: 1.2,

//             ),
//             boxShadow: [
//               BoxShadow(
//                 color: const Color(0xff8B5CF6)
//                     .withValues(alpha: 0.15),
//                 blurRadius: 25,
//                 spreadRadius: 1,
//               ),
//             ],
//           ),

//           child: child,
//         ),
//       ),
//     );
//   }
// }

import 'dart:ui';
import 'package:flutter/material.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final double? height;
  final double? width;

  const GlassCard({
    super.key,
    required this.child,
    this.height,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),

      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 20,
          sigmaY: 20,
        ),

        child: Container(
          height: height,
          width: width,

          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),

            color: Colors.white.withValues(
              alpha: 0.08,
            ),

            border: Border.all(
              color: Colors.white.withValues(
                alpha: 0.15,
              ),
            ),
          ),

          child: child,
        ),
      ),
    );
  }
}