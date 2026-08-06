import 'package:flutter/material.dart';

import '../models/surah.dart';
import '../services/preferences_service.dart';
import '../theme/app_theme.dart';

class SurahTile extends StatefulWidget {
  final Surah surah;
  final VoidCallback onTap;

  const SurahTile({super.key, required this.surah, required this.onTap});

  @override
  State<SurahTile> createState() => _SurahTileState();
}

class _SurahTileState extends State<SurahTile> {
  late bool isFav;

  @override
  void initState() {
    super.initState();
    isFav = PreferencesService.instance.isFavorite(widget.surah.number);
  }

  void _toggleFav() async {
    await PreferencesService.instance.toggleFavorite(widget.surah.number);
    setState(() {
      isFav = !isFav;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Card(
      child: ListTile(
        onTap: widget.onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: CircleAvatar(
          backgroundColor: isDark ? AppColors.lightBlue.withOpacity(0.2) : AppColors.paleBlue,
          foregroundColor: isDark ? AppColors.lightBlue : AppColors.primaryBlue,
          child: Text(
            '${widget.surah.number}',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          ),
        ),
        title: Text(
          widget.surah.nameFrench,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
        ),
        subtitle: Text('${widget.surah.totalAyahs} versets'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.surah.nameArabic,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
            IconButton(
              icon: Icon(
                isFav ? Icons.favorite : Icons.favorite_border,
                color: isFav ? Colors.redAccent : Colors.grey,
              ),
              onPressed: _toggleFav,
            ),
            IconButton(
              icon: const Icon(Icons.play_circle_fill, color: AppColors.primaryBlue, size: 30),
              onPressed: widget.onTap,
            ),
          ],
        ),
      ),
    );
  }
}
