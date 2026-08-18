import 'package:flutter/material.dart';

class FullPlayerScreen extends StatefulWidget {
  const FullPlayerScreen({super.key});

  @override
  State<FullPlayerScreen> createState() => _FullPlayerScreenState();
}

class _FullPlayerScreenState extends State<FullPlayerScreen> {
  double progress = 0.3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // 🌫 BLUR BACKGROUND (Album style)
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/album.jpg"), // change later
                fit: BoxFit.cover,
                opacity: 0.25,
              ),
            ),
          ),

          Container(
            color: Colors.black.withValues(alpha: 0.6),
          ),

          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 10),

                // TOP BAR
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.keyboard_arrow_down,
                            color: Colors.white, size: 30),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const Text(
                        "Playing",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                      const Icon(Icons.more_vert, color: Colors.white),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // 🎵 ALBUM ART (Glass Circle)
                Center(
                  child: Container(
                    height: 260,
                    width: 260,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [
                          Colors.purple.withValues(alpha: 0.7),
                          Colors.blue.withValues(alpha: 0.7),
                          Colors.pink.withValues(alpha: 0.7),
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.purple.withValues(alpha: 0.4),
                          blurRadius: 40,
                        )
                      ],
                    ),
                    child: const Icon(
                      Icons.graphic_eq,
                      color: Colors.white,
                      size: 60,
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                // SONG INFO
                const Text(
                  "Blinding Lights",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  "The Weeknd",
                  style: TextStyle(color: Colors.white70),
                ),

                const SizedBox(height: 30),

                // 🌊 PROGRESS SLIDER
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Slider(
                    value: progress,
                    onChanged: (value) {
                      setState(() => progress = value);
                    },
                    activeColor: Colors.purpleAccent,
                    inactiveColor: Colors.white24,
                  ),
                ),

                const SizedBox(height: 10),

                // ⏯ CONTROLS
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.skip_previous,
                          color: Colors.white, size: 35),
                      onPressed: () {},
                    ),
                    const SizedBox(width: 20),

                    // BIG PLAY BUTTON
                    Container(
                      height: 70,
                      width: 70,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [Colors.purple, Colors.blue],
                        ),
                      ),
                      child: const Icon(
                        Icons.play_arrow,
                        color: Colors.white,
                        size: 40,
                      ),
                    ),

                    const SizedBox(width: 20),
                    IconButton(
                      icon: const Icon(Icons.skip_next,
                          color: Colors.white, size: 35),
                      onPressed: () {},
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}