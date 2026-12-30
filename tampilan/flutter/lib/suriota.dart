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
  'tutup': 'M6 6l12 12M18 6L6 18',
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

TextStyle sdTeks(double ukuran, Color warna,
        {FontWeight tebal = FontWeight.w500,
        double? tinggi,
        double spasi = 0.07,
        bool angka = false}) =>
    TextStyle(
        fontFamily: sdHuruf,
        fontSize: ukuran,
        height: tinggi,
        fontWeight: tebal,
        wordSpacing: ukuran * spasi,
        fontFeatures: angka ? const [FontFeature.tabularFigures()] : null,
        color: warna);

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

/// [redup]: aksi tetap bisa ditekan tapi tidak menonjol, misalnya menyambung ke perangkat yang terlihat offline.
enum SdGaya { utama, tint, garis, redup }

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
      SdGaya.garis: Colors.transparent,
      SdGaya.redup: Colors.transparent
    }[gaya]!;
    final teks = {
      SdGaya.utama: w.utamaTeks,
      SdGaya.tint: w.tintTeks,
      SdGaya.garis: w.teks,
      SdGaya.redup: w.redup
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
                      : gaya == SdGaya.tint || gaya == SdGaya.redup
                          ? BorderSide(color: w.tepi.withOpacity(0.45))
                          : BorderSide.none,
            )),
        textStyle: MaterialStatePropertyAll(
            sdTeks(14, teks, tebal: FontWeight.w600)),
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
    final warna =
        onPressed == null ? w.redup.withOpacity(0.45) : color ?? w.teks;
    return Tooltip(
      message: label == null ? tooltip : '',
      child: Semantics(
        button: true,
        enabled: onPressed != null,
        label: tooltip,
        onTap: onPressed,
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
                      style: sdTeks(14, warna)),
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
            style: sdTeks(14, warna,
                tebal: online ? FontWeight.w600 : FontWeight.w500)),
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
    required this.rincian,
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

  /// [keterangan] pendek dan selalu tampil; [rincian] (host, catatan) hanya saat ruangnya cukup.
  final String nama, keterangan, rincian, id, platform;
  final bool online, disorot, berkunci;
  final String labelStatus, labelSambung, labelBerkas, labelTerminal;
  final VoidCallback onSambung;
  final VoidCallback? onBerkas, onTerminal;
  final Widget lain;
  final Widget? pilihan;
  final List<(String, Color)> tag;

  @override
  Widget build(BuildContext context) {
    final w = SdWarna.of(context);
    return LayoutBuilder(builder: (context, batas) {
      final l = batas.maxWidth;
      final denganId = l >= 700, denganLabel = l >= 800, denganStatus = l >= 440;
      final aksi = pilihan == null && l >= 520;
      final bawah = [
        if (!denganStatus) labelStatus,
        if (!denganId) id,
        if (denganId || !aksi) keterangan,
        if (denganId && rincian.isNotEmpty) rincian,
      ].where((e) => e.isNotEmpty).join(', ');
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
                  size: 22, color: online ? w.tintTeks : w.redup),
            ),
            if (!denganStatus)
              Positioned(
                right: -3,
                top: -3,
                child: Container(
                  width: 13,
                  height: 13,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: online ? w.ok : w.latar,
                    border: Border.all(
                        color: online ? w.latar : w.redup, width: 2),
                  ),
                ),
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
                        style: sdTeks(15, w.teks, tebal: FontWeight.w700, tinggi: 1.35)),
                  ),
                  if (denganStatus)
                    for (final t in tag.take(denganId ? 2 : 1))
                      _chipTag(t.$1, t.$2, w, denganId ? 110 : 90),
                ]),
                Text(bawah,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: sdTeks(13, w.redup, tinggi: 1.4)),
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
                  style: sdTeks(14, w.teks, angka: true, spasi: 0.12)),
            ),
          if (denganStatus)
            SizedBox(
                width: 92, child: SdStatus(online: online, label: labelStatus)),
          if (aksi) ...[
            // Tetap digambar saat offline, redup, supaya kolom sejajar.
            SdTombolIkon('berkas',
                tooltip: labelBerkas,
                label: denganLabel ? labelBerkas : null,
                onPressed: onBerkas),
            SdTombolIkon('terminal',
                tooltip: labelTerminal,
                label: denganLabel ? labelTerminal : null,
                onPressed: onTerminal),
            const SizedBox(width: 6),
          ],
          if (pilihan == null)
            SdTombol(labelSambung,
                onPressed: onSambung,
                gaya: online ? SdGaya.tint : SdGaya.redup),
          pilihan ?? lain,
        ]),
      );
    });
  }
}

