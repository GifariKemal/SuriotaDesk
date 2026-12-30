import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uji_tampilan/suriota.dart';

const _perangkat = [
  ('ROG', 'kantor@ROG', '235 804 119', 'Windows', true),
  ('Xiaomi 15', '', '771 320 648', 'Android', true),
  ('PC kantor lantai dua dekat ruang rapat besar', 'admin@PC-KANTOR', '406 918 253', 'Windows', true),
  ('Laptop workshop', 'teknisi@workshop', '598 137 402', 'Linux', false),
  ('Server gudang', '', '318 552 907', 'Linux', true),
];

Widget _aplikasi(Brightness mode, double lebar, {bool kosong = false, bool kartu = false}) {
  final w = mode == Brightness.dark ? SdWarna.gelap : SdWarna.terang;
  final sempit = lebar < 820;
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(useMaterial3: false, brightness: mode, fontFamily: sdHuruf, scaffoldBackgroundColor: w.latar),
    home: Scaffold(
      body: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          width: sempit ? 236 : 288,
          color: w.latar2,
          padding: const EdgeInsets.fromLTRB(24, 24, 12, 16),
          child: Column(children: [
            Expanded(child: SingleChildScrollView(child: SdPerangkatIni(
            judul: 'Perangkat ini',
            penjelasan: 'Bagikan ID dan password ini kalau kamu butuh bantuan.',
            id: '482 160 735',
            labelPassword: 'Password sementara',
            password: 'p4x9tw',
            labelSalin: 'Salin',
            labelSegar: 'Ganti password',
            labelUbah: 'Atur password tetap',
            onSalinId: () {},
            onSalinPassword: () {},
            labelSalinSemua: 'Salin ID dan password',
            onSalinSemua: () {},
            onSegar: () {},
            onUbah: () {},
          ))),
          if (kartu) SdKartu(isi: 'Pasang SuriotaDesk supaya komputer ini bisa dikendalikan penuh, termasuk saat Windows meminta izin admin.', tombol: 'Pasang', onTombol: () {}, onTutup: () {}, judul: 'Belum terpasang', labelTutup: 'Tutup'),
          if (kartu) const SizedBox(height: 14),
          const Align(alignment: Alignment.centerLeft, child: SdStatus(online: true, label: 'Siap dihubungi')),
          const SizedBox(height: 6),
          Transform.translate(offset: const Offset(-9, 0), child: Align(alignment: Alignment.centerLeft, child: SdTombolIkon('atur', tooltip: 'Pengaturan', label: 'Pengaturan', onPressed: () {}))),
          ]),
        ),
        Container(width: 1, color: w.garis),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(28, 24, 28, 0),
            child: Column(children: [
              Row(children: [
                Expanded(
                  child: Container(
                    height: 44,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(border: Border.all(color: w.tepi, width: 1.5), borderRadius: BorderRadius.circular(8)),
                    child: Row(children: [SdIkon('cari', color: w.redup), const SizedBox(width: 12), Expanded(child: Text('Ketik ID perangkat tujuan', overflow: TextOverflow.ellipsis, style: TextStyle(color: w.redup, fontSize: 15)))]),
                  ),
                ),
                const SizedBox(width: 10),
                SdTombol('Sambungkan', tinggi: 44, onPressed: () {}),
              ]),
              const SizedBox(height: 14),
              Container(
                height: 46,
                decoration: BoxDecoration(border: Border(bottom: BorderSide(color: w.garis))),
                child: ListView(scrollDirection: Axis.horizontal, children: [
                  SdTab(label: 'Terakhir dipakai', dipilih: true, onTap: () {}),
                  SdTab(label: 'Favorit', dipilih: false, onTap: () {}),
                  SdTab(label: 'Di jaringan ini', dipilih: false, ikon: kartu ? Icons.explore : null, onTap: () {}),
                  if (kartu) SdTab(label: 'Buku alamat', dipilih: false, ikon: Icons.book, onTap: () {}),
                ]),
              ),
              Expanded(
                child: kosong
                    ? const SdKosong(pesan: 'Belum ada perangkat. Ketik ID tujuan di atas untuk mulai mengendalikan.')
                    : ListView(children: [
                        for (final (i, p) in _perangkat.indexed)
                          SdBarisPerangkat(
                            nama: p.$1, keterangan: p.$4, rincian: p.$2, id: p.$3, platform: p.$4, online: p.$5,
                            labelStatus: p.$5 ? 'Online' : 'Offline',
                            labelSambung: 'Sambungkan', labelBerkas: 'File', labelTerminal: 'Terminal',
                            onSambung: () {},
                            onBerkas: p.$5 ? () {} : null,
                            onTerminal: p.$5 ? () {} : null,
                            disorot: i == 1,
                            tag: i == 0 ? const [('kantor', Color(0xFF1B7F45)), ('uji', Color(0xFFF2B857))] : const [],
                            lain: SdTombolIkon('lain', tooltip: 'Lainnya', onPressed: () {}),
                          ),
                      ]),
              ),
            ]),
          ),
        ),
      ]),
    ),
  );
}

