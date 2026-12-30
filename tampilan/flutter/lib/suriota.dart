// Tampilan SuriotaDesk. Hanya Flutter dan flutter_svg, tanpa FFI, supaya bisa dipotret di `flutter test`.
// Aturan warna, ukuran, dan status: STYLING.md di repo SuriotaDesk.
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

const sdHuruf = 'PlusJakartaSans';
const sdMono = 'JetBrainsMono'; // password: x di sebelah angka tidak berubah jadi tanda kali

class SdWarna {
  const SdWarna._({
    required this.latar,
    required this.latar2,
    required this.teks,
    required this.redup,
    required this.garis,
    required this.tepi,
    required this.utama,
    required this.utamaTeks,
    required this.tint,
    required this.tintTeks,
    required this.sambung,
    required this.ok,
    required this.gagal,
    required this.awas,
  });

  final Color latar, latar2, teks, redup, garis, tepi;
  final Color utama, utamaTeks, tint, tintTeks, sambung, ok, gagal, awas;

  static const terang = SdWarna._(
    latar: Color(0xFFFFFFFF),
    latar2: Color(0xFFF5F8FC),
    teks: Color(0xFF0F2A47),
    redup: Color(0xFF40566D),
    garis: Color(0xFFE0E7EF),
    tepi: Color(0xFF7A8DA1),
    utama: Color(0xFF1C5FA8),
    utamaTeks: Color(0xFFFFFFFF),
    tint: Color(0xFFE8F0F9),
    tintTeks: Color(0xFF174F8D),
    sambung: Color(0xFFF2643D),
    ok: Color(0xFF1B7F45),
    gagal: Color(0xFFB3261E),
    awas: Color(0xFF9A5B00),
  );

  static const gelap = SdWarna._(
    latar: Color(0xFF0C1826),
    latar2: Color(0xFF122133),
    teks: Color(0xFFEDF3F9),
    redup: Color(0xFFB1C2D3),
    garis: Color(0xFF24374B),
    tepi: Color(0xFF7C94AC),
    utama: Color(0xFF8FC1F5),
    utamaTeks: Color(0xFF0C1826),
    tint: Color(0xFF1B344F),
    tintTeks: Color(0xFFB5D7FA),
    sambung: Color(0xFFFF8A5C),
    ok: Color(0xFF62D394),
    gagal: Color(0xFFFF9A92),
    awas: Color(0xFFF2B857),
  );

  static SdWarna of(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? gelap : terang;
}

const _ikon = {
  'salin': 'M9 9h11v11H9zM5 15H4V4h11v1',
  'segar': 'M20 11a8 8 0 1 0-2 6M20 5v6h-6',
  'komputer': 'M3 4h18v12H3zM8 20h8M12 16v4',
  'laptop': 'M5 5h14v10H5zM2 19h20',
  'hp': 'M7 2h10v20H7zM11 18h2',
  'server': 'M4 4h16v6H4zM4 14h16v6H4zM8 7h.01M8 17h.01',
  'berkas': 'M3 6h6l2 2h10v11H3z',
  'cari': 'M11 11m-7 0a7 7 0 1 0 14 0a7 7 0 1 0-14 0M16 16l5 5',
  'terminal': 'M3 5h18v14H3zM7 10l3 2-3 2M13 15h4',
  'atur': 'M4 7h10M18 7h2M4 17h2M10 17h10M16 7m-2 0a2 2 0 1 0 4 0a2 2 0 1 0-4 0M8 17m-2 0a2 2 0 1 0 4 0a2 2 0 1 0-4 0',
  'awas': 'M12 4l9.500 16.500h-19zM12 10v4.500M12 17.500h.01',
  'lanjut': 'M9 6l6 6-6 6',
  'kunci': 'M6 11h12v9H6zM8 11V8a4 4 0 0 1 8 0v3',
  'ubah': 'M4 20h4L19 9l-4-4L4 16zM13 7l4 4',
  'lain': 'M12 5h.01M12 12h.01M12 19h.01',
};

/// Ikon garis 24 x 24 dengan satu ketebalan untuk seluruh aplikasi.
class SdIkon extends StatelessWidget {
  const SdIkon(this.nama, {Key? key, this.size = 20, this.color})
      : super(key: key);

  final String nama;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
        child: SvgPicture.string(
          '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="#000" '
          'stroke-width="${nama == 'lain' ? 3 : 1.7}" stroke-linecap="round" stroke-linejoin="round">'
          '<path d="${_ikon[nama]}"/></svg>',
          width: size,
          height: size,
          colorFilter: ColorFilter.mode(
              color ?? SdWarna.of(context).teks, BlendMode.srcIn),
        ),
      );
}

