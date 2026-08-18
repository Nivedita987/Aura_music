# 🎵 Aura Music - Offline Flutter Music Player

A beautiful offline music player built with Flutter featuring a sleek neon UI, full playback control, playlists, favorites, and more.

## ✨ Features (Implemented)

### Core Features ✅
- 🎵 **Audio Playback** - Play MP3, WAV, M4A, FLAC, AAC, OGG files
- 📱 **Offline First** - Works without internet connection
- 🔍 **Local Scanning** - Automatically scans device for music files
- 💾 **SQLite Database** - Persists songs, playlists, favorites
- 🎨 **Beautiful UI** - Neon gradient backgrounds, glass effects
- 🔊 **Full Playback Control** - Play, pause, skip, seek, volume control
- ⏹️ **Queue Management** - Shuffle, repeat (all/one), custom queues
- ⭐ **Favorites** - Mark songs as favorites for quick access
- 📋 **Playlists** - Create and manage custom playlists
- 🔎 **Search** - Fast search by title, artist, album
- 📊 **Recently Played** - Track played songs
- 🎚️ **Playback Speed** - Adjust playback speed (0.5x - 2x)

### UI Components ✅
- **NeonBackground** - Animated neon gradient backgrounds
- **GlassCard** - Modern glassmorphism effects
- **MiniPlayer** - Floating player during browsing
- **FloatingNavbar** - Elegant bottom navigation
- **SongCard** - Beautiful song item display

---

## 🏗️ Project Structure

```
lib/
├── main.dart                      # App entry point
├── models/                        # Data models
│   ├── song.dart                 # Song model
│   ├── playlist.dart             # Playlist model
│   ├── artist.dart               # Artist model
│   ├── album.dart                # Album model
│   └── index.dart                # Exports
├── services/                      # Business logic
│   ├── audio_player_service.dart # Playback control
│   ├── file_system_service.dart  # File scanning
│   ├── app_initializer.dart      # App setup
│   └── index.dart                # Exports
├── database/                      # Data persistence
│   ├── database_service.dart     # SQLite operations
│   └── index.dart                # Exports
├── providers/                     # State management (Provider)
│   ├── songs_provider.dart       # Songs state
│   ├── player_provider.dart      # Player state
│   ├── playlists_provider.dart   # Playlists state
│   └── index.dart                # Exports
├── utils/                         # Helper functions
│   ├── helpers.dart              # Duration, size, text helpers
│   └── index.dart                # Exports
├── screens/                       # UI screens
│   ├── home/
│   ├── library/
│   ├── player/
│   ├── playlist/
│   ├── settings/
│   ├── splash/
│   └── main_navigation.dart      # Navigation container
├── widgets/                       # Reusable components
│   ├── neon_background.dart
│   ├── glass_card.dart
│   ├── mini_player.dart
│   ├── floating_navbar.dart
│   └── song_card.dart
└── core/
    └── theme/
        └── app_theme.dart        # App theming
```

---

## 🚀 Getting Started

### Prerequisites
- Flutter 3.0+
- Dart 3.0+
- Android SDK 24+ or iOS 11.0+

### Installation

1. **Clone/Setup Project**
```bash
cd f:\Flutter Projects\aura_music
```

2. **Install Dependencies**
```bash
flutter pub get
```

3. **Run App**
```bash
flutter run
```

4. **On First Launch**
   - Grant storage permissions
   - App automatically scans device for music files
   - Songs appear in library

---

## 📦 Dependencies

```yaml
# Audio
just_audio: ^0.9.0          # Audio playback
audio_session: ^0.1.0       # Audio session management

# File System
file_picker: ^6.0.0         # File selection
path_provider: ^2.1.0       # App paths

# Database
sqflite: ^2.3.0             # SQLite
hive: ^2.2.0                # Local storage (optional)
hive_flutter: ^1.1.0        # Flutter Hive

# State Management
provider: ^6.0.0            # State management

# Permissions
permission_handler: ^11.4.0 # Request permissions

# Metadata
metadata_god: ^0.4.0        # Extract audio metadata

# Utilities
intl: ^0.19.0               # Internationalization
uuid: ^4.0.0                # Generate UUIDs
```

---

## 🎮 Usage Examples

### Load Songs
```dart
// In any screen with Provider
final songs = context.read<SongsProvider>();
await songs.loadAllSongs();

// Watch for changes
Consumer<SongsProvider>(
  builder: (context, provider, _) {
    return ListView(
      children: provider.allSongs.map((song) => ListTile(
        title: Text(song.title),
        subtitle: Text(song.artist),
      )).toList(),
    );
  },
);
```