void main() {
  setUpAll(() async {
    Future<void> muat(String keluarga, List<String> file) async {
      final l = FontLoader(keluarga);
      for (final f in file) {
        l.addFont(Future.value(ByteData.sublistView(File('../flutter/assets/fonts/$f').readAsBytesSync())));
      }
      await l.load();
    }

    await muat(sdHuruf, [for (final b in [400, 500, 600, 700, 800]) 'PlusJakartaSans-$b.ttf']);
    await muat(sdMono, ['JetBrainsMono-600.ttf']);
  });

  for (final mode in Brightness.values) {
    for (final (l, t) in [(1180.0, 640.0), (900.0, 560.0), (700.0, 520.0)]) {
      testWidgets('potret ${mode.name} ${l.toInt()}', (tester) async {
        tester.view.physicalSize = Size(l, t);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(_aplikasi(mode, l));
        await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 200)));
        await tester.pumpAndSettle();
        await expectLater(find.byType(MaterialApp), matchesGoldenFile('potret/${mode.name}-${l.toInt()}.png'));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      });
    }
    testWidgets('jendela bawaan ${mode.name}', (tester) async {
      tester.view.physicalSize = const Size(1000, 750);
      tester.view.devicePixelRatio = 1.25;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(_aplikasi(mode, 800, kosong: true, kartu: true));
      await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 200)));
      await tester.pumpAndSettle();
      await expectLater(find.byType(MaterialApp), matchesGoldenFile('potret/${mode.name}-bawaan.png'));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    });
    testWidgets('kosong ${mode.name}', (tester) async {
      tester.view.physicalSize = const Size(900, 560);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(_aplikasi(mode, 900, kosong: true));
      await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 200)));
      await tester.pumpAndSettle();
      await expectLater(find.byType(MaterialApp), matchesGoldenFile('potret/${mode.name}-kosong.png'));
    });
  }

  // Dihitung dari token, bukan dari piksel: textContrastGuideline salah baca pada huruf tipis di samping ikon garis.
  test('kontras warna memenuhi WCAG AA', () {
    double k(Color a, Color b) {
      final x = a.computeLuminance() + 0.05, y = b.computeLuminance() + 0.05;
      return x > y ? x / y : y / x;
    }

    for (final w in [SdWarna.terang, SdWarna.gelap]) {
      for (final latar in [w.latar, w.latar2]) {
        for (final teks in [w.teks, w.redup, w.ok, w.gagal, w.awas]) {
          expect(k(teks, latar), greaterThanOrEqualTo(4.5), reason: '$teks di $latar');
        }
        expect(k(w.tepi, latar), greaterThanOrEqualTo(3), reason: 'garis tepi di $latar');
      }
      expect(k(w.sambung, w.latar), greaterThanOrEqualTo(3), reason: 'jembatan hanya digambar di latar utama');
      expect(k(w.utamaTeks, w.utama), greaterThanOrEqualTo(4.5));
      expect(k(w.tintTeks, w.tint), greaterThanOrEqualTo(4.5));
    }
  });

  testWidgets('teks diperbesar 1,5 kali tidak meluber', (tester) async {
    tester.view.physicalSize = const Size(900, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MediaQuery(
        data: const MediaQueryData(size: Size(900, 640), textScaler: TextScaler.linear(1.5)),
        child: _aplikasi(Brightness.light, 900)));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('tombol bisa dicapai dan ditekan dengan keyboard', (tester) async {
    var ditekan = 0;
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: SdTombol('Sambungkan', onPressed: () => ditekan++))));
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    expect(ditekan, 1);
  });
}