String sdIkonPlatform(String platform) {
  final p = platform.toLowerCase();
  if (p.contains('android') || p.contains('ios')) return 'hp';
  return 'komputer';
}

enum SdGaya { utama, tint, garis }

class SdTombol extends StatelessWidget {
  const SdTombol(this.label,
      {Key? key,
      required this.onPressed,
      this.gaya = SdGaya.utama,
      this.tinggi = 40})
      : super(key: key);

  final String label;
  final VoidCallback? onPressed;
  final SdGaya gaya;
  final double tinggi;

  @override
  Widget build(BuildContext context) {
    final w = SdWarna.of(context);
    final latar = {
      SdGaya.utama: w.utama,
      SdGaya.tint: w.tint,
      SdGaya.garis: Colors.transparent
    }[gaya]!;
    final teks = {
      SdGaya.utama: w.utamaTeks,
      SdGaya.tint: w.tintTeks,
      SdGaya.garis: w.teks
    }[gaya]!;
    return TextButton(
      onPressed: onPressed,
      style: ButtonStyle(
        minimumSize: MaterialStatePropertyAll(Size(0, tinggi)),
        maximumSize: MaterialStatePropertyAll(Size(double.infinity, tinggi)),
        padding: MaterialStatePropertyAll(
            EdgeInsets.symmetric(horizontal: tinggi >= 44 ? 20 : 14)),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        visualDensity: VisualDensity.standard,
        backgroundColor: MaterialStatePropertyAll(latar),
        foregroundColor: MaterialStatePropertyAll(teks),
        overlayColor: MaterialStatePropertyAll(teks.withOpacity(0.10)),
        shape: MaterialStateProperty.resolveWith((s) => RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
              side: s.contains(MaterialState.focused)
                  ? BorderSide(color: w.teks, width: 2)
                  : gaya == SdGaya.garis
                      ? BorderSide(color: w.tepi, width: 1.5)
                      : BorderSide.none,
            )),
        textStyle: const MaterialStatePropertyAll(TextStyle(
            fontFamily: sdHuruf, fontSize: 14, fontWeight: FontWeight.w600)),
      ),
      child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
    );
  }
}

/// Tombol ikon 40 x 40; dengan [label] menjadi ikon dan teks.
class SdTombolIkon extends StatelessWidget {
  const SdTombolIkon(this.ikon,
      {Key? key,
      required this.tooltip,
      required this.onPressed,
      this.label,
      this.color})
      : super(key: key);

  final String ikon;
  final String tooltip;
  final String? label;
  final VoidCallback? onPressed;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final w = SdWarna.of(context);
    final warna = color ?? w.teks;
    return Tooltip(
      message: label == null ? tooltip : '',
      child: Semantics(
        button: true,
        label: tooltip,
        excludeSemantics: true,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(9),
          hoverColor: w.tint,
          focusColor: w.tint,
          child: Container(
            constraints: const BoxConstraints(minWidth: 40),
            height: 40,
            padding: EdgeInsets.symmetric(horizontal: label == null ? 0 : 9),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SdIkon(ikon, size: 20, color: warna),
                if (label != null) ...[
                  const SizedBox(width: 6),
                  Text(label!,
                      style: TextStyle(
                          fontFamily: sdHuruf, fontSize: 14, color: warna)),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Titik status: penuh saat online, lingkaran kosong saat offline, supaya tidak bergantung pada warna.
class SdStatus extends StatelessWidget {
  const SdStatus({Key? key, required this.online, required this.label})
      : super(key: key);

  final bool online;
  final String label;

  @override
  Widget build(BuildContext context) {
    final w = SdWarna.of(context);
    final warna = online ? w.ok : w.redup;
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Container(
        width: 10,
        height: 10,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: online ? warna : null,
          border: online ? null : Border.all(color: warna, width: 2),
        ),
      ),
      const SizedBox(width: 7),
      Flexible(
        child: Text(label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
                fontFamily: sdHuruf,
                fontSize: 14,
                fontWeight: online ? FontWeight.w600 : FontWeight.w400,
                color: warna)),
      ),
    ]);
  }
}

/// Satu perangkat dalam daftar. Kolom berkurang satu per satu saat jendela menyempit, tinggi baris tetap 64.
class SdBarisPerangkat extends StatelessWidget {
  const SdBarisPerangkat({
    Key? key,
    required this.nama,
    required this.keterangan,
    required this.id,
    required this.platform,
    required this.online,
    required this.labelStatus,
    required this.labelSambung,
    required this.labelBerkas,
    required this.labelTerminal,
    required this.onSambung,
    required this.onBerkas,
    required this.onTerminal,
    required this.lain,
    this.pilihan,
    this.disorot = false,
    this.tag = const [],
    this.berkunci = false,
  }) : super(key: key);

