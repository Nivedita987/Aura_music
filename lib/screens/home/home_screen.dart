// import 'package:flutter/material.dart';
// import '../../widgets/neon_background.dart';
// import '../player/music_player_screen.dart';

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         const NeonBackground(),

//         SafeArea(
//           child: Column(
//             children: [
//               // TOP BAR
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     const Text(
//                       "Aura Music",
//                       style: TextStyle(
//                         fontSize: 26,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                       ),
//                     ),
//                     IconButton(
//                       icon: const Icon(Icons.search, color: Colors.white),
//                       onPressed: () {},
//                     )
//                   ],
//                 ),
//               ),

//               // SCROLLABLE CONTENT
//               Expanded(
//                 child: SingleChildScrollView(
//                   physics: const BouncingScrollPhysics(),
//                   child: Padding(
//                     padding: const EdgeInsets.only(bottom: 180), // IMPORTANT for mini player space
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         const SizedBox(height: 20),

//                         // FEEL THE SOUND CARD (like screenshot)
//                         Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 16),
//                           child: Container(
//                             height: 160,
//                             width: double.infinity,
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(24),
//                               gradient: const LinearGradient(
//                                 colors: [
//                                   Color(0xFF6C5CE7),
//                                   Color(0xFF341F97),
//                                   Color(0xFF0F0F1A),
//                                 ],
//                               ),
//                             ),
//                             child: const Padding(
//                               padding: EdgeInsets.all(20),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Text(
//                                     "Feel the Sound",
//                                     style: TextStyle(
//                                       fontSize: 22,
//                                       fontWeight: FontWeight.bold,
//                                       color: Colors.white,
//                                     ),
//                                   ),
//                                   SizedBox(height: 8),
//                                   Text(
//                                     "Neon experience • Offline music • Pure vibe",
//                                     style: TextStyle(color: Colors.white70),
//                                   )
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),

//                         const SizedBox(height: 30),

//                         // RECENTLY PLAYED
//                         const Padding(
//                           padding: EdgeInsets.symmetric(horizontal: 16),
//                           child: Text(
//                             "Recently Played",
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),

//                         const SizedBox(height: 10),

//                         SizedBox(
//                           height: 140,
//                           child: ListView.builder(
//                             scrollDirection: Axis.horizontal,
//                             padding: const EdgeInsets.symmetric(horizontal: 16),
//                             itemCount: 6,
//                             itemBuilder: (context, index) {
//                               return GestureDetector(
//                                 onTap: () {
//                                   Navigator.push(
//                                     context,
//                                     MaterialPageRoute(
//                                       builder: (_) => const MusicPlayerScreen(),
//                                     ),
//                                   );
//                                 },
//                                 child: Container(
//                                   width: 110,
//                                   margin: const EdgeInsets.only(right: 12),
//                                   decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.circular(20),
//                                     color: Colors.white10,
//                                   ),
//                                   child: const Center(
//                                     child: Text(
//                                       "Song",
//                                       style: TextStyle(color: Colors.white70),
//                                     ),
//                                   ),
//                                 ),
//                               );
//                             },
//                           ),
//                         ),

//                         const SizedBox(height: 30),

//                         // TRENDING
//                         const Padding(
//                           padding: EdgeInsets.symmetric(horizontal: 16),
//                           child: Text(
//                             "Trending",
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),

//                         const SizedBox(height: 10),

