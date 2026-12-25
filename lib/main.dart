import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

void main() => runApp(const AfghanLinksApp());

const purple = Color(0xFF6856D9);
const bg = Color(0xFFF5F6FC);

class AppLink {
  AppLink(this.name, this.desc, this.url, this.category, this.icon, this.color, {this.favorite = false});
  final String name, desc, url, category;
  final IconData icon;
  final Color color;
  bool favorite;
}

class AfghanLinksApp extends StatefulWidget {
  const AfghanLinksApp({super.key});
  @override
  State<AfghanLinksApp> createState() => _AfghanLinksAppState();
}

class _AfghanLinksAppState extends State<AfghanLinksApp> {
  bool dark = false;
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'د لینکونو اپ',
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: purple, brightness: dark ? Brightness.dark : Brightness.light),
      scaffoldBackgroundColor: dark ? const Color(0xFF111729) : bg,
      textTheme: GoogleFonts.vazirmatnTextTheme(),
      inputDecorationTheme: InputDecorationTheme(
        filled: true, fillColor: dark ? const Color(0xFF202A40) : Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide.none),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      ),
    ),
    home: LinksShell(dark: dark, onDark: (v) => setState(() => dark = v)),
  );
}

class LinksShell extends StatefulWidget {
  const LinksShell({super.key, required this.dark, required this.onDark});
  final bool dark;
  final ValueChanged<bool> onDark;
  @override
  State<LinksShell> createState() => _LinksShellState();
}

class _LinksShellState extends State<LinksShell> {
  int page = 0;
  String category = 'ټول';
  String query = '';
  final search = TextEditingController();
  final cats = const [
    ('ویډیو', Icons.play_circle_fill_rounded, Color(0xFFFF6B76)),
    ('ډیزاین', Icons.palette_rounded, Color(0xFF8B70E8)),
    ('فونټ', Icons.text_fields_rounded, Color(0xFF20B99D)),
    ('متن', Icons.article_rounded, Color(0xFFEBA34E)),
    ('غږ', Icons.graphic_eq_rounded, Color(0xFF4C9BE8)),
    ('کار', Icons.work_rounded, Color(0xFFDB70B0)),
  ];
  late final items = <AppLink>[
    AppLink('Canva', 'د پوسټر، لوګو او ښکلو ډیزاینونو جوړولو وسیله.', 'https://www.canva.com', 'ډیزاین', Icons.brush_rounded, const Color(0xFF826DE0), favorite: true),
    AppLink('Pexels', 'وړیا عکسونه او ویډیوګانې په لوړ کیفیت.', 'https://www.pexels.com', 'ویډیو', Icons.photo_library_rounded, const Color(0xFF20B99D)),
    AppLink('Google Fonts', 'د پروژو لپاره ښکلي او وړیا فونټونه.', 'https://fonts.google.com', 'فونټ', Icons.font_download_rounded, const Color(0xFF4E9CEB), favorite: true),
    AppLink('remove.bg', 'د انځور شالید په اسانه لرې کړئ.', 'https://www.remove.bg', 'ډیزاین', Icons.auto_fix_high_rounded, const Color(0xFFEC9B48)),
    AppLink('ChatGPT', 'د لیکلو، زده کړې او نظریاتو لپاره هوښیار مرستیال.', 'https://chatgpt.com', 'متن', Icons.auto_awesome_rounded, const Color(0xFF21A88F)),
    AppLink('Pixabay', 'وړیا عکسونه، ویډیوګانې او غږونه.', 'https://pixabay.com', 'غږ', Icons.library_music_rounded, const Color(0xFFDA70AC)),
    AppLink('CapCut', 'د ویډیو ایډیټ او ښکلو اغېزو وسیله.', 'https://www.capcut.com', 'ویډیو', Icons.movie_creation_rounded, const Color(0xFFFF6B72)),
    AppLink('Fiverr', 'د ډیجیټلي خدمتونو او فریلانس کارونو بازار.', 'https://www.fiverr.com', 'کار', Icons.work_outline_rounded, const Color(0xFFDB6FB1)),
  ];