  final String nama, keterangan, id, platform;
  final bool online, disorot, berkunci;
  final String labelStatus, labelSambung, labelBerkas, labelTerminal;
  final VoidCallback onSambung;
  final VoidCallback? onBerkas, onTerminal;
  final Widget lain;
  final Widget? pilihan;
  final List<Color> tag;

  @override
  Widget build(BuildContext context) {
    final w = SdWarna.of(context);
    return LayoutBuilder(builder: (context, batas) {
      final l = batas.maxWidth;
      final denganId = l >= 560, denganLabel = l >= 800, denganStatus = l >= 440;
      final aksi = pilihan == null && l >= 640;
      return Container(
        height: 64,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: disorot ? w.latar2 : null,
          border: Border(bottom: BorderSide(color: w.garis)),
        ),
        child: Row(children: [
          Stack(clipBehavior: Clip.none, children: [
            Container(
              width: 42,
              height: 42,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  color: w.tint, borderRadius: BorderRadius.circular(10)),
              child: SdIkon(sdIkonPlatform(platform),
                  size: 22, color: w.tintTeks),
            ),
            if (berkunci)
              Positioned(
                right: -4,
                bottom: -4,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration:
                      BoxDecoration(color: w.latar, shape: BoxShape.circle),
                  child: SdIkon('kunci', size: 13, color: w.redup),
                ),
              ),
          ]),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Flexible(
                    child: Text(nama,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            fontFamily: sdHuruf,
                            fontSize: 15,
                            height: 1.35,
                            fontWeight: FontWeight.w600,
                            color: w.teks)),
                  ),
                  for (final c in tag.take(5))
                    Container(
                        width: 8,
                        height: 8,
                        margin: const EdgeInsets.only(left: 5),
                        decoration:
                            BoxDecoration(color: c, shape: BoxShape.circle)),
                ]),
                Text(
                    denganId || keterangan.isEmpty
                        ? (keterangan.isEmpty && !denganId ? id : keterangan)
                        : '$id, $keterangan',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        fontFamily: sdHuruf,
                        fontSize: 13,
                        height: 1.4,
                        color: w.redup)),
              ],
            ),
          ),
          const SizedBox(width: 12),
          if (denganId)
            SizedBox(
              width: 112,
              child: Text(id,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      fontFamily: sdHuruf,
                      fontSize: 14,
                      wordSpacing: 1.5,
                      fontFeatures: const [FontFeature.tabularFigures()],
                      color: w.teks)),
            ),
          if (denganStatus)
            SizedBox(
                width: 92, child: SdStatus(online: online, label: labelStatus)),
          if (aksi) ...[
            if (onBerkas != null)
              SdTombolIkon('berkas',
                  tooltip: labelBerkas,
                  label: denganLabel ? labelBerkas : null,
                  onPressed: onBerkas),
            if (onTerminal != null)
              SdTombolIkon('terminal',
                  tooltip: labelTerminal,
                  label: denganLabel ? labelTerminal : null,
                  onPressed: onTerminal),
            const SizedBox(width: 6),
          ],
          if (pilihan == null)
            SdTombol(labelSambung, onPressed: onSambung, gaya: SdGaya.tint),
          pilihan ?? lain,
        ]),
      );
    });
  }
}

/// Panel kiri: perangkat ini, dengan ID dan password untuk dibagikan.
class SdPerangkatIni extends StatelessWidget {
  const SdPerangkatIni({
    Key? key,
    required this.judul,
    required this.penjelasan,
    required this.id,
    required this.labelPassword,
    required this.password,
    required this.labelSalin,
    required this.labelSegar,
    required this.labelUbah,
    required this.onSalinId,
    this.onSalinPassword,
    this.onSegar,
    this.onUbah,
  }) : super(key: key);

  final String judul, penjelasan, id, labelPassword, password;
  final String labelSalin, labelSegar, labelUbah;
  final VoidCallback onSalinId;
  final VoidCallback? onSalinPassword, onSegar, onUbah;