//                         ListView.builder(
//                           shrinkWrap: true,
//                           physics: const NeverScrollableScrollPhysics(),
//                           itemCount: 5,
//                           itemBuilder: (context, index) {
//                             return Container(
//                               margin: const EdgeInsets.symmetric(
//                                   horizontal: 16, vertical: 8),
//                               padding: const EdgeInsets.all(16),
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(20),
//                                 color: Colors.white10,
//                               ),
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   const Text(
//                                     "Blinding Lights",
//                                     style: TextStyle(color: Colors.white),
//                                   ),
//                                   IconButton(
//                                     icon: const Icon(Icons.play_arrow,
//                                         color: Colors.white),
//                                     onPressed: () {
//                                       Navigator.push(
//                                         context,
//                                         MaterialPageRoute(
//                                           builder: (_) => const MusicPlayerScreen(),
//                                         ),
//                                       );
//                                     },
//                                   )
//                                 ],
//                               ),
//                             );
//                           },
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';

import '../../widgets/neon_background.dart';
import '../player/music_player_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const NeonBackground(),

        SafeArea(
          child: Column(
            children: [
              // TOP BAR
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Aura Music",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: Colors.white.withAlpha((0.08 * 255).round()),
                      ),
                      child: IconButton(
                        icon:
                            const Icon(Icons.search, color: Colors.white),
                        onPressed: () {},
                      ),
                    )
                  ],
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Padding(
                    padding: const EdgeInsets.only(
                      bottom: 180,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),

                        // HERO CARD
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Container(
                            height: 170,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(28),
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFF6C5CE7),
                                  Color(0xFF4834D4),
                                  Color(0xFF0F0F1A),
                                ],
                              ),
                              boxShadow: [
                                  BoxShadow(
                                  color: Colors.purple.withAlpha((0.25 * 255).round()),
                                  blurRadius: 35,
                                  spreadRadius: 2,
                                )
                              ],
                            ),
                            child: Stack(
                              children: [
                                Positioned(
                                  top: -20,
                                  right: -20,
                                  child: Container(
                                    width: 120,
                                    height: 120,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.purple.withAlpha((0.2 * 255).round()),
                                    ),
                                  ),
                                ),
                                const Padding(
                                  padding: EdgeInsets.all(24),
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Feel the Sound",
                                        style: TextStyle(
                                          fontSize: 30,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        "Neon experience • Offline music • Pure vibe",
                                        style: TextStyle(
                                          color: Colors.white70,
                                          fontSize: 15,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 35),

                        // RECENTLY PLAYED
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          child: Text(
                            "Recently Played",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        const SizedBox(height: 15),

                        SizedBox(
                          height: 190,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            padding:
                                const EdgeInsets.symmetric(horizontal: 16),
                            itemCount: 6,
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          const MusicPlayerScreen(),
                                    ),
                                  );
                                },
                                child: Container(
                                  width: 140,
                                  margin:
                                      const EdgeInsets.only(right: 16),
                                  decoration: BoxDecoration(
                                    borderRadius:
                                        BorderRadius.circular(25),
                                    color: Colors.white.withAlpha((0.06 * 255).round()),
                                    border: Border.all(
                                      color: Colors.white10,
                                    ),
                                  ),
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        width: 75,
                                        height: 75,
                                        decoration: const BoxDecoration(
                                          borderRadius:
                                              BorderRadius.all(
                                            Radius.circular(20),
                                          ),
                                          gradient: LinearGradient(
                                            colors: [
                                              Colors.deepPurple,
                                              Colors.pinkAccent,
                                            ],
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 16),
                                      const Text(
                                        "Night Drive",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight:
                                              FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      const Text(
                                        "Playlist",
                                        style: TextStyle(
                                          color: Colors.white54,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),

                        const SizedBox(height: 30),

                        // TRENDING
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          child: Text(
                            "Trending",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        const SizedBox(height: 15),

                        ListView.builder(
                          shrinkWrap: true,
                          physics:
                              const NeverScrollableScrollPhysics(),
                          itemCount: 8,
                          itemBuilder: (context, index) {
                            return GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        const MusicPlayerScreen(),
                                  ),
                                );
                              },
                              child: Container(
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.circular(24),
                                  color: Colors.white.withAlpha((0.06 * 255).round()),
                                  border: Border.all(
                                    color: Colors.white10,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 55,
                                      height: 55,
                                      decoration:
                                          const BoxDecoration(
                                        shape: BoxShape.circle,
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.purple,
                                            Colors.pink,
                                          ],
                                        ),
                                      ),
                                      child: const Icon(
                                        Icons.music_note,
                                        color: Colors.white,
                                      ),
                                    ),

                                    const SizedBox(width: 15),

                                    const Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Blinding Lights",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 18,
                                              fontWeight:
                                                  FontWeight.bold,
                                            ),
                                          ),
                                          SizedBox(height: 4),
                                          Text(
                                            "The Weeknd",
                                            style: TextStyle(
                                              color:
                                                  Colors.white60,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    const Icon(
                                      Icons.play_arrow_rounded,
                                      color: Colors.white,
                                      size: 34,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}