### Play Music
```dart
final player = context.read<PlayerProvider>();

// Set queue and play
await player.setQueue(songs, startIndex: 0);

// Playback control
await player.play();
await player.pause();
await player.playNext();
```

### Create Playlist
```dart
final playlists = context.read<PlaylistsProvider>();

// Create
await playlists.createPlaylist("My Playlist", description: "My favorite songs");

// Add song
await playlists.addSongToPlaylist(playlistId, songId);
```

### Search Songs
```dart
final songs = context.read<SongsProvider>();
songs.searchSongs("query");
```

---

## 🎨 Theming

Dark theme with purple and blue accents. Customize in `lib/core/theme/app_theme.dart`:

```dart
class AppTheme {
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF0B0B12),
    colorScheme: const ColorScheme.dark(
      primary: Colors.purpleAccent,
      secondary: Colors.blueAccent,
    ),
    useMaterial3: true,
  );
}
```

---

## 📱 Platform Configuration

### Android
**android/app/src/main/AndroidManifest.xml**
```xml
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />
<uses-permission android:name="android.permission.READ_MEDIA_AUDIO" />
```

### iOS
**ios/Runner/Info.plist**
```xml
<key>NSAppleMusicUsageDescription</key>
<string>This app needs access to your music library</string>
```

---

## 🔧 Database Schema

### Songs Table
```sql
CREATE TABLE songs (
  id TEXT PRIMARY KEY,
  title TEXT NOT NULL,
  artist TEXT NOT NULL,
  album TEXT,
  genre TEXT,
  filePath TEXT NOT NULL UNIQUE,
  duration INTEGER NOT NULL,
  dateAdded TEXT NOT NULL,
  isFavorite INTEGER DEFAULT 0,
  playCount INTEGER DEFAULT 0
)
```

### Playlists Table
```sql
CREATE TABLE playlists (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  description TEXT,
  songIds TEXT,
  createdAt TEXT NOT NULL,
  updatedAt TEXT
)
```

### Recently Played Table
```sql
CREATE TABLE recently_played (
  id TEXT PRIMARY KEY,
  songId TEXT NOT NULL,
  playedAt TEXT NOT NULL,
  FOREIGN KEY (songId) REFERENCES songs(id) ON DELETE CASCADE
)
```

---

## 🔄 State Management Flow

```
UI (Widgets)
    ↓
Providers (Provider, PlayerProvider, PlaylistsProvider)
    ↓
Services (AudioPlayerService, FileSystemService, AppInitializer)
    ↓
Database (DatabaseService) ↔ Models (Song, Playlist, etc.)
    ↓
Local Storage (SQLite) + File System
```

---

## ⚙️ Configuration

### Audio Formats Supported
- MP3
- WAV
- M4A (AAC)
- FLAC
- OGG

### Audio Scanning Directories (Android)
- `/storage/emulated/0/Music`
- `/storage/emulated/0/Download`
- `/storage/emulated/0/DCIM`

### Customization

**Change theme colors:**
Edit `lib/core/theme/app_theme.dart`

**Change scan directories:**
Edit `FileSystemService._getSearchDirectories()`

**Adjust repeat modes:**
See `RepeatMode` enum in `AudioPlayerService`

---

## 🐛 Troubleshooting

### No songs found?
- Ensure storage permission is granted
- Check file paths contain audio files
- Verify `metadata_god` can extract metadata

### Playback not working?
- Verify audio file format is supported
- Check file permissions
- Ensure audio session is properly configured

### Database errors?
- Clear app data: Settings → Apps → Clear Data
- Reinstall app
- Check `DatabaseService` logs

### Permission issues?
- Grant storage permission manually in app settings
- For Android 13+, request `READ_MEDIA_AUDIO` permission
- Verify `permission_handler` is properly configured

---

## 🎯 Upcoming Features

- [ ] Lyrics display
- [ ] Equalizer control
- [ ] Sleep timer
- [ ] Alarm with music
- [ ] Widget support
- [ ] Cloud sync
- [ ] Podcast support
- [ ] Smart playlists

---

## 📄 License

This project is open source and available under the MIT License.

---

## 👨‍💻 Contributing

Contributions are welcome! Feel free to submit issues and pull requests.

---

## 📞 Support

For issues or questions, please create an issue on the project repository.

---

**Enjoy your music! 🎵**
