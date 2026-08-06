import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';

import '../app_config.dart';
import '../data/surah_data.dart';
import '../models/surah.dart';
import 'preferences_service.dart';

/// Service unique (singleton) qui gère la lecture audio de toute l'application.
/// Un seul AudioPlayer existe dans toute l'app : une seule récitation
/// peut donc être jouée à la fois, comme demandé.
class AudioPlayerService extends ChangeNotifier {
  AudioPlayerService._internal() {
    // Sauvegarde régulièrement la position de lecture.
    _player.positionStream.listen((pos) {
      if (_currentSurah != null && _player.playing) {
        PreferencesService.instance.saveLastSurah(
          _currentSurah!.number,
          positionSeconds: pos.inSeconds,
        );
      }
    });

    // Passe automatiquement à la sourate suivante à la fin de la lecture.
    _player.processingStateStream.listen((state) {
      if (state == ProcessingState.completed) {
        playNext();
      }
    });
  }

  static final AudioPlayerService instance = AudioPlayerService._internal();

  final AudioPlayer _player = AudioPlayer();

  Surah? _currentSurah;
  Surah? get currentSurah => _currentSurah;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  /// true si le fichier audio de la sourate courante n'a pas encore été ajouté.
  bool _audioMissing = false;
  bool get audioMissing => _audioMissing;

  Stream<Duration> get positionStream => _player.positionStream;
  Stream<Duration?> get durationStream => _player.durationStream;
  Stream<bool> get playingStream => _player.playingStream;

  Duration get position => _player.position;
  Duration get duration => _player.duration ?? Duration.zero;
  bool get isPlaying => _player.playing;
  double get volume => _player.volume;

  /// Vérifie si le fichier audio existe réellement dans les assets
  /// avant de tenter de le lire (évite les plantages si 002.mp3 etc.
  /// n'a pas encore été ajouté par l'utilisateur).
  Future<bool> _assetExists(String assetPath) async {
    try {
      await rootBundle.load(assetPath);
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> playSurah(Surah surah, {Duration? startAt}) async {
    _isLoading = true;
    _audioMissing = false;
    _currentSurah = surah;
    notifyListeners();

    final exists = await _assetExists(surah.assetPath);
    if (!exists) {
      _audioMissing = true;
      _isLoading = false;
      notifyListeners();
      return;
    }

    try {
      await _player.setAudioSource(
        AudioSource.asset(
          surah.assetPath,
          tag: MediaItem(
            id: surah.audioFileName,
            title: '${surah.number}. ${surah.nameFrench}',
            artist: AppConfig.reciterName,
            album: AppConfig.appName,
          ),
        ),
      );

      if (startAt != null && startAt > Duration.zero) {
        await _player.seek(startAt);
      }

      await _player.play();
      await PreferencesService.instance.saveLastSurah(surah.number);
    } catch (_) {
      _audioMissing = true;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> togglePlayPause() async {
    if (_audioMissing) return;
    if (_player.playing) {
      await _player.pause();
    } else {
      await _player.play();
    }
    notifyListeners();
  }

  Future<void> pause() async => _player.pause();

  Future<void> seekTo(Duration position) async => _player.seek(position);

  Future<void> seekForward([int seconds = 10]) async {
    final newPos = _player.position + Duration(seconds: seconds);
    final max = _player.duration ?? newPos;
    await _player.seek(newPos > max ? max : newPos);
  }

  Future<void> seekBackward([int seconds = 10]) async {
    final newPos = _player.position - Duration(seconds: seconds);
    await _player.seek(newPos < Duration.zero ? Duration.zero : newPos);
  }

  Future<void> setVolume(double volume) async {
    await _player.setVolume(volume.clamp(0.0, 1.0));
    notifyListeners();
  }

  Future<void> playNext() async {
    if (_currentSurah == null) return;
    final nextNumber = _currentSurah!.number + 1;
    if (nextNumber > 114) return;
    final next = surahList.firstWhere((s) => s.number == nextNumber);
    await playSurah(next);
  }

  Future<void> playPrevious() async {
    if (_currentSurah == null) return;
    final prevNumber = _currentSurah!.number - 1;
    if (prevNumber < 1) return;
    final prev = surahList.firstWhere((s) => s.number == prevNumber);
    await playSurah(prev);
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }
}
