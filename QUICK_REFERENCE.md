# 🚀 Aura Music - Quick API Reference

## Provider Access Patterns

### Songs Provider
```dart
// Get provider instance
final provider = context.read<SongsProvider>();
final provider = context.watch<SongsProvider>(); // For reactive updates

// Load data
await provider.loadAllSongs();
await provider.loadFavoriteSongs();
await provider.loadRecentlyPlayed();

// Search & Filter
provider.searchSongs("query");
provider.getSongsByArtist("Artist Name");
provider.getSongsByAlbum("Album Name");

// Get lists
provider.allSongs;        // All songs
provider.filteredSongs;   // Currently filtered songs
provider.favoriteSongs;   // Favorite songs
provider.recentlyPlayed;  // Recently played songs
provider.getArtists();    // Unique artists
provider.getAlbums();     // Unique albums

// Add/Remove
await provider.addSongs(List<Song>);
await provider.toggleFavorite(songId);
await provider.deleteSong(songId);

// Status
provider.isLoading;  // bool
provider.error;      // String error message
```

### Player Provider
```dart
// Get provider instance
final player = context.read<PlayerProvider>();
final player = context.watch<PlayerProvider>();

// Queue Management
await player.setQueue(List<Song>, startIndex: 0);
await player.playAtIndex(index);
player.addToQueue(song);
player.addAllToQueue(List<Song>);
player.removeFromQueue(index);
player.clearQueue();

// Playback Control
await player.play();
await player.pause();
await player.resume();
await player.stop();
await player.seek(Duration);
await player.playNext();
await player.playPrevious();

// Settings
player.setRepeatMode(RepeatMode.all);  // off, all, one
player.toggleRepeatMode();
player.toggleShuffle();
await player.setPlaybackSpeed(1.5);
await player.setVolume(0.8);

// Current State
player.currentSong;          // Song? - current playing song
player.currentPosition;      // Duration - current position
player.duration;             // Duration - song duration
player.currentSongIndex;     // int - index in queue
player.queue;                // List<Song> - current queue
player.isPlaying;            // bool
player.repeatMode;           // RepeatMode
player.isShuffle;            // bool
player.playerState;          // PlayerState enum

// Streams (for real-time UI updates)
player.audioService.playerStateStream
player.audioService.positionStream
player.audioService.durationStream
```

### Playlists Provider
```dart
// Get provider instance
final playlists = context.read<PlaylistsProvider>();
final playlists = context.watch<PlaylistsProvider>();

// CRUD Operations
await playlists.loadPlaylists();
await playlists.createPlaylist("Name", description: "Desc");
await playlists.updatePlaylist(playlist);
await playlists.deletePlaylist(playlistId);

// Song Management
await playlists.addSongToPlaylist(playlistId, songId);
await playlists.removeSongFromPlaylist(playlistId, songId);

// Get Data
playlists.playlists;           // List<Playlist>
playlists.getPlaylistById(id); // Playlist?

// Status
playlists.isLoading;  // bool
playlists.error;      // String error message
```

---

## Model Quick Reference

### Song Model
```dart
Song(
  id: String,              // Auto-generated UUID
  title: String,           // Song title
  artist: String,          // Artist name
  album: String?,          // Album name (optional)
  genre: String?,          // Genre (optional)
  filePath: String,        // Full file path
  duration: int,           // Duration in milliseconds
  dateAdded: DateTime,     // When added to library
  isFavorite: bool,        // Is favorite
  playCount: int,          // Times played
)

// Methods
song.copyWith(title: "New Title");
song.toJson();              // Convert to JSON
Song.fromJson(json);        // Create from JSON
```

### Playlist Model
```dart
Playlist(
  id: String,              // Auto-generated UUID
  name: String,            // Playlist name
  description: String?,    // Description (optional)
  songIds: List<String>,   // IDs of songs in playlist
  createdAt: DateTime,     // Creation date
  updatedAt: DateTime?,    // Last update date
)

// Methods
playlist.addSong(songId);      // Add song to playlist
playlist.removeSong(songId);   // Remove song from playlist
playlist.copyWith(...);        // Copy with modifications
playlist.toJson();
Playlist.fromJson(json);
```

### Artist & Album Models
```dart
Artist(
  name: String,            // Artist name
  songCount: int,          // Number of songs
  imageUrl: String?,       // Artist image
)

Album(
  name: String,            // Album name
  artist: String,          // Artist name
  songCount: int,          // Number of songs
  coverUrl: String?,       // Album cover URL
)
```

---

## Service Quick Reference

### AudioPlayerService
```dart
// Singleton instance
final audioService = AudioPlayerService();

// Queue
audioService.setQueue(List<Song>, startIndex: 0);
audioService.addToQueue(song);
audioService.playAtIndex(index);

// Playback
await audioService.play();
await audioService.pause();
await audioService.resume();
await audioService.stop();
await audioService.seek(Duration);

// Navigation
await audioService.playNext();
await audioService.playPrevious();

// Settings
audioService.setRepeatMode(mode);
audioService.toggleShuffle();
await audioService.setVolume(volume);

// Getters
audioService.queue;
audioService.currentIndex;
audioService.currentSong;
audioService.repeatMode;
audioService.isShuffle;

// Streams
audioService.playerStateStream;
audioService.positionStream;
audioService.durationStream;
```