  List<AppLink> get visible {
    Iterable<AppLink> list = items;
    if (page == 2) list = list.where((e) => e.favorite);
    if (category != 'ټول' && page != 2) list = list.where((e) => e.category == category);
    if (query.isNotEmpty) list = list.where((e) => '${e.name} ${e.desc} ${e.category}'.toLowerCase().contains(query.toLowerCase()));
    return list.toList();
  }

  @override
  void dispose() { search.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final pages = [_home(), _categories(), _favorites(), _settings()];
    return Directionality(textDirection: TextDirection.rtl, child: Scaffold(
      body: SafeArea(child: AnimatedSwitcher(duration: const Duration(milliseconds: 250), child: pages[page])),
      floatingActionButton: page < 2 ? FloatingActionButton.extended(
        backgroundColor: purple, foregroundColor: Colors.white,
        onPressed: _add, icon: const Icon(Icons.add_link_rounded), label: const Text('لینک زیات کړه'),
      ) : null,
      bottomNavigationBar: _nav(),
    ));
  }

  Widget _home() => CustomScrollView(key: const ValueKey('home'), slivers: [
    SliverToBoxAdapter(child: _header()),
    SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(20, 5, 20, 16), child: TextField(
      controller: search, onChanged: (v) => setState(() => query = v),
      decoration: InputDecoration(hintText: 'د خپلې خوښې لینک ولټوه...', prefixIcon: const Icon(Icons.search_rounded, color: purple),
        suffixIcon: IconButton(onPressed: () { search.clear(); setState(() => query = ''); }, icon: const Icon(Icons.close_rounded))),
    ))),
    SliverToBoxAdapter(child: _hero()),
    SliverToBoxAdapter(child: _heading('کټګورۍ', 'ټولې وګوره', () => setState(() => page = 1))),
    SliverToBoxAdapter(child: _categoryStrip()),
    SliverToBoxAdapter(child: _heading('مشهور لینکونه', 'ټول لینکونه', () => setState(() { category = 'ټول'; query = ''; search.clear(); }))),
    _grid(visible),
    const SliverToBoxAdapter(child: SizedBox(height: 90)),
  ]);

  Widget _header() => Padding(padding: const EdgeInsets.fromLTRB(20, 17, 20, 12), child: Row(children: [
    Container(width: 49, height: 49, decoration: BoxDecoration(gradient: const LinearGradient(colors: [purple, Color(0xFFA99CF5)]), borderRadius: BorderRadius.circular(17), boxShadow: [BoxShadow(color: purple.withOpacity(.22), blurRadius: 15, offset: const Offset(0, 7))]), child: const Icon(Icons.link_rounded, color: Colors.white, size: 28)),
    const SizedBox(width: 12),
    const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('سلامونه! 👋', style: TextStyle(fontSize: 12, color: Colors.grey)),
      Text('د لینکونو اپ', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900)),
    ])),
    IconButton.filledTonal(onPressed: () => widget.onDark(!widget.dark), icon: Icon(widget.dark ? Icons.light_mode_rounded : Icons.dark_mode_rounded)),
    const SizedBox(width: 4),
  ]));

  Widget _hero() => Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: Container(
    padding: const EdgeInsets.all(22),
    decoration: BoxDecoration(gradient: const LinearGradient(begin: Alignment.topRight, end: Alignment.bottomLeft, colors: [Color(0xFF5142B8), Color(0xFF8273E8), Color(0xFFAA9DF5)]), borderRadius: BorderRadius.circular(28), boxShadow: [BoxShadow(color: purple.withOpacity(.24), blurRadius: 22, offset: const Offset(0, 11))]),
    child: Stack(children: [
      Positioned(left: -8, top: -12, child: Icon(Icons.auto_awesome_rounded, size: 105, color: Colors.white.withOpacity(.14))),
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6), decoration: BoxDecoration(color: Colors.white.withOpacity(.17), borderRadius: BorderRadius.circular(30)), child: const Text('ستاسو ډیجیټلي نړۍ', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700))),
        const SizedBox(height: 14),
        const Text('ټول ګټور لینکونه،\nپه یوه ځای کې!', style: TextStyle(color: Colors.white, fontSize: 25, height: 1.5, fontWeight: FontWeight.w900)),
        const SizedBox(height: 8),
        Text('د زده کړې، ډیزاین او کار لپاره غوره ویب‌پاڼې ومومئ.', style: TextStyle(color: Colors.white.withOpacity(.86), fontSize: 12, height: 1.8)),
        const SizedBox(height: 16),
        FilledButton.tonal(onPressed: () => setState(() => page = 1), style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: purple), child: const Text('لینکونه وپلټئ')),
      ]),
    ]),
  ));

  Widget _heading(String title, String action, VoidCallback onTap) => Padding(padding: const EdgeInsets.fromLTRB(20, 24, 20, 12), child: Row(children: [
    Expanded(child: Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900))),
    TextButton(onPressed: onTap, child: Text(action, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700))),
  ]));

  Widget _categoryStrip() => SizedBox(height: 111, child: ListView.separated(
    padding: const EdgeInsets.symmetric(horizontal: 20), scrollDirection: Axis.horizontal, itemCount: cats.length,
    separatorBuilder: (_, __) => const SizedBox(width: 11),
    itemBuilder: (_, i) {
      final c = cats[i];
      return InkWell(borderRadius: BorderRadius.circular(20), onTap: () => setState(() { category = c.$1; page = 1; }),
        child: Container(width: 91, decoration: BoxDecoration(color: Theme.of(context).cardColor, borderRadius: BorderRadius.circular(20), border: Border.all(color: c.$3.withOpacity(.14))),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Container(width: 43, height: 43, decoration: BoxDecoration(color: c.$3.withOpacity(.13), borderRadius: BorderRadius.circular(14)), child: Icon(c.$2, color: c.$3, size: 23)),
            const SizedBox(height: 7), Text(c.$1, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 11)),
          ])));
    },
  ));

  Widget _grid(List<AppLink> data) {
    if (data.isEmpty) return const SliverToBoxAdapter(child: Padding(padding: EdgeInsets.all(35), child: Center(child: Text('تر اوسه لینک نشته'))));
    return SliverPadding(padding: const EdgeInsets.symmetric(horizontal: 20), sliver: SliverGrid(
      delegate: SliverChildBuilderDelegate((_, i) => _card(data[i]), childCount: data.length),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: .92),
    ));
  }

  Widget _card(AppLink item) => InkWell(borderRadius: BorderRadius.circular(22), onTap: () => _details(item),
    child: Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: Theme.of(context).cardColor, borderRadius: BorderRadius.circular(22), boxShadow: [BoxShadow(color: Colors.black.withOpacity(widget.dark ? .08 : .035), blurRadius: 14, offset: const Offset(0, 5))]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(width: 44, height: 44, decoration: BoxDecoration(color: item.color.withOpacity(.13), borderRadius: BorderRadius.circular(15)), child: Icon(item.icon, color: item.color, size: 24)),
          const Spacer(),
          IconButton(visualDensity: VisualDensity.compact, onPressed: () => setState(() => item.favorite = !item.favorite), icon: Icon(item.favorite ? Icons.favorite_rounded : Icons.favorite_border_rounded, color: item.favorite ? Colors.redAccent : Colors.grey, size: 20)),
        ]),
        const SizedBox(height: 6),
        Text(item.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900)),
        const SizedBox(height: 5),
        Expanded(child: Text(item.desc, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 10.5, height: 1.6, color: Theme.of(context).hintColor))),
        Row(children: [Text(item.category, style: TextStyle(fontSize: 10, color: item.color, fontWeight: FontWeight.w800)), const Spacer(), Icon(Icons.arrow_outward_rounded, size: 16, color: item.color)]),
      ])));

  Widget _categories() => CustomScrollView(key: const ValueKey('cats'), slivers: [
    SliverToBoxAdapter(child: _pageTitle('کټګورۍ', 'د خپلې خوښې موضوع وټاکئ')),
    SliverPadding(padding: const EdgeInsets.all(20), sliver: SliverGrid(
      delegate: SliverChildBuilderDelegate((_, i) {
        final c = cats[i];
        return InkWell(borderRadius: BorderRadius.circular(23), onTap: () => setState(() => category = category == c.$1 ? 'ټول' : c.$1),
          child: Container(decoration: BoxDecoration(color: Theme.of(context).cardColor, borderRadius: BorderRadius.circular(23), border: Border.all(color: category == c.$1 ? c.$3 : c.$3.withOpacity(.12))),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Container(width: 62, height: 62, decoration: BoxDecoration(color: c.$3.withOpacity(.13), borderRadius: BorderRadius.circular(20)), child: Icon(c.$2, color: c.$3, size: 31)),
              const SizedBox(height: 12), Text(c.$1, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
              Text('لینکونه وپلټئ', style: TextStyle(fontSize: 11, color: Theme.of(context).hintColor)),
            ])));
      }, childCount: cats.length),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 13, mainAxisSpacing: 13, childAspectRatio: 1.12),
    )),
    SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5), child: Text('د ${category == 'ټول' ? 'ټولو' : category} لینکونه', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900)))),
    _grid(visible), const SliverToBoxAdapter(child: SizedBox(height: 90)),
  ]);

  Widget _favorites() => CustomScrollView(key: const ValueKey('fav'), slivers: [
    SliverToBoxAdapter(child: _pageTitle('زما خوښې', 'خپل ساتل شوي لینکونه دلته ومومئ')),
    _grid(visible), const SliverToBoxAdapter(child: SizedBox(height: 90)),
  ]);

  Widget _settings() => ListView(
    key: const ValueKey('settings'),
    padding: const EdgeInsets.fromLTRB(20, 25, 20, 30),
    children: [
      _pageTitle('تنظیمات', 'د اپ بڼه او نور انتخابونه تنظیم کړئ'),
      Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [Color(0xFF5142B8), Color(0xFF9285EF)],
          ),
          borderRadius: BorderRadius.circular(25),
          boxShadow: [BoxShadow(color: purple.withOpacity(.20), blurRadius: 18, offset: const Offset(0, 8))],
        ),
        child: Row(children: [
          Container(
            width: 52, height: 52,
            decoration: BoxDecoration(color: Colors.white.withOpacity(.18), borderRadius: BorderRadius.circular(17)),
            child: const Icon(Icons.tune_rounded, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 13),
          const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('ستاسو اپ، ستاسو خوښه', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 16)),
            SizedBox(height: 4),
            Text('تنظیمات په خپله خوښه بدل کړئ', style: TextStyle(color: Colors.white70, fontSize: 11)),
          ])),
        ]),
      ),
      const SizedBox(height: 24),
      const Padding(
        padding: EdgeInsets.only(bottom: 10, right: 4),
        child: Text('بڼه او نمایش', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w900)),
      ),
      _setting(
        Icons.dark_mode_rounded,
        'تیاره بڼه',
        widget.dark ? 'تیاره بڼه فعاله ده' : 'روښانه بڼه فعاله ده',
        () => widget.onDark(!widget.dark),
        trailing: Switch(value: widget.dark, onChanged: widget.onDark),
      ),
      _setting(
        Icons.palette_outlined,
        'د اپ رنګ',
        'ارغواني اصلي رنګ',
        () => _snack('د رنګونو نور انتخابونه به په راتلونکې نسخه کې اضافه شي.'),
      ),
      const SizedBox(height: 15),
      const Padding(
        padding: EdgeInsets.only(bottom: 10, right: 4),
        child: Text('عمومي', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w900)),
      ),
      _setting(
        Icons.language_rounded,
        'ژبه',
        'پښتو',
        () => _snack('اوس مهال د اپ ژبه پښتو ده.'),
      ),
      _setting(
        Icons.notifications_none_rounded,
        'خبرتیاوې',
        'د خبرتیاوو تنظیمات',
        () => _snack('خبرتیاوې به د خدمت له نښلولو وروسته فعالې شي.'),
      ),
      _setting(
        Icons.info_outline_rounded,
        'د اپ په اړه',
        'د لینکونو اپ • نسخه 1.0',
        () => showAboutDialog(
          context: context,
          applicationName: 'د لینکونو اپ',
          applicationVersion: '1.0',
          applicationLegalese: 'ستاسو ګټور لینکونه په یوه ځای کې.',
        ),
      ),
      const SizedBox(height: 12),
      Center(child: Text('د لینکونو اپ', style: TextStyle(color: Theme.of(context).hintColor, fontSize: 11))),
    ],
  );

  Widget _pageTitle(String title, String subtitle) => Padding(padding: const EdgeInsets.fromLTRB(20, 25, 20, 18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(title, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
    const SizedBox(height: 5), Text(subtitle, style: TextStyle(fontSize: 12, color: Theme.of(context).hintColor)),
  ]));

  Widget _setting(IconData icon, String title, String sub, VoidCallback onTap, {Widget? trailing}) => Card(elevation: 0, margin: const EdgeInsets.only(bottom: 11), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    child: ListTile(onTap: onTap, leading: Container(width: 43, height: 43, decoration: BoxDecoration(color: purple.withOpacity(.1), borderRadius: BorderRadius.circular(14)), child: Icon(icon, color: purple)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)), subtitle: Text(sub, style: const TextStyle(fontSize: 11)), trailing: trailing ?? const Icon(Icons.chevron_left_rounded)));

  Widget _nav() {
    const labels = ['کور', 'کټګورۍ', 'خوښ شوي', 'تنظیمات'];
    const icons = [Icons.home_rounded, Icons.grid_view_rounded, Icons.favorite_rounded, Icons.settings_rounded];
    return Container(decoration: BoxDecoration(color: Theme.of(context).cardColor, borderRadius: const BorderRadius.vertical(top: Radius.circular(25)), boxShadow: [BoxShadow(color: Colors.black.withOpacity(.06), blurRadius: 20, offset: const Offset(0, -5))]),
      child: SafeArea(top: false, child: Padding(padding: const EdgeInsets.fromLTRB(10, 9, 10, 7), child: Row(children: List.generate(4, (i) {
        final active = page == i;
        return Expanded(child: InkWell(borderRadius: BorderRadius.circular(18), onTap: () => setState(() { page = i; if (i != 1) category = 'ټول'; }),
          child: AnimatedContainer(duration: const Duration(milliseconds: 220), padding: const EdgeInsets.symmetric(vertical: 8), decoration: BoxDecoration(color: active ? purple.withOpacity(.11) : Colors.transparent, borderRadius: BorderRadius.circular(18)),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Icon(icons[i], color: active ? purple : Theme.of(context).hintColor, size: 22), const SizedBox(height: 3),
              Text(labels[i], style: TextStyle(fontSize: 10, fontWeight: active ? FontWeight.w900 : FontWeight.w600, color: active ? purple : Theme.of(context).hintColor)),
            ]))));
      })))));
  }

  void _details(AppLink item) {
    showModalBottomSheet(context: context, isScrollControlled: true, backgroundColor: Colors.transparent,
      builder: (ctx) => Directionality(textDirection: TextDirection.rtl, child: Container(padding: const EdgeInsets.fromLTRB(22, 12, 22, 28),
        decoration: BoxDecoration(color: Theme.of(context).cardColor, borderRadius: const BorderRadius.vertical(top: Radius.circular(30))),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Center(child: Container(width: 42, height: 4, decoration: BoxDecoration(color: Colors.grey.withOpacity(.35), borderRadius: BorderRadius.circular(10)))),
          const SizedBox(height: 22),
          Row(children: [Container(width: 58, height: 58, decoration: BoxDecoration(color: item.color.withOpacity(.13), borderRadius: BorderRadius.circular(18)), child: Icon(item.icon, color: item.color, size: 30)),
            const SizedBox(width: 14), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(item.name, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w900)), Text(item.category, style: TextStyle(color: item.color, fontWeight: FontWeight.w700, fontSize: 12))]))]),
          const SizedBox(height: 18), Text(item.desc, style: TextStyle(height: 1.8, color: Theme.of(context).hintColor)),
          const SizedBox(height: 12), Container(width: double.infinity, padding: const EdgeInsets.all(13), decoration: BoxDecoration(color: purple.withOpacity(.08), borderRadius: BorderRadius.circular(14)), child: Text(item.url, textDirection: TextDirection.ltr, style: const TextStyle(fontSize: 12))),
          const SizedBox(height: 18),
          Row(children: [
            Expanded(child: FilledButton.icon(onPressed: () async { final uri = Uri.tryParse(item.url); if (uri != null) await launchUrl(uri, mode: LaunchMode.externalApplication); }, icon: const Icon(Icons.open_in_new_rounded), label: const Text('لینک خلاصه کړه'))),
            const SizedBox(width: 9), IconButton.filledTonal(onPressed: () => Share.share('${item.name}\n${item.url}'), icon: const Icon(Icons.share_rounded)),
            IconButton.filledTonal(onPressed: () => setState(() => item.favorite = !item.favorite), icon: Icon(item.favorite ? Icons.favorite : Icons.favorite_border, color: Colors.redAccent)),
          ]),
        ]))));
  }

  void _add() {
    final name = TextEditingController(), url = TextEditingController(), desc = TextEditingController();
    String cat = cats.first.$1;
    showModalBottomSheet(context: context, isScrollControlled: true, backgroundColor: Colors.transparent,
      builder: (sheet) => StatefulBuilder(builder: (ctx, update) => Directionality(textDirection: TextDirection.rtl,
        child: Padding(padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
          child: Container(padding: const EdgeInsets.fromLTRB(20, 14, 20, 25), decoration: BoxDecoration(color: Theme.of(context).cardColor, borderRadius: const BorderRadius.vertical(top: Radius.circular(28))),
            child: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, children: [
              Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey.withOpacity(.4), borderRadius: BorderRadius.circular(8))),
              const SizedBox(height: 18), const Text('نوی لینک زیاتول', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900)), const SizedBox(height: 18),
              TextField(controller: name, decoration: const InputDecoration(labelText: 'د لینک نوم')),
              const SizedBox(height: 10), TextField(controller: url, textDirection: TextDirection.ltr, decoration: const InputDecoration(labelText: 'URL یا ویب‌پته')),
              const SizedBox(height: 10), TextField(controller: desc, maxLines: 2, decoration: const InputDecoration(labelText: 'لنډه پېژندنه')),
              const SizedBox(height: 10), DropdownButtonFormField<String>(value: cat, decoration: const InputDecoration(labelText: 'کټګوري'), items: cats.map((c) => DropdownMenuItem(value: c.$1, child: Text(c.$1))).toList(), onChanged: (v) { if (v != null) update(() => cat = v); }),
              const SizedBox(height: 18), SizedBox(width: double.infinity, child: FilledButton.icon(onPressed: () {
                final parsed = Uri.tryParse(url.text.trim());
                if (name.text.trim().isEmpty || parsed == null || !parsed.hasScheme || !['http', 'https'].contains(parsed.scheme)) { _snack('مهرباني وکړئ نوم او سمه ویب‌پته ولیکئ.'); return; }
                setState(() => items.insert(0, AppLink(name.text.trim(), desc.text.trim(), url.text.trim(), cat, Icons.link_rounded, purple)));
                Navigator.pop(sheet);
              }, icon: const Icon(Icons.add_link_rounded), label: const Text('لینک ثبت کړه'))),
            ])))))));
  }

  void _snack(String value) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(value)));
}
