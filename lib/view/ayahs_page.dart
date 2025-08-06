import 'package:flutter/material.dart';
import 'package:quran_app/models/ayah.dart';

class AyahsPage extends StatefulWidget {
  final List<Ayah> ayahs;
  final String surahName;

  const AyahsPage({super.key, required this.ayahs, required this.surahName});

  @override
  State<AyahsPage> createState() => _AyahsPageState();
}

class _AyahsPageState extends State<AyahsPage> {
  final double fontSize = 20;
  final double lineHeight = 1.8;
  static const String basmalaText = 'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ';

  /// تنظيف النص من الفراغات والتشكيل
  String _cleanText(String text) {
    return text
        .replaceAll('\n', ' ')
        .replaceAll('\r', ' ')
        .replaceAll('\t', ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }

  /// إزالة التشكيل (الحركات) للمقارنة مثل: التَّوْبَة => التوبة
  String removeDiacritics(String input) {
    return input.replaceAll(
        RegExp(r'[\u0610-\u061A\u064B-\u065F\u06D6-\u06ED]'), '');
  }

  /// تقسيم الآيات تلقائيًا على صفحات حسب طولها والمساحة المتاحة
  List<List<Ayah>> paginateAyahs(
      List<Ayah> ayahs, double pageHeight, double maxWidth) {
    List<List<Ayah>> pages = [];
    List<Ayah> currentPage = [];
    double currentHeight = 0;

    for (var ayah in ayahs) {
      String text = '${_cleanText(ayah.text)} ﴿${ayah.number}﴾';
      final textPainter = TextPainter(
        text: TextSpan(
          text: text,
          style: TextStyle(
            fontSize: fontSize,
            height: lineHeight,
            fontWeight: FontWeight.w600,
          ),
        ),
        textDirection: TextDirection.rtl,
        maxLines: null,
      );
      textPainter.layout(maxWidth: maxWidth);
      final textHeight = textPainter.size.height + 10;

      if (currentHeight + textHeight > pageHeight) {
        pages.add(List.from(currentPage));
        currentPage.clear();
        currentHeight = 0;
      }

      currentPage.add(ayah);
      currentHeight += textHeight;
    }

    if (currentPage.isNotEmpty) {
      pages.add(currentPage);
    }

    return pages;
  }

  @override
  Widget build(BuildContext context) {
    // تنظيف النصوص وترقيمها من جديد
    List<Ayah> cleanedAyahs = [];
    if (widget.ayahs.isNotEmpty) {
      final firstAyah = widget.ayahs.first;
      String newText = _cleanText(firstAyah.text);

      //ازالة البسملة اذا كانت موجودة في بداية السورة
      if (removeDiacritics(widget.surahName) != '' &&
          newText.startsWith(basmalaText)) {
        newText = newText.replaceFirst(basmalaText, '').trimLeft();
      }

      cleanedAyahs.add(firstAyah.copyWith(text: newText));
      cleanedAyahs.addAll(widget.ayahs
          .skip(1)
          .map((e) => e.copyWith(text: _cleanText(e.text))));
    }

    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final usableHeight = screenHeight - kToolbarHeight - 48;
    final usableWidth = screenWidth - 16;

    final pages = paginateAyahs(cleanedAyahs, usableHeight, usableWidth);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.surahName),
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: PageView.builder(
        itemCount: pages.length,
        itemBuilder: (context, pageIndex) {
          final ayahsOnPage = pages[pageIndex];
          final bool showBasmala =
              pageIndex == 0 && removeDiacritics(widget.surahName) != '';

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (showBasmala && widget.surahName != 'سُورَةُ التَّوۡبَةِ')
                  Container(
                    margin: const EdgeInsets.only(bottom: 24),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.teal.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Colors.teal.shade200,
                        width: 1.5,
                      ),
                    ),
                    child: Text(
                      basmalaText,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal.shade700,
                        height: 1.4,
                      ),
                    ),
                  ),
                RichText(
                  textDirection: TextDirection.rtl,
                  textAlign: TextAlign.justify,
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: fontSize,
                      height: lineHeight,
                      color: Colors.grey.shade900,
                      fontWeight: FontWeight.w600,
                    ),
                    children: ayahsOnPage.map((verse) {
                      final verseIndex = cleanedAyahs.indexOf(verse) + 1;
                      return TextSpan(
                        text: '${verse.text}\u00A0﴿$verseIndex﴾ ',
                      );
                    }).toList(),
                  ),
                ),
                // ✅ إضافة "صدق الله العظيم" في نهاية السورة (آخر صفحة فقط)
                if (pageIndex == pages.length - 1)
                  Padding(
                    padding: const EdgeInsets.only(top: 32.0),
                    child: Text(
                      'صدق الله العظيم',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        color: Colors.teal.shade800,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}











// hgkihdm


////
///
/////