### FileSystemService
```dart
// Singleton instance
final fileService = FileSystemService();

// Permissions
await fileService.requestStoragePermission();
await fileService.hasStoragePermission();

// Scanning
final songs = await fileService.scanForMusicFiles();

// File Operations
fileService.fileExists(filePath);
fileService.getFileSize(filePath);

// Supported Extensions
FileSystemService.audioExtensions
// ['.mp3', '.wav', '.m4a', '.flac', '.aac', '.ogg']
```

### DatabaseService
```dart
// Singleton instance
final db = DatabaseService();

// Songs
await db.addSong(song);
await db.addSongs(List<Song>);
await db.getAllSongs();
await db.getSongById(id);
await db.getSongsByArtist(artist);
await db.getSongsByAlbum(album);
await db.getFavoriteSongs();
await db.updateSong(song);
await db.toggleFavorite(songId);
await db.deleteSong(songId);
await db.deleteAllSongs();

// Playlists
await db.createPlaylist(playlist);
await db.getAllPlaylists();
await db.getPlaylistById(id);
await db.updatePlaylist(playlist);
await db.deletePlaylist(playlistId);

// Recently Played
await db.addToRecentlyPlayed(songId);
await db.getRecentlyPlayedSongs(limit: 10);
await db.clearRecentlyPlayed();

// Search & Stats
await db.searchSongs(query);
await db.getSongCount();
await db.getArtists();      // List<Map> with artist & count
await db.getAlbums();       // List<Map> with album, artist & count

// Cleanup
await db.close();
```

### AppInitializer
```dart
// One-time initialization
await AppInitializer.initialize();
// - Requests permissions
// - Scans device for songs
// - Saves to database

// Check if initialized
final isInit = await AppInitializer.isInitialized();

// Force reinitialize
await AppInitializer.reinitialize();
```

---

## Common UI Patterns

### List of Songs
```dart
Consumer<SongsProvider>(
  builder: (context, provider, _) {
    return ListView.builder(
      itemCount: provider.allSongs.length,
      itemBuilder: (context, index) {
        final song = provider.allSongs[index];
        return SongCard(song: song);
      },
    );
  },
);
```

### Now Playing with Progress
```dart
Consumer<PlayerProvider>(
  builder: (context, player, _) {
    return Column(
      children: [
        Text(player.currentSong?.title ?? 'No song playing'),
        LinearProgressIndicator(
          value: player.duration.inMilliseconds > 0
              ? player.currentPosition.inMilliseconds / player.duration.inMilliseconds
              : 0,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(DurationHelper.formatDuration(player.currentPosition)),
            Text(DurationHelper.formatDuration(player.duration)),
          ],
        ),
      ],
    );
  },
);
```

### Playback Controls
```dart
Consumer<PlayerProvider>(
  builder: (context, player, _) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          icon: const Icon(Icons.skip_previous),
          onPressed: () => player.playPrevious(),
        ),
        IconButton(
          icon: Icon(player.isPlaying ? Icons.pause : Icons.play_arrow),
          onPressed: () => player.isPlaying ? player.pause() : player.resume(),
        ),
        IconButton(
          icon: const Icon(Icons.skip_next),
          onPressed: () => player.playNext(),
        ),
      ],
    );
  },
);
```

### Search
```dart
Consumer<SongsProvider>(
  builder: (context, provider, _) {
    return Column(
      children: [
        TextField(
          onChanged: (query) => provider.searchSongs(query),
          decoration: const InputDecoration(hintText: 'Search songs...'),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: provider.filteredSongs.length,
            itemBuilder: (context, index) {
              return ListTile(title: Text(provider.filteredSongs[index].title));
            },
          ),
        ),
      ],
    );
  },
);
```

---

## Enums

```dart
// Player State
enum PlayerState { idle, loading, playing, paused, stopped }

// Repeat Mode
enum RepeatMode { off, one, all }

// Usage
player.repeatMode == RepeatMode.all
player.playerState == PlayerState.playing
```

---

## Helper Functions

```dart
// Duration formatting
DurationHelper.formatDuration(Duration(minutes: 3, seconds: 45)); // "03:45"
DurationHelper.formatDurationLong(Duration(hours: 1, minutes: 23)); // "1:23:00"

// File size
SizeHelper.formatFileSize(1024 * 1024); // "1.0 MB"

// Text
TextHelper.truncate("Long text", 5); // "Long ..."
TextHelper.capitalize("hello"); // "Hello"
```

---

## Common Workflows

### Load Library and Play
```dart
final songs = context.read<SongsProvider>();
final player = context.read<PlayerProvider>();

await songs.loadAllSongs();
await player.setQueue(songs.allSongs, startIndex: 0);
```

### Create Playlist and Add Songs
```dart
final playlists = context.read<PlaylistsProvider>();
final songs = context.read<SongsProvider>();

await playlists.createPlaylist("My Mix");
for (var song in songs.allSongs.take(10)) {
  await playlists.addSongToPlaylist(playlistId, song.id);
}
```

### Search and Play
```dart
final songs = context.read<SongsProvider>();
final player = context.read<PlayerProvider>();

songs.searchSongs("query");
if (songs.filteredSongs.isNotEmpty) {
  await player.setQueue(songs.filteredSongs, startIndex: 0);
}
```

---

## Error Handling Pattern

```dart
try {
  await someAsyncOperation();
} catch (e) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('Error: $e')),
  );
}
```

---

**Keep this reference handy while building! 🚀**
