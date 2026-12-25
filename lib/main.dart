import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

void main() => runApp(const AfghanLinksApp());

const purple = Color(0xFF6856D9);
const bg = Color(0xFFF5F6FC);

TextTheme _vazirmatnTextTheme(TextTheme t) => t.copyWith(
  displayLarge: t.displayLarge?.copyWith(fontFamily: 'Vazirmatn',
      textTheme: ThemeData(brightness: dark ? Brightness.dark : Brightness.light).textTheme.apply(fontFamily: 'Vazirmatn'),
      primaryTextTheme: ThemeData(brightness: dark ? Brightness.dark : Brightness.light).primaryTextTheme.apply(fontFamily: 'Vazirmatn'),
      textTheme: _vazirmatnTextTheme(ThemeData(brightness: dark ? Brightness.dark : Brightness.light).textTheme), package: 'popular_fonts_icons'),
  displayMedium: t.displayMedium?.copyWith(fontFamily: 'Vazirmatn', package: 'popular_fonts_icons'),
  displaySmall: t.displaySmall?.copyWith(fontFamily: 'Vazirmatn', package: 'popular_fonts_icons'),
  headlineLarge: t.headlineLarge?.copyWith(fontFamily: 'Vazirmatn', package: 'popular_fonts_icons'),
  headlineMedium: t.headlineMedium?.copyWith(fontFamily: 'Vazirmatn', package: 'popular_fonts_icons'),
  headlineSmall: t.headlineSmall?.copyWith(fontFamily: 'Vazirmatn', package: 'popular_fonts_icons'),
  titleLarge: t.titleLarge?.copyWith(fontFamily: 'Vazirmatn', package: 'popular_fonts_icons'),
  titleMedium: t.titleMedium?.copyWith(fontFamily: 'Vazirmatn', package: 'popular_fonts_icons'),
  titleSmall: t.titleSmall?.copyWith(fontFamily: 'Vazirmatn', package: 'popular_fonts_icons'),
  bodyLarge: t.bodyLarge?.copyWith(fontFamily: 'Vazirmatn', package: 'popular_fonts_icons'),
  bodyMedium: t.bodyMedium?.copyWith(fontFamily: 'Vazirmatn', package: 'popular_fonts_icons'),
  bodySmall: t.bodySmall?.copyWith(fontFamily: 'Vazirmatn', package: 'popular_fonts_icons'),
  labelLarge: t.labelLarge?.copyWith(fontFamily: 'Vazirmatn', package: 'popular_fonts_icons'),
  labelMedium: t.labelMedium?.copyWith(fontFamily: 'Vazirmatn', package: 'popular_fonts_icons'),
  labelSmall: t.labelSmall?.copyWith(fontFamily: 'Vazirmatn', package: 'popular_fonts_icons'),
);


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
  Color selectedColor = purple;
  String language = 'ps';
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'د لینکونو اپ',
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: selectedColor, brightness: dark ? Brightness.dark : Brightness.light),
      scaffoldBackgroundColor: dark ? const Color(0xFF111729) : bg,
      fontFamily: 'Vazirmatn',
      iconTheme: IconThemeData(color: selectedColor),
      primaryIconTheme: IconThemeData(color: selectedColor),
      floatingActionButtonTheme: FloatingActionButtonThemeData(backgroundColor: selectedColor, foregroundColor: Colors.white),
      switchTheme: SwitchThemeData(thumbColor: WidgetStateProperty.resolveWith((states) => states.contains(WidgetState.selected) ? selectedColor : null), trackColor: WidgetStateProperty.resolveWith((states) => states.contains(WidgetState.selected) ? selectedColor.withOpacity(.28) : null)),
      textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(foregroundColor: selectedColor)),
      filledButtonTheme: FilledButtonThemeData(style: FilledButton.styleFrom(backgroundColor: selectedColor, foregroundColor: Colors.white)),
      inputDecorationTheme: InputDecorationTheme(
        filled: true, fillColor: dark ? const Color(0xFF202A40) : Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide.none),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      ),
    ),
    home: LinksShell(dark: dark, onDark: (v) => setState(() => dark = v), seedColor: selectedColor, onSeedColor: (v) => setState(() => selectedColor = v), language: language, onLanguage: (v) => setState(() => language = v)),
  );
}

