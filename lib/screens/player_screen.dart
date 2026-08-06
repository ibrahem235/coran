import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../app_config.dart';
import '../models/surah.dart';
import '../services/audio_player_service.dart';
import '../services/preferences_service.dart';
import '../theme/app_theme.dart';

class PlayerScreen extends StatefulWidget {
  final Surah surah;

  const PlayerScreen({super.key, required this.surah});

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  late bool isFav;

  @override
  void initState() {
    super.initState();
    isFav = PreferencesService.instance.isFavorite(widget.surah.number);
    _loadIfNeeded();
  }

  void _loadIfNeeded() {
    final service = AudioPlayerService.instance;
    // Ne recharge que si on change de sourate.
    if (service.currentSurah?.number != widget.surah.number) {
      final lastSaved = PreferencesService.instance.getLastSurah();
      final startAt = (lastSaved == widget.surah.number)
          ? Duration(seconds: PreferencesService.instance.getLastPosition())
          : null;
      service.playSurah(widget.surah, startAt: startAt);
    }
  }

  String _formatDuration(Duration d) {
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    final hours = d.inHours;
    if (hours > 0) {
      return '$hours:$minutes:$seconds';
    }
    return '$minutes:$seconds';
  }

  void _toggleFav(Surah surah) async {
    await PreferencesService.instance.toggleFavorite(surah.number);
    setState(() => isFav = !isFav);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Consumer<AudioPlayerService>(
      builder: (context, service, _) {
        final surah = service.currentSurah ?? widget.surah;

        // Met à jour l'état favori si la sourate affichée a changé (suivant/précédent).
        if (surah.number != widget.surah.number) {
          // rien à faire ici, on garde l'écran sur la sourate courante du service
        }

        return Scaffold(
          appBar: AppBar(
            title: Text('${surah.number}. ${surah.nameFrench}'),
            actions: [
              IconButton(
                icon: Icon(isFav ? Icons.favorite : Icons.favorite_border,
                    color: isFav ? Colors.redAccent : null),
                onPressed: () => _toggleFav(surah),
              ),
            ],
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                children: [
                  const Spacer(),
                  Text(
                    surah.nameArabic,
                    style: TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : AppColors.primaryBlue,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    surah.nameFrench,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Récité par ${AppConfig.reciterName}',
                    style: TextStyle(fontSize: 14, color: isDark ? Colors.white60 : Colors.black54),
                  ),
                  const SizedBox(height: 32),

                  if (service.audioMissing) _buildMissingAudioNotice(isDark),

                  if (!service.audioMissing) ...[
                    _buildProgressBar(service),
                    const SizedBox(height: 8),
                    _buildTimeRow(service),
                    const SizedBox(height: 24),
                    _buildMainControls(service),
                    const SizedBox(height: 28),
                    _buildVolumeControl(service, isDark),
                  ],

                  const Spacer(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildMissingAudioNotice(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: isDark ? Colors.orange.withOpacity(0.1) : Colors.orange.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.orange.shade300),
      ),
      child: Column(
        children: [
          Icon(Icons.warning_amber_rounded, color: Colors.orange.shade700, size: 36),
          const SizedBox(height: 12),
          Text(
            'Cette récitation n\'est pas encore disponible.',
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.w600, color: Colors.orange.shade800),
          ),
          const SizedBox(height: 6),
          Text(
            'Ajoute le fichier "${AudioPlayerService.instance.currentSurah?.audioFileName ?? ''}" '
            'dans le dossier assets/audio/ du projet.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: isDark ? Colors.white70 : Colors.black54),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressBar(AudioPlayerService service) {
    return StreamBuilder<Duration>(
      stream: service.positionStream,
      builder: (context, snapshot) {
        final position = snapshot.data ?? Duration.zero;
        final total = service.duration;
        final maxMs = total.inMilliseconds > 0 ? total.inMilliseconds.toDouble() : 1.0;
        final value = position.inMilliseconds.clamp(0, maxMs.toInt()).toDouble();

        return SliderTheme(
          data: SliderTheme.of(context).copyWith(
            trackHeight: 4,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
          ),
          child: Slider(
            min: 0,
            max: maxMs,
            value: value,
            activeColor: AppColors.primaryBlue,
            onChanged: (v) {
              service.seekTo(Duration(milliseconds: v.toInt()));
            },
          ),
        );
      },
    );
  }

  Widget _buildTimeRow(AudioPlayerService service) {
    return StreamBuilder<Duration>(
      stream: service.positionStream,
      builder: (context, snapshot) {
        final position = snapshot.data ?? Duration.zero;
        final total = service.duration;
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(_formatDuration(position), style: const TextStyle(fontSize: 13)),
            Text(_formatDuration(total), style: const TextStyle(fontSize: 13)),
          ],
        );
      },
    );
  }

  Widget _buildMainControls(AudioPlayerService service) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          iconSize: 32,
          icon: const Icon(Icons.skip_previous_rounded),
          onPressed: service.playPrevious,
        ),
        IconButton(
          iconSize: 32,
          icon: const Icon(Icons.replay_10_rounded),
          onPressed: () => service.seekBackward(10),
        ),
        const SizedBox(width: 8),
        StreamBuilder<bool>(
          stream: service.playingStream,
          builder: (context, snapshot) {
            final playing = snapshot.data ?? false;
            return GestureDetector(
              onTap: service.togglePlayPause,
              child: Container(
                width: 76,
                height: 76,
                decoration: const BoxDecoration(
                  color: AppColors.primaryBlue,
                  shape: BoxShape.circle,
                ),
                child: service.isLoading
                    ? const Padding(
                        padding: EdgeInsets.all(20),
                        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 3),
                      )
                    : Icon(
                        playing ? Icons.pause_rounded : Icons.play_arrow_rounded,
                        color: Colors.white,
                        size: 42,
                      ),
              ),
            );
          },
        ),
        const SizedBox(width: 8),
        IconButton(
          iconSize: 32,
          icon: const Icon(Icons.forward_10_rounded),
          onPressed: () => service.seekForward(10),
        ),
        IconButton(
          iconSize: 32,
          icon: const Icon(Icons.skip_next_rounded),
          onPressed: service.playNext,
        ),
      ],
    );
  }

  Widget _buildVolumeControl(AudioPlayerService service, bool isDark) {
    return Row(
      children: [
        Icon(Icons.volume_down_rounded, color: isDark ? Colors.white70 : Colors.black54),
        Expanded(
          child: Slider(
            min: 0,
            max: 1,
            value: service.volume,
            activeColor: AppColors.lightBlue,
            onChanged: (v) => service.setVolume(v),
          ),
        ),
        Icon(Icons.volume_up_rounded, color: isDark ? Colors.white70 : Colors.black54),
      ],
    );
  }
}
