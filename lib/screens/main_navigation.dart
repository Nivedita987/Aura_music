// import 'package:flutter/material.dart';

// import 'home/home_screen.dart';
// import 'library/library_screen.dart';
// import 'playlist/playlist_screen.dart';
// import 'settings/settings_screen.dart';
// import '../widgets/floating_navbar.dart';
// import '../widgets/mini_player.dart';

// class MainNavigation extends StatefulWidget {
//   const MainNavigation({super.key});

//   @override
//   State<MainNavigation> createState() => _MainNavigationState();
// }

// class _MainNavigationState extends State<MainNavigation> {
//   int currentIndex = 0;

//   final pages = const [
//     HomeScreen(),
//     LibraryScreen(),
//     PlaylistScreen(),
//     SettingsScreen(),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       extendBody: true, // IMPORTANT for floating UI

//       body: Stack(
//         children: [
//           pages[currentIndex],

//           // ONLY show mini player on HOME
//           if (currentIndex == 0)
//             const Positioned(
//               left: 16,
//               right: 16,
//               bottom: 110,
//               child: MiniPlayer(),
//             ),
//         ],
//       ),

//       bottomNavigationBar: FloatingNavbar(
//         selectedIndex: currentIndex,
//         onTap: (index) {
//           setState(() {
//             currentIndex = index;
//           });
//         },
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'home/home_screen.dart';
import 'library/library_screen.dart';
import 'playlist/playlist_screen.dart';
import 'settings/settings_screen.dart';
import '../widgets/floating_navbar.dart';
import '../widgets/mini_player.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int index = 0;

  final pages = const [
    HomeScreen(),
    LibraryScreen(),
    PlaylistScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: Stack(
        children: [
          // 🌍 Pages
          IndexedStack(
            index: index,
            children: pages,
          ),

          // 🎧 Floating Mini Player (REAL floating)
          const Positioned(
            left: 16,
            right: 16,
            bottom: 95,
            child: MiniPlayer(),
          ),
          // 🔥 Floating Bottom Nav
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: FloatingNavbar(
              selectedIndex: index,
              onTap: (i) {
                setState(() => index = i);
              },
            ),
          ),
        ],
      ),
    );
  }
}