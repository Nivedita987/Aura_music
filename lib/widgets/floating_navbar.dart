// import 'dart:ui';
// import 'package:flutter/material.dart';

// class FloatingNavBar extends StatelessWidget {
//   final int selectedIndex;
//   final Function(int) onTap;

//   const FloatingNavBar({
//     super.key,
//     required this.selectedIndex,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Positioned(
//       bottom: 25,
//       left: 20,
//       right: 20,
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(30),
//         child: BackdropFilter(
//           filter: ImageFilter.blur(
//             sigmaX: 20,
//             sigmaY: 20,
//           ),
//           child: Container(
//             height: 70,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(30),
//               color: Colors.white.withValues(alpha: 0.08),
//               border: Border.all(
//                 color: Colors.white.withValues(alpha: 0.15),
//               ),
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 _navItem(Icons.home_rounded, 0),
//                 _navItem(Icons.library_music_rounded, 1),
//                 _navItem(Icons.playlist_play_rounded, 2),
//                 _navItem(Icons.settings_rounded, 3),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _navItem(IconData icon, int index) {
//     final bool active = selectedIndex == index;

//     return GestureDetector(
//       onTap: () => onTap(index),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 250),
//         padding: const EdgeInsets.all(10),
//         decoration: BoxDecoration(
//           shape: BoxShape.circle,
//           color: active
//               ? Colors.white.withValues(alpha: 0.15)
//               : Colors.transparent,
//         ),
//         child: Icon(
//           icon,
//           color: active ? Colors.white : Colors.white54,
//           size: 28,
//         ),
//       ),
//     );
//   }
// }


import 'dart:ui';
import 'package:flutter/material.dart';

class FloatingNavbar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTap;

  const FloatingNavbar({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 20,
          sigmaY: 20,
        ),
        child: Container(
          width: 330,
          height: 70,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.15),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _item(Icons.home_rounded, 0),
              _item(Icons.library_music_rounded, 1),
              _item(Icons.queue_music_rounded, 2),
              _item(Icons.settings_rounded, 3),
            ],
          ),
        ),
      ),
    );
  }

  Widget _item(IconData icon, int index) {
    final selected = selectedIndex == index;

    return GestureDetector(
      onTap: () => onTap(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: selected
              ? Colors.blueAccent.withValues(alpha: 0.25)
              : Colors.transparent,
        ),
        child: Icon(
          icon,
          size: 28,
          color: selected
              ? Colors.white
              : Colors.white70,
        ),
      ),
    );
  }
}