import 'package:quran/constans.dart';
import 'package:quran/cubit/quran_cubit.dart';
import 'package:quran/cubit/quran_state.dart';
import 'package:quran/models/surah.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SurahsPage extends StatefulWidget {
  const SurahsPage({super.key, required this.surah});
  final Surah surah;

  @override
  State<SurahsPage> createState() => _SurahsPageState();
}

class _SurahsPageState extends State<SurahsPage> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuranCubit, QuranState>(
      builder: (context, state) {
        final isDark = state.isDark;
        final bg = isDark ? AppTheme.dark1 : AppTheme.light1;
        final surface = isDark ? AppTheme.dark2 : AppTheme.light2;
        final textColor = isDark ? AppTheme.textDark : AppTheme.kTextColor;
        final mutedColor = isDark
            ? AppTheme.textMutedDark
            : AppTheme.kMutedLight;
        final int ayahCount = state.ayahs.length < state.ayahsEn.length
            ? state.ayahs.length
            : state.ayahsEn.length;

        final int? juzNumber = state.ayahs.isNotEmpty
            ? state.ayahs.first.juz
            : null;

        if (state.loadingAyahs) {
          return Scaffold(
            appBar: AppBar(title: const Text('Al Quran'), backgroundColor: bg),
            body: const Center(child: CircularProgressIndicator()),
          );
        }

        if (state.error != null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Al Quran'), backgroundColor: bg),
            body: Center(child: Text(state.error!)),
          );
        }

        return Directionality(
          textDirection: TextDirection.rtl,
          child: SafeArea(
            child: Scaffold(
              appBar: AppBar(
                elevation: 0,
                automaticallyImplyLeading: false,
                backgroundColor: bg,
                title: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_forward_ios, size: 18),
                      color: AppTheme.kGold,
                    ),
                    Text(
                      widget.surah.name,
                      style: TextStyle(
                        fontFamily: 'Amiri',
                        fontSize: 22,
                        color: AppTheme.kGold,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.kGold.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        '${widget.surah.numberOfAyahs}',
                        style: TextStyle(fontSize: 11, color: AppTheme.kGold),
                      ),
                    ),
                    if (juzNumber != null)
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              'الجزء $juzNumber',
                              style: TextStyle(
                                fontSize: 15,
                                color: textColor.withOpacity(0.6),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              body: SingleChildScrollView(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            margin: const EdgeInsets.all(16),
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: isDark ? AppTheme.dark3 : AppTheme.light2,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: AppTheme.kGold.withOpacity(0.3),
                              ),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  'سوره رقم ${widget.surah.number}',
                                  style: TextStyle(
                                    color: AppTheme.kGold,
                                    fontSize: 12,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  widget.surah.name,
                                  style: TextStyle(
                                    fontFamily: 'Amiri',
                                    fontSize: 32,
                                    color: textColor,
                                  ),
                                ),
                                Text(
                                  widget.surah.englishNameTranslation,
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: mutedColor,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 6,
                                        vertical: 1,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppTheme.kGold.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(
                                          color: AppTheme.kGold.withOpacity(
                                            0.3,
                                          ),
                                        ),
                                      ),
                                      child: Text(
                                        '${widget.surah.numberOfAyahs} آية',
                                        style: TextStyle(color: AppTheme.kGold),
                                      ),
                                    ),
                                    const SizedBox(width: 5),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 6,
                                        vertical: 1,
                                      ),
                                      decoration: BoxDecoration(
                                        color: widget.surah.isMakki
                                            ? AppTheme.kGold.withOpacity(0.1)
                                            : kMadaniah.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(
                                          color: widget.surah.isMakki
                                              ? AppTheme.kGold.withOpacity(0.3)
                                              : kMadaniah.withOpacity(0.3),
                                        ),
                                      ),
                                      child: Text(
                                        widget.surah.isMakki ? 'مكية' : 'مدنية',
                                        style: TextStyle(
                                          color: widget.surah.isMakki
                                              ? AppTheme.kGold
                                              : kMadaniah,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 16),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: Text(
                            'بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ',
                            style: TextStyle(
                              fontFamily: 'Amiri',
                              fontSize: 26,
                              color: AppTheme.kGold,
                              height: 2,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: Divider(
                                color: AppTheme.kGold.withOpacity(0.3),
                                endIndent: 12,
                              ),
                            ),
                            Text('◆', style: TextStyle(color: AppTheme.kGold)),
                            Expanded(
                              child: Divider(
                                color: AppTheme.kGold.withOpacity(0.3),
                                endIndent: 12,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                      ],
                    ),
                    ListView.builder(
                      itemCount: ayahCount,
                      shrinkWrap: true, // مهم جدًا
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return _AyahCard(
                          ayahEn: state.ayahsEn[index],
                          ayah: state.ayahs[index],
                          fontSize: kAyahSize,
                          textColor: textColor,
                          isDark: isDark,
                          mutedColor: mutedColor,
                          surface: surface,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _AyahCard extends StatelessWidget {
  const _AyahCard({
    required this.ayah,
    required this.ayahEn,
    required this.fontSize,
    required this.textColor,
    required this.isDark,
    required this.mutedColor,
    required this.surface,
  });
  final double fontSize;
  final Color textColor;
  final dynamic ayah;
  final dynamic ayahEn;
  final bool isDark;
  final Color mutedColor;
  final Color surface;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppTheme.kGold.withOpacity(0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 34,
                  height: 34,
                  margin: const EdgeInsets.only(left: 10, top: 4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppTheme.kGold.withOpacity(0.4)),
                  ),
                  child: Center(
                    child: Text(
                      '${ayah.numberInSurah}',
                      style: TextStyle(
                        color: AppTheme.kGold,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    '${ayah.text} ﴿${ayah.numberInSurah}﴾',
                    style: TextStyle(
                      fontFamily: 'Amiri',
                      fontSize: kAyahSize,
                      height: 2.2,
                      color: textColor,
                    ),
                  ),
                ),
              ],
            ),
            Divider(color: AppTheme.kGold.withOpacity(0.3), endIndent: 12),
            Text(
              '${ayah.numberInSurah}. ${ayahEn.text}',
              textAlign: TextAlign.left,
              textDirection: TextDirection.ltr,
              style: TextStyle(
                fontFamily: 'Amiri',
                fontSize: kAyahEnSize,
                height: 2.2,
                color: textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