class LinksShell extends StatefulWidget {
  const LinksShell({super.key, required this.dark, required this.onDark, required this.seedColor, required this.onSeedColor, required this.language, required this.onLanguage});
  final bool dark;
  final ValueChanged<bool> onDark;
  final Color seedColor;
  final ValueChanged<Color> onSeedColor;
  final String language;
  final ValueChanged<String> onLanguage;
  @override
  State<LinksShell> createState() => _LinksShellState();
}

class _LinksShellState extends State<LinksShell> {
  String get language => widget.language;
  Color get seedColor => widget.seedColor;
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

  String _tx(String value) {
    const en = <String, String>{
      'سلامونه! 👋':'Hello! 👋','د لینکونو اپ':'Links App','ستاسو ډیجیټلي نړۍ':'Your digital world','ټول ګټور لینکونه،\\nپه یوه ځای کې!':'Useful links,\\nall in one place!','د زده کړې، ډیزاین او کار لپاره غوره ویب‌پاڼې ومومئ.':'Discover useful websites for learning, design and work.','لینکونه وپلټئ':'Explore links','کټګورۍ':'Categories','ټولې وګوره':'View all','مشهور لینکونه':'Popular links','ټول لینکونه':'All links','د خپلې خوښې لینک ولټوه...':'Search links...','ویډیو':'Video','ډیزاین':'Design','فونټ':'Fonts','متن':'Text','غږ':'Audio','کار':'Work','ټول':'All','کور':'Home','خوښ شوي':'Favorites','تنظیمات':'Settings','زما خوښې':'My favorites','خپل ساتل شوي لینکونه دلته ومومئ':'Find your saved links here','د خپلې خوښې موضوع وټاکئ':'Choose a category','تر اوسه لینک نشته':'No links yet','لینک زیات کړه':'Add link','نوی لینک زیاتول':'Add a new link','د لینک نوم':'Link title','URL یا ویب‌پته':'URL or website address','لنډه پېژندنه':'Short description','کټګوري':'Category','لینک ثبت کړه':'Save link','مهرباني وکړئ نوم او سمه ویب‌پته ولیکئ.':'Please enter a title and a valid web address.','لینک خلاص کړه':'Open link','د اپ بڼه او نور انتخابونه تنظیم کړئ':'Customize the app appearance and options','ستاسو اپ، ستاسو خوښه':'Your app, your choice','تنظیمات په خپله خوښه بدل کړئ':'Customize your preferences','بڼه او نمایش':'Appearance','تیاره بڼه':'Dark mode','تیاره بڼه فعاله ده':'Dark mode is on','روښانه بڼه فعاله ده':'Light mode is on','د اپ رنګ':'App color','ارغواني اصلي رنګ':'Purple theme color','عمومي':'General','ژبه':'Language','پښتو':'Pashto','دري':'Dari','انګلیسي':'English','خبرتیاوې':'Notifications','د خبرتیاوو تنظیمات':'Notification settings','د اپ په اړه':'About app','نسخه':'Version','رنګونه وټاکئ':'Choose a color','ژبه وټاکئ':'Choose language','بدلون':'Change','ستاسو د خوښې رنګ':'Your selected color','لینکونه':'Links','ستاسو ګټور لینکونه په یوه ځای کې.':'Your useful links in one place.','اوس مهال د اپ ژبه پښتو ده.':'The app language is currently Pashto.','خبرتیاوې به د خدمت له نښلولو وروسته فعالې شي.':'Notifications will be enabled after connecting a notification service.',
    };
    const fa = <String, String>{
      'سلامونه! 👋':'سلام! 👋','د لینکونو اپ':'اپلیکیشن لینک‌ها','ستاسو ډیجیټلي نړۍ':'دنیای دیجیتال شما','ټول ګټور لینکونه،\\nپه یوه ځای کې!':'تمام لینک‌های مفید،\\nدر یک‌جا!','د زده کړې، ډیزاین او کار لپاره غوره ویب‌پاڼې ومومئ.':'بهترین وب‌سایت‌ها برای آموزش، طراحی و کار را بیابید.','لینکونه وپلټئ':'جستجوی لینک‌ها','کټګورۍ':'دسته‌بندی‌ها','ټولې وګوره':'مشاهده همه','مشهور لینکونه':'لینک‌های محبوب','ټول لینکونه':'همه لینک‌ها','د خپلې خوښې لینک ولټوه...':'لینک دلخواه خود را جستجو کنید...','ویډیو':'ویدیو','ډیزاین':'طراحی','فونټ':'فونت','متن':'متن','غږ':'صدا','کار':'کار','ټول':'همه','کور':'خانه','خوښ شوي':'علاقه‌مندی‌ها','تنظیمات':'تنظیمات','زما خوښې':'علاقه‌مندی‌های من','خپل ساتل شوي لینکونه دلته ومومئ':'لینک‌های ذخیره‌شده خود را اینجا ببینید','د خپلې خوښې موضوع وټاکئ':'دسته‌بندی دلخواه را انتخاب کنید','تر اوسه لینک نشته':'هنوز لینکی وجود ندارد','لینک زیات کړه':'افزودن لینک','نوی لینک زیاتول':'افزودن لینک جدید','د لینک نوم':'نام لینک','URL یا ویب‌پته':'نشانی وب','لنډه پېژندنه':'توضیح کوتاه','کټګوري':'دسته‌بندی','لینک ثبت کړه':'ثبت لینک','مهرباني وکړئ نوم او سمه ویب‌پته ولیکئ.':'لطفاً نام و نشانی معتبر وارد کنید.','لینک خلاص کړه':'بازکردن لینک','د اپ بڼه او نور انتخابونه تنظیم کړئ':'ظاهر و گزینه‌های برنامه را تنظیم کنید','ستاسو اپ، ستاسو خوښه':'برنامه مطابق سلیقه شما','تنظیمات په خپله خوښه بدل کړئ':'تنظیمات دلخواه خود را تغییر دهید','بڼه او نمایش':'ظاهر و نمایش','تیاره بڼه':'حالت تاریک','تیاره بڼه فعاله ده':'حالت تاریک فعال است','روښانه بڼه فعاله ده':'حالت روشن فعال است','د اپ رنګ':'رنگ برنامه','ارغواني اصلي رنګ':'رنگ اصلی بنفش','عمومي':'عمومی','ژبه':'زبان','پښتو':'پشتو','دري':'دری','انګلیسي':'انگلیسی','خبرتیاوې':'اعلان‌ها','د خبرتیاوو تنظیمات':'تنظیمات اعلان‌ها','د اپ په اړه':'درباره برنامه','رنګونه وټاکئ':'انتخاب رنگ','ژبه وټاکئ':'انتخاب زبان','ستاسو د خوښې رنګ':'رنگ دلخواه شما','ستاسو ګټور لینکونه په یوه ځای کې.':'لینک‌های مفید شما در یک‌جا.','اوس مهال د اپ ژبه پښتو ده.':'زبان فعلی برنامه پشتو است.','د رنګونو نور انتخابونه به په راتلونکې نسخه کې اضافه شي.':'گزینه‌های رنگی بیشتر در نسخه آینده اضافه می‌شود.','خبرتیاوې به د خدمت له نښلولو وروسته فعالې شي.':'اعلان‌ها پس از اتصال سرویس فعال می‌شوند.'
    };
    return language == 'en' ? (en[value] ?? value) : language == 'fa' ? (fa[value] ?? value) : value;
  }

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
    return Directionality(textDirection: language == 'en' ? TextDirection.ltr : TextDirection.rtl, child: Scaffold(
      body: SafeArea(child: AnimatedSwitcher(duration: const Duration(milliseconds: 250), child: pages[page])),
      floatingActionButton: page < 2 ? FloatingActionButton.extended(
        backgroundColor: seedColor, foregroundColor: Colors.white,
        onPressed: _add, icon: const Icon(Icons.add_link_rounded), label: Text(_tx('لینک زیات کړه')),
      ) : null,
      bottomNavigationBar: _nav(),
    ));
  }

  Widget _home() => CustomScrollView(key: const ValueKey('home'), slivers: [
    SliverToBoxAdapter(child: _header()),
    SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(20, 5, 20, 16), child: TextField(
      controller: search, onChanged: (v) => setState(() => query = v),
      decoration: InputDecoration(hintText: _tx('د خپلې خوښې لینک ولټوه...'), prefixIcon: Icon(Icons.search_rounded, color: seedColor),
        suffixIcon: IconButton(onPressed: () { search.clear(); setState(() => query = ''); }, icon: const Icon(Icons.close_rounded))),
    ))),
    SliverToBoxAdapter(child: _hero()),
    SliverToBoxAdapter(child: _heading(_tx('کټګورۍ'), _tx('ټولې وګوره'), () => setState(() => page = 1))),
    SliverToBoxAdapter(child: _categoryStrip()),
    SliverToBoxAdapter(child: _heading(_tx('مشهور لینکونه'), _tx('ټول لینکونه'), () => setState(() { category = 'ټول'; query = ''; search.clear(); }))),
    _grid(visible),
    const SliverToBoxAdapter(child: SizedBox(height: 90)),
  ]);

  Widget _header() => Padding(padding: const EdgeInsets.fromLTRB(20, 17, 20, 12), child: Row(children: [
    Container(width: 49, height: 49, decoration: BoxDecoration(gradient: LinearGradient(colors: [seedColor, Color.lerp(seedColor, Colors.white, .42)!]), borderRadius: BorderRadius.circular(17), boxShadow: [BoxShadow(color: seedColor.withOpacity(.22), blurRadius: 15, offset: const Offset(0, 7))]), child: const Icon(Icons.link_rounded, color: Colors.white, size: 28)),
    const SizedBox(width: 12),
    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(_tx('سلامونه! 👋'), style: const TextStyle(fontSize: 12, color: Colors.grey)),
      Text(_tx('د لینکونو اپ'), style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w900)),
    ])),
    IconButton.filledTonal(onPressed: () => widget.onDark(!widget.dark), icon: Icon(widget.dark ? Icons.light_mode_rounded : Icons.dark_mode_rounded)),
    const SizedBox(width: 4),
  ]));

  Widget _hero() => Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: Container(
    padding: const EdgeInsets.all(22),
    decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topRight, end: Alignment.bottomLeft, colors: [Color.lerp(seedColor, Colors.black, .22)!, seedColor, Color.lerp(seedColor, Colors.white, .30)!]), borderRadius: BorderRadius.circular(28), boxShadow: [BoxShadow(color: seedColor.withOpacity(.24), blurRadius: 22, offset: const Offset(0, 11))]),
    child: Stack(children: [
      Positioned(left: -8, top: -12, child: Icon(Icons.auto_awesome_rounded, size: 105, color: Colors.white.withOpacity(.14))),
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6), decoration: BoxDecoration(color: Colors.white.withOpacity(.17), borderRadius: BorderRadius.circular(30)), child: Text(_tx('ستاسو ډیجیټلي نړۍ'), style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700))),
        const SizedBox(height: 14),
        const Text('ټول ګټور لینکونه،\nپه یوه ځای کې!', style: TextStyle(color: Colors.white, fontSize: 25, height: 1.5, fontWeight: FontWeight.w900)),
        const SizedBox(height: 8),
        Text(_tx('د زده کړې، ډیزاین او کار لپاره غوره ویب‌پاڼې ومومئ.'), style: TextStyle(color: Colors.white.withOpacity(.86), fontSize: 12, height: 1.8)),
        const SizedBox(height: 16),
        FilledButton.tonal(onPressed: () => setState(() => page = 1), style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: seedColor), child: Text(_tx('لینکونه وپلټئ'))),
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
        child: Container(width: 91, decoration: BoxDecoration(color: Theme.of(context).cardColor, borderRadius: BorderRadius.circular(20), border: Border.all(color: seedColor.withOpacity(.14))),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Container(width: 43, height: 43, decoration: BoxDecoration(color: seedColor.withOpacity(.13), borderRadius: BorderRadius.circular(14)), child: Icon(c.$2, color: seedColor, size: 23)),
            const SizedBox(height: 7), Text(_tx(c.$1), style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 11)),
          ])));
    },
  ));

  Widget _grid(List<AppLink> data) {
    if (data.isEmpty) return SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.all(35), child: Center(child: Text(_tx('تر اوسه لینک نشته')))));
    return SliverPadding(padding: const EdgeInsets.symmetric(horizontal: 20), sliver: SliverGrid(
      delegate: SliverChildBuilderDelegate((_, i) => _card(data[i]), childCount: data.length),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: .92),
    ));
  }

  Widget _card(AppLink item) => InkWell(borderRadius: BorderRadius.circular(22), onTap: () => _details(item),
    child: Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: Theme.of(context).cardColor, borderRadius: BorderRadius.circular(22), boxShadow: [BoxShadow(color: Colors.black.withOpacity(widget.dark ? .08 : .035), blurRadius: 14, offset: const Offset(0, 5))]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(width: 44, height: 44, decoration: BoxDecoration(color: seedColor.withOpacity(.13), borderRadius: BorderRadius.circular(15)), child: Icon(item.icon, color: seedColor, size: 24)),
          const Spacer(),
          IconButton(visualDensity: VisualDensity.compact, onPressed: () => setState(() => item.favorite = !item.favorite), icon: Icon(item.favorite ? Icons.favorite_rounded : Icons.favorite_border_rounded, color: item.favorite ? Colors.redAccent : Theme.of(context).hintColor, size: 20)),
        ]),
        const SizedBox(height: 6),
        Text(item.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900)),
        const SizedBox(height: 5),
        Expanded(child: Text(item.desc, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 10.5, height: 1.6, color: Theme.of(context).hintColor))),
        Row(children: [Text(_tx(item.category), style: TextStyle(fontSize: 10, color: seedColor, fontWeight: FontWeight.w800)), const Spacer(), Icon(Icons.arrow_outward_rounded, size: 16, color: seedColor)]),
      ])));

  Widget _categories() => CustomScrollView(key: const ValueKey('cats'), slivers: [
    SliverToBoxAdapter(child: _pageTitle(_tx('کټګورۍ'), _tx('د خپلې خوښې موضوع وټاکئ'))),
    SliverPadding(padding: const EdgeInsets.all(20), sliver: SliverGrid(
      delegate: SliverChildBuilderDelegate((_, i) {
        final c = cats[i];
        return InkWell(borderRadius: BorderRadius.circular(23), onTap: () => setState(() => category = category == c.$1 ? 'ټول' : c.$1),
          child: Container(decoration: BoxDecoration(color: Theme.of(context).cardColor, borderRadius: BorderRadius.circular(23), border: Border.all(color: category == c.$1 ? seedColor : seedColor.withOpacity(.12))),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Container(width: 62, height: 62, decoration: BoxDecoration(color: c.$3.withOpacity(.13), borderRadius: BorderRadius.circular(20)), child: Icon(c.$2, color: seedColor, size: 31)),
              const SizedBox(height: 12), Text(_tx(c.$1), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
              Text(_tx('لینکونه وپلټئ'), style: TextStyle(fontSize: 11, color: Theme.of(context).hintColor)),
            ])));
      }, childCount: cats.length),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 13, mainAxisSpacing: 13, childAspectRatio: 1.12),
    )),
    SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5), child: Text('${_tx('د')} ${_tx(category)} ${_tx('لینکونه')}', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900)))),
    _grid(visible), const SliverToBoxAdapter(child: SizedBox(height: 90)),
  ]);

  Widget _favorites() => CustomScrollView(key: const ValueKey('fav'), slivers: [
    SliverToBoxAdapter(child: _pageTitle(_tx('زما خوښې'), _tx('خپل ساتل شوي لینکونه دلته ومومئ'))),
    _grid(visible), const SliverToBoxAdapter(child: SizedBox(height: 90)),
  ]);

  Widget _settings() => ListView(
    key: const ValueKey('settings'),
    padding: const EdgeInsets.fromLTRB(20, 25, 20, 30),
    children: [
      _pageTitle(_tx('تنظیمات'), _tx('د اپ بڼه او نور انتخابونه تنظیم کړئ')),
      Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [Color(0xFF5142B8), Color(0xFF9285EF)],
          ),
          borderRadius: BorderRadius.circular(25),
          boxShadow: [BoxShadow(color: seedColor.withOpacity(.20), blurRadius: 18, offset: const Offset(0, 8))],
        ),
        child: Row(children: [
          Container(
            width: 52, height: 52,
            decoration: BoxDecoration(color: Colors.white.withOpacity(.18), borderRadius: BorderRadius.circular(17)),
            child: const Icon(Icons.tune_rounded, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 13),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(_tx('ستاسو اپ، ستاسو خوښه'), style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 16)),
            SizedBox(height: 4),
            Text(_tx('تنظیمات په خپله خوښه بدل کړئ'), style: TextStyle(color: Colors.white70, fontSize: 11)),
          ])),
        ]),
      ),
      const SizedBox(height: 24),
      Padding(
        padding: const EdgeInsets.only(bottom: 10, right: 4),
        child: Text(_tx('بڼه او نمایش'), style: TextStyle(fontSize: 15, fontWeight: FontWeight.w900)),
      ),
      _setting(
        Icons.dark_mode_rounded,
        _tx('تیاره بڼه'),
        _tx(widget.dark ? 'تیاره بڼه فعاله ده' : 'روښانه بڼه فعاله ده'),
        () => widget.onDark(!widget.dark),
        trailing: Switch(value: widget.dark, onChanged: widget.onDark),
      ),
      _setting(
        Icons.palette_outlined,
        _tx('د اپ رنګ'),
        _tx('ارغواني اصلي رنګ'),
        () => _chooseColor(),
      ),
      const SizedBox(height: 15),
      Padding(
        padding: const EdgeInsets.only(bottom: 10, right: 4),
        child: Text(_tx('عمومي'), style: TextStyle(fontSize: 15, fontWeight: FontWeight.w900)),
      ),
      _setting(
        Icons.language_rounded,
        _tx('ژبه'),
        _tx(language == 'ps' ? 'پښتو' : language == 'fa' ? 'دري' : 'انګلیسي'),
        () => _chooseLanguage(),
      ),
      _setting(
        Icons.notifications_none_rounded,
        _tx('خبرتیاوې'),
        _tx('د خبرتیاوو تنظیمات'),
        () => _snack('خبرتیاوې به د خدمت له نښلولو وروسته فعالې شي.'),
      ),
      _setting(
        Icons.info_outline_rounded,
        _tx('د اپ په اړه'),
        'د لینکونو اپ • نسخه 1.0',
        () => showAboutDialog(
          context: context,
          applicationName: 'د لینکونو اپ',
          applicationVersion: '1.0',
          applicationLegalese: 'ستاسو ګټور لینکونه په یوه ځای کې.',
        ),
      ),
      const SizedBox(height: 12),
      Center(child: Text(_tx('د لینکونو اپ'), style: TextStyle(color: Theme.of(context).hintColor, fontSize: 11))),
    ],
  );

  Widget _pageTitle(String title, String subtitle) => Padding(padding: const EdgeInsets.fromLTRB(20, 25, 20, 18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(title, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
    const SizedBox(height: 5), Text(subtitle, style: TextStyle(fontSize: 12, color: Theme.of(context).hintColor)),
  ]));

  Widget _setting(IconData icon, String title, String sub, VoidCallback onTap, {Widget? trailing}) => Card(elevation: 0, margin: const EdgeInsets.only(bottom: 11), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    child: ListTile(onTap: onTap, leading: Container(width: 43, height: 43, decoration: BoxDecoration(color: seedColor.withOpacity(.1), borderRadius: BorderRadius.circular(14)), child: Icon(icon, color: seedColor)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)), subtitle: Text(sub, style: const TextStyle(fontSize: 11)), trailing: trailing ?? const Icon(Icons.chevron_left_rounded)));

  Widget _nav() {
    const labels = ['کور', 'کټګورۍ', 'خوښ شوي', 'تنظیمات'];
    const icons = [Icons.home_rounded, Icons.grid_view_rounded, Icons.favorite_rounded, Icons.settings_rounded];
    return Container(decoration: BoxDecoration(color: Theme.of(context).cardColor, borderRadius: const BorderRadius.vertical(top: Radius.circular(25)), boxShadow: [BoxShadow(color: Colors.black.withOpacity(.06), blurRadius: 20, offset: const Offset(0, -5))]),
      child: SafeArea(top: false, child: Padding(padding: const EdgeInsets.fromLTRB(10, 9, 10, 7), child: Row(children: List.generate(4, (i) {
        final active = page == i;
        return Expanded(child: InkWell(borderRadius: BorderRadius.circular(18), onTap: () => setState(() { page = i; if (i != 1) category = 'ټول'; }),
          child: AnimatedContainer(duration: const Duration(milliseconds: 220), padding: const EdgeInsets.symmetric(vertical: 8), decoration: BoxDecoration(color: active ? seedColor.withOpacity(.11) : Colors.transparent, borderRadius: BorderRadius.circular(18)),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Icon(icons[i], color: active ? seedColor : Theme.of(context).hintColor, size: 22), const SizedBox(height: 3),
              Text(_tx(labels[i]), style: TextStyle(fontSize: 10, fontWeight: active ? FontWeight.w900 : FontWeight.w600, color: active ? seedColor : Theme.of(context).hintColor)),
            ]))));
      })))));
  }

  void _chooseColor() {
    const colors = <Color>[Color(0xFF6856D9), Color(0xFF087F8C), Color(0xFF16845B), Color(0xFFCA6B25), Color(0xFFCC4778), Color(0xFF3478C8), Color(0xFF555B6E), Color(0xFF8A5A9E)];
    showModalBottomSheet(context: context, backgroundColor: Colors.transparent, builder: (ctx) => Directionality(
      textDirection: language == 'en' ? TextDirection.ltr : TextDirection.rtl,
      child: Container(padding: const EdgeInsets.all(22), decoration: BoxDecoration(color: Theme.of(context).cardColor, borderRadius: const BorderRadius.vertical(top: Radius.circular(28))),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(_tx('رنګونه وټاکئ'), style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w900)),
          const SizedBox(height: 18),
          Wrap(spacing: 15, runSpacing: 15, children: colors.map((c) => InkWell(onTap: () { widget.onSeedColor(c); Navigator.pop(ctx); }, borderRadius: BorderRadius.circular(30),
            child: Container(width: 48, height: 48, decoration: BoxDecoration(color: c, shape: BoxShape.circle, border: Border.all(color: seedColor == c ? Theme.of(context).colorScheme.onSurface : Colors.transparent, width: 3)),
              child: seedColor == c ? const Icon(Icons.check_rounded, color: Colors.white) : null))).toList()),
          const SizedBox(height: 12),
        ]),
      ),
    ));
  }

  void _chooseLanguage() {
    final choices = <String, String>{'ps':'پښتو','fa':'دري','en':'English'};
    showModalBottomSheet(context: context, backgroundColor: Colors.transparent, builder: (ctx) => Directionality(
      textDirection: language == 'en' ? TextDirection.ltr : TextDirection.rtl,
      child: Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: Theme.of(context).cardColor, borderRadius: const BorderRadius.vertical(top: Radius.circular(28))),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Align(alignment: AlignmentDirectional.centerStart, child: Text(_tx('ژبه وټاکئ'), style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w900))),
          const SizedBox(height: 12),
          ...choices.entries.map((e) => ListTile(
            leading: Icon(Icons.translate_rounded, color: seedColor),
            title: Text(e.value, style: const TextStyle(fontWeight: FontWeight.w800)),
            trailing: language == e.key ? Icon(Icons.check_circle_rounded, color: seedColor) : null,
            onTap: () { widget.onLanguage(e.key); Navigator.pop(ctx); },
          )),
        ]),
      ),
    ));
  }

  void _details(AppLink item) {
    showModalBottomSheet(context: context, isScrollControlled: true, backgroundColor: Colors.transparent,
      builder: (ctx) => Directionality(textDirection: language == 'en' ? TextDirection.ltr : TextDirection.rtl, child: Container(padding: const EdgeInsets.fromLTRB(22, 12, 22, 28),
        decoration: BoxDecoration(color: Theme.of(context).cardColor, borderRadius: const BorderRadius.vertical(top: Radius.circular(30))),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Center(child: Container(width: 42, height: 4, decoration: BoxDecoration(color: Colors.grey.withOpacity(.35), borderRadius: BorderRadius.circular(10)))),
          const SizedBox(height: 22),
          Row(children: [Container(width: 58, height: 58, decoration: BoxDecoration(color: item.color.withOpacity(.13), borderRadius: BorderRadius.circular(18)), child: Icon(item.icon, color: seedColor, size: 30)),
            const SizedBox(width: 14), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(item.name, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w900)), Text(_tx(item.category), style: TextStyle(color: seedColor, fontWeight: FontWeight.w700, fontSize: 12))]))]),
          const SizedBox(height: 18), Text(_tx(item.desc), style: TextStyle(height: 1.8, color: Theme.of(context).hintColor)),
          const SizedBox(height: 12), Container(width: double.infinity, padding: const EdgeInsets.all(13), decoration: BoxDecoration(color: seedColor.withOpacity(.08), borderRadius: BorderRadius.circular(14)), child: Text(item.url, textDirection: TextDirection.ltr, style: const TextStyle(fontSize: 12))),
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
      builder: (sheet) => StatefulBuilder(builder: (ctx, update) => Directionality(textDirection: language == 'en' ? TextDirection.ltr : TextDirection.rtl,
        child: Padding(padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
          child: Container(padding: const EdgeInsets.fromLTRB(20, 14, 20, 25), decoration: BoxDecoration(color: Theme.of(context).cardColor, borderRadius: const BorderRadius.vertical(top: Radius.circular(28))),
            child: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, children: [
              Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey.withOpacity(.4), borderRadius: BorderRadius.circular(8))),
              const SizedBox(height: 18), Text(_tx('نوی لینک زیاتول'), style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900)), const SizedBox(height: 18),
              TextField(controller: name, decoration: InputDecoration(labelText: _tx('د لینک نوم'))),
              const SizedBox(height: 10), TextField(controller: url, textDirection: TextDirection.ltr, decoration: InputDecoration(labelText: _tx('URL یا ویب‌پته'))),
              const SizedBox(height: 10), TextField(controller: desc, maxLines: 2, decoration: InputDecoration(labelText: _tx('لنډه پېژندنه'))),
              const SizedBox(height: 10), DropdownButtonFormField<String>(value: cat, decoration: InputDecoration(labelText: _tx('کټګوري')), items: cats.map((c) => DropdownMenuItem(value: c.$1, child: Text(_tx(c.$1)))).toList(), onChanged: (v) { if (v != null) update(() => cat = v); }),
              const SizedBox(height: 18), SizedBox(width: double.infinity, child: FilledButton.icon(onPressed: () {
                final parsed = Uri.tryParse(url.text.trim());
                if (name.text.trim().isEmpty || parsed == null || !parsed.hasScheme || !['http', 'https'].contains(parsed.scheme)) { _snack(_tx('مهرباني وکړئ نوم او سمه ویب‌پته ولیکئ.')); return; }
                setState(() => items.insert(0, AppLink(name.text.trim(), desc.text.trim(), url.text.trim(), cat, Icons.link_rounded, seedColor)));
                Navigator.pop(sheet);
              }, icon: const Icon(Icons.add_link_rounded), label: Text(_tx('لینک ثبت کړه')))),
            ])))))));
  }

  void _snack(String value) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(value)));
}