  @override
  Widget build(BuildContext context) {
    final w = SdWarna.of(context);
    final ket = TextStyle(
        fontFamily: sdHuruf, fontSize: 13.5, height: 1.4, color: w.redup);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(judul,
          style: TextStyle(
              fontFamily: sdHuruf,
              fontSize: 18,
              height: 1.33,
              fontWeight: FontWeight.w700,
              color: w.teks)),
      const SizedBox(height: 2),
      Text(penjelasan, style: ket),
      const SizedBox(height: 20),
      Text('ID', style: ket),
      Row(children: [
        Expanded(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: SelectableText(id,
                maxLines: 1,
                style: TextStyle(
                    fontFamily: sdHuruf,
                    fontSize: 26,
                    height: 1.3,
                    wordSpacing: 2.5,
                    fontWeight: FontWeight.w700,
                    fontFeatures: const [FontFeature.tabularFigures()],
                    color: w.teks)),
          ),
        ),
        SdTombolIkon('salin',
            tooltip: '$labelSalin ID', onPressed: onSalinId),
      ]),
      const SizedBox(height: 14),
      Text(labelPassword, style: ket),
      Row(children: [
        Expanded(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: SelectableText(password,
                maxLines: 1,
                style: TextStyle(
                    fontFamily: sdMono,
                    fontSize: 19,
                    height: 1.5,
                    fontWeight: FontWeight.w600,
                    fontFeatures: const [
                      FontFeature.disable('calt'),
                      FontFeature.disable('liga')
                    ],
                    color: w.teks)),
          ),
        ),
        if (onSegar != null)
          SdTombolIkon('segar', tooltip: labelSegar, onPressed: onSegar),
        if (onUbah != null)
          SdTombolIkon('ubah', tooltip: labelUbah, onPressed: onUbah),
        if (onSalinPassword != null)
          SdTombolIkon('salin',
              tooltip: '$labelSalin, $labelPassword',
              onPressed: onSalinPassword),
      ]),
    ]);
  }
}

/// Tab berupa teks dengan garis bawah.
class SdTab extends StatelessWidget {
  const SdTab(
      {Key? key, required this.label, required this.dipilih, this.onTap})
      : super(key: key);

  final String label;
  final bool dipilih;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final w = SdWarna.of(context);
    return Semantics(
      selected: dipilih,
      button: true,
      child: InkWell(
        onTap: onTap,
        hoverColor: w.latar2,
        focusColor: w.tint,
        borderRadius: BorderRadius.circular(6),
        child: Container(
          alignment: Alignment.center,
          margin: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
              border: Border(
                  bottom: BorderSide(
                      width: 3,
                      color: dipilih ? w.teks : Colors.transparent))),
          child: Text(label,
              maxLines: 1,
              style: TextStyle(
                  fontFamily: sdHuruf,
                  fontSize: 14,
                  fontWeight: dipilih ? FontWeight.w700 : FontWeight.w500,
                  color: dipilih ? w.teks : w.redup)),
        ),
      ),
    );
  }
}

/// Daftar kosong: dua layar yang belum disambung.
class SdKosong extends StatelessWidget {
  const SdKosong({Key? key, required this.pesan}) : super(key: key);

  final String pesan;

  @override
  Widget build(BuildContext context) {
    final w = SdWarna.of(context);
    String hex(Color c) =>
        '#${(c.value & 0xFFFFFF).toRadixString(16).padLeft(6, '0')}';
    return Center(
      child: SingleChildScrollView(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          ExcludeSemantics(
            child: SvgPicture.string(
              '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 220 150">'
              '<path d="M66 118L150 46" stroke="${hex(w.sambung)}" stroke-width="5" stroke-linecap="round" stroke-dasharray="1 13" fill="none"/>'
              '<rect x="14" y="88" width="72" height="50" rx="12" fill="${hex(w.latar)}" stroke="${hex(w.tepi)}" stroke-width="4"/>'
              '<rect x="98" y="10" width="108" height="76" rx="16" fill="${hex(w.tint)}" stroke="${hex(w.tepi)}" stroke-width="4"/>'
              '</svg>',
              width: 200,
              height: 136,
            ),
          ),
          const SizedBox(height: 18),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 380),
            child: Text(pesan,
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontFamily: sdHuruf,
                    fontSize: 15,
                    height: 1.5,
                    color: w.redup)),
          ),
        ]),
      ),
    );
  }
}
