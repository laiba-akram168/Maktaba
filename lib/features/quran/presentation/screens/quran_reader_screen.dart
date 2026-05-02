import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:quran/quran.dart' as quran;
import '../../../../core/constants/app_colors.dart';
import '../../../../shared/widgets/shared_widgets.dart';
import '../providers/quran_provider.dart';

class QuranReaderScreen extends ConsumerStatefulWidget {
  final int surahNumber;
  const QuranReaderScreen({super.key, required this.surahNumber});
  @override
  ConsumerState<QuranReaderScreen> createState() => _QuranReaderScreenState();
}

class _QuranReaderScreenState extends ConsumerState<QuranReaderScreen> {
  late int _surahNum;
  late final AudioPlayer _player;
  bool _isPlaying = false;
  bool _showTrans = true;
  double _fontSize = 24.0;
  int? _playingAyah;

  @override
  void initState() {
    super.initState();
    _surahNum = widget.surahNumber;
    _player = AudioPlayer();
    _player.playerStateStream.listen((s) {
      if (s.processingState == ProcessingState.completed) {
        setState(() {
          _isPlaying = false;
          _playingAyah = null;
        });
      }
    });
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  Future<void> _playSurah() async {
    if (_isPlaying) {
      await _player.stop();
      setState(() => _isPlaying = false);
      return;
    }

    try {
      final url = 'https://server8.mp3quran.net/afs/$_surahNum.mp3';

      debugPrint('Attempting to play Surah $_surahNum from: $url');

      await _player.setUrl(url);
      await _player.play();
      setState(() => _isPlaying = true);
    } catch (e) {
      debugPrint('Error playing Surah: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Could not play audio: $e'),
            backgroundColor: AppColors.rust,
          ),
        );
      }
    }
  }

  void _prevSurah() {
    if (_surahNum > 1)
      setState(() {
        _surahNum--;
        _player.stop();
        _isPlaying = false;
      });
  }

  void _nextSurah() {
    if (_surahNum < 114)
      setState(() {
        _surahNum++;
        _player.stop();
        _isPlaying = false;
      });
  }

  @override
  Widget build(BuildContext context) {
    final ayahs = ref.watch(surahAyahsProvider(_surahNum));
    final name = quran.getSurahNameEnglish(_surahNum);
    final nameAr = quran.getSurahName(_surahNum);
    final count = quran.getVerseCount(_surahNum);

    return Scaffold(
      backgroundColor: AppColors.inkDark,
      appBar: AppBar(
        backgroundColor: AppColors.inkDark,
        foregroundColor: AppColors.goldLight,
        title: Column(children: [
          Text(nameAr,
              style: const TextStyle(
                  fontFamily: 'Amiri',
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.goldLight)),
          Text('$name • $count verses',
              style: const TextStyle(fontSize: 12, color: AppColors.muted)),
        ]),
        actions: [
          IconButton(
            icon: Icon(
                _showTrans ? Icons.translate_rounded : Icons.translate_outlined,
                color: AppColors.gold),
            tooltip: 'Toggle translation',
            onPressed: () => setState(() => _showTrans = !_showTrans),
          ),
          PopupMenuButton<double>(
            icon: const Icon(Icons.text_fields, color: AppColors.gold),
            onSelected: (v) => setState(() => _fontSize = v),
            itemBuilder: (_) => [18.0, 22.0, 26.0, 30.0]
                .map((s) =>
                    PopupMenuItem(value: s, child: Text('${s.round()}px')))
                .toList(),
          ),
        ],
      ),
      body: Column(children: [
        // Surah navigation bar
        Container(
          color: AppColors.ink,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          child: Row(children: [
            IconButton(
              icon: const Icon(Icons.chevron_left, color: AppColors.muted),
              onPressed: _surahNum > 1 ? _prevSurah : null,
            ),
            Expanded(
                child: Center(
                    child: Text('Surah $_surahNum of 114',
                        style: const TextStyle(
                            fontSize: 13, color: AppColors.muted)))),
            IconButton(
              icon: const Icon(Icons.chevron_right, color: AppColors.muted),
              onPressed: _surahNum < 114 ? _nextSurah : null,
            ),
          ]),
        ),

        // Bismillah header (except Al-Fatiha and At-Tawbah)
        if (_surahNum != 1 && _surahNum != 9)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Text('بِسْمِ اللهِ الرَّحْمٰنِ الرَّحِيْمِ',
                style: TextStyle(
                    fontFamily: 'Amiri',
                    fontSize: 18,
                    color: AppColors.goldLight.withOpacity(0.85),
                    height: 2.0),
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.center),
          ),

        // Ayahs
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            itemCount: ayahs.length,
            separatorBuilder: (_, __) =>
                Divider(color: AppColors.gold.withOpacity(0.15), height: 24),
            itemBuilder: (ctx, i) => _AyahItem(
              ayahNum: i + 1,
              arabic: ayahs[i],
              showTrans: _showTrans,
              surahNum: _surahNum,
              fontSize: _fontSize,
              isPlaying: _playingAyah == i + 1,
            ),
          ),
        ),

        // Audio control bar
        Container(
          color: AppColors.ink,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text('Play full surah',
                style: TextStyle(fontSize: 13, color: AppColors.muted)),
            const SizedBox(width: 16),
            GestureDetector(
              onTap: _playSurah,
              child: Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(
                    color: AppColors.gold, shape: BoxShape.circle),
                child: Icon(_isPlaying ? Icons.pause : Icons.play_arrow_rounded,
                    color: Colors.white, size: 24),
              ),
            ),
          ]),
        ),
      ]),
    );
  }
}

class _AyahItem extends StatelessWidget {
  final int ayahNum, surahNum;
  final String arabic;
  final bool showTrans, isPlaying;
  final double fontSize;
  const _AyahItem(
      {required this.ayahNum,
      required this.arabic,
      required this.showTrans,
      required this.surahNum,
      required this.fontSize,
      required this.isPlaying});

  @override
  Widget build(BuildContext context) {
    final translation = quran.getVerseTranslation(surahNum, ayahNum);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      // Ayah number badge
      Row(children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
          decoration: BoxDecoration(
            color: AppColors.gold.withOpacity(0.15),
            borderRadius: BorderRadius.circular(50),
            border:
                Border.all(color: AppColors.gold.withOpacity(0.3), width: 0.5),
          ),
          child: Text('$ayahNum',
              style: const TextStyle(
                  fontFamily: 'Amiri',
                  fontSize: 13,
                  color: AppColors.goldLight)),
        ),
      ]),
      const SizedBox(height: 10),
      // Arabic text
      Text(arabic,
          style: TextStyle(
              fontFamily: 'Amiri',
              fontSize: fontSize,
              color: Colors.white,
              height: 2.0),
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.justify),
      // Translation
      if (showTrans && translation.isNotEmpty) ...[
        const SizedBox(height: 8),
        Text(translation,
            style: const TextStyle(
                fontSize: 13,
                color: AppColors.muted,
                height: 1.65,
                fontStyle: FontStyle.italic)),
      ],
    ]);
  }
}