Widget _chipTag(String nama, Color warna, SdWarna w, double maks) =>
    ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maks),
      child: Container(
        margin: const EdgeInsets.only(left: 8),
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 1),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: w.garis, width: 1.5),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(
                  color: warna, borderRadius: BorderRadius.circular(2))),
          const SizedBox(width: 5),
          Flexible(
            child: Text(nama,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: sdTeks(12, w.redup)),
          ),
        ]),
      ),
    );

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
    this.labelSalinSemua = '',
    this.onSalinSemua,
    this.onSegar,
    this.onUbah,
  }) : super(key: key);

  final String judul, penjelasan, id, labelPassword, password;
  final String labelSalin, labelSegar, labelUbah;
  final VoidCallback onSalinId;
  final String labelSalinSemua;
  final VoidCallback? onSalinPassword, onSalinSemua, onSegar, onUbah;

  @override
  Widget build(BuildContext context) {
    final w = SdWarna.of(context);
    final ket = sdTeks(13.5, w.redup, tinggi: 1.4);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(judul,
          style: sdTeks(18, w.teks, tebal: FontWeight.w700, tinggi: 1.33)),
      const SizedBox(height: 4),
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
                style: sdTeks(26, w.teks,
                    tebal: FontWeight.w700,
                    tinggi: 1.3,
                    spasi: 0.12,
                    angka: true)),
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
      if (onSalinSemua != null) ...[
        const SizedBox(height: 12),
        SdTombol(labelSalinSemua, gaya: SdGaya.garis, onPressed: onSalinSemua),
      ],
    ]);
  }
}

/// Kartu pemberitahuan di panel kiri: pasang aplikasi, versi baru, atau galat sistem.
class SdKartu extends StatelessWidget {
  const SdKartu(
      {Key? key,
      required this.isi,
      this.judul = '',
      this.tombol = '',
      this.onTombol,
      this.bantuan = '',
      this.onBantuan,
      this.labelTutup = '',
      this.onTutup})
      : super(key: key);

  final String judul, isi, tombol, bantuan, labelTutup;
  final VoidCallback? onTombol, onBantuan, onTutup;

  @override
  Widget build(BuildContext context) {
    final w = SdWarna.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: w.tint,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: w.tepi.withOpacity(0.45)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (judul.isNotEmpty || onTutup != null)
          Row(children: [
            Expanded(
                child: Text(judul,
                    style: sdTeks(15, w.teks, tebal: FontWeight.w700))),
            if (onTutup != null)
              SdTombolIkon('tutup', tooltip: labelTutup, onPressed: onTutup),
          ]),
        if (isi.isNotEmpty) Text(isi, style: sdTeks(13, w.teks, tinggi: 1.45)),
        if (tombol.isNotEmpty) ...[
          const SizedBox(height: 12),
          SizedBox(
              width: double.infinity,
              child: SdTombol(tombol, onPressed: onTombol)),
        ],
        if (bantuan.isNotEmpty) ...[
          const SizedBox(height: 6),
          SizedBox(
              width: double.infinity,
              child: SdTombol(bantuan,
                  gaya: SdGaya.redup, onPressed: onBantuan)),
        ],
      ]),
    );
  }
}

/// Tab berupa teks dengan garis bawah. [ikon] menggantikan teks saat ruangnya kurang; labelnya tetap ada di tooltip.
class SdTab extends StatelessWidget {
  const SdTab(
      {Key? key,
      required this.label,
      required this.dipilih,
      this.ikon,
      this.onTap})
      : super(key: key);

  final String label;
  final IconData? ikon;
  final bool dipilih;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final w = SdWarna.of(context);
    return Semantics(
      selected: dipilih,
      button: true,
      label: ikon == null ? null : label,
      child: Tooltip(
        message: ikon == null ? '' : label,
        excludeFromSemantics: true,
        child: InkWell(
        onTap: onTap,
        hoverColor: w.latar2,
        focusColor: w.tint,
        borderRadius: BorderRadius.circular(6),
        child: Container(
          alignment: Alignment.center,
          margin: const EdgeInsets.only(left: 8, right: 14),
          decoration: BoxDecoration(
              border: Border(
                  bottom: BorderSide(
                      width: 3,
                      color: dipilih ? w.teks : Colors.transparent))),
          child: ikon != null
              ? SizedBox(
                  width: 24, child: Icon(ikon, size: 20, color: w.redup))
              : Text(label,
                  maxLines: 1,
                  style: sdTeks(14, dipilih ? w.teks : w.redup,
                      tebal: dipilih ? FontWeight.w700 : FontWeight.w500)),
        ),
      )),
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
              '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 260 170">'
              '<path d="M92 118L144 72" stroke="${hex(w.sambung)}" stroke-width="7" stroke-linecap="round" stroke-dasharray="1 14" fill="none"/>'
              '<g stroke="${hex(w.tepi)}" stroke-width="4" stroke-linecap="round" stroke-linejoin="round">'
              '<rect x="18" y="104" width="66" height="44" rx="7" fill="${hex(w.tint)}"/><path d="M6 158H96" fill="none"/>'
              '<rect x="146" y="8" width="106" height="72" rx="11" fill="${hex(w.tint)}"/><path d="M199 80V98M174 98H224" fill="none"/></g>'
              '</svg>',
              width: 220,
              height: 144,
            ),
          ),
          const SizedBox(height: 18),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 380),
            child: Text(pesan,
                textAlign: TextAlign.center,
                style: sdTeks(15, w.redup, tinggi: 1.5)),
          ),
        ]),
      ),
    );
  }
}
