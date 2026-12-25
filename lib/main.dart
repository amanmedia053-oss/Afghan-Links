import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

void main() => runApp(const AfghanLinksApp());

const purple = Color(0xFF6856D9);
const bg = Color(0xFFF5F6FC);

TextTheme _vazirmatnTextTheme(TextTheme t) => t.copyWith(
  displayLarge: t.displayLarge?.copyWith(fontFamily: 'Vazirmatn', package: 'popular_fonts_icons'),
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
  AppLink(this.name, this.desc, this.url, this.category, this.icon, this.color, {this.favorite = false, this.topic = 'نور', this.linkType = '', this.info = ''});
  final String name, desc, url, category, topic, linkType, info;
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
  bool showSplash = true;
  Timer? splashTimer;

  @override
  void initState() {
    super.initState();
    splashTimer = Timer(const Duration(milliseconds: 2600), () {
      if (mounted) setState(() => showSplash = false);
    });
  }

  @override
  void dispose() {
    splashTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Afghan Links',
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: selectedColor, brightness: dark ? Brightness.dark : Brightness.light),
      scaffoldBackgroundColor: dark ? const Color(0xFF111729) : bg,
      textTheme: _vazirmatnTextTheme(ThemeData(brightness: dark ? Brightness.dark : Brightness.light).textTheme),
      primaryTextTheme: _vazirmatnTextTheme(ThemeData(brightness: dark ? Brightness.dark : Brightness.light).primaryTextTheme),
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
    home: showSplash ? AnimatedLinksSplash(seedColor: selectedColor, dark: dark) : LinksShell(dark: dark, onDark: (v) => setState(() => dark = v), seedColor: selectedColor, onSeedColor: (v) => setState(() => selectedColor = v), language: language, onLanguage: (v) => setState(() => language = v)),
  );
}

class AnimatedLinksSplash extends StatefulWidget {
  const AnimatedLinksSplash({super.key, required this.seedColor, required this.dark});
  final Color seedColor;
  final bool dark;

  @override
  State<AnimatedLinksSplash> createState() => _AnimatedLinksSplashState();
}

class _AnimatedLinksSplashState extends State<AnimatedLinksSplash>
    with SingleTickerProviderStateMixin {
  late final AnimationController motion = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 9),
  )..repeat();

  final List<({IconData icon, double x, double y, double size, double phase, double drift})> marks = [
    (icon: Icons.send_rounded, x: .12, y: .13, size: 34, phase: .2, drift: 15),
    (icon: Icons.chat_rounded, x: .78, y: .12, size: 31, phase: 1.1, drift: 12),
    (icon: Icons.play_circle_fill_rounded, x: .88, y: .30, size: 36, phase: 2.0, drift: 17),
    (icon: Icons.camera_alt_rounded, x: .10, y: .38, size: 32, phase: 2.8, drift: 13),
    (icon: Icons.facebook_rounded, x: .82, y: .52, size: 29, phase: 3.5, drift: 16),
    (icon: Icons.music_note_rounded, x: .16, y: .66, size: 35, phase: 4.2, drift: 14),
    (icon: Icons.link_rounded, x: .70, y: .76, size: 33, phase: 5.0, drift: 18),
    (icon: Icons.school_rounded, x: .42, y: .10, size: 25, phase: 5.8, drift: 11),
    (icon: Icons.work_outline_rounded, x: .48, y: .87, size: 27, phase: .8, drift: 14),
    (icon: Icons.photo_camera_rounded, x: .91, y: .68, size: 26, phase: 1.7, drift: 12),
    (icon: Icons.music_note_rounded, x: .04, y: .84, size: 25, phase: 2.6, drift: 15),
    (icon: Icons.travel_explore_rounded, x: .57, y: .25, size: 23, phase: 3.4, drift: 10),
    (icon: Icons.auto_awesome_rounded, x: .29, y: .25, size: 22, phase: 4.4, drift: 12),
    (icon: Icons.language_rounded, x: .32, y: .76, size: 26, phase: 5.4, drift: 16),
    (icon: Icons.favorite_rounded, x: .94, y: .89, size: 22, phase: 6.1, drift: 10),
    (icon: Icons.grid_view_rounded, x: .03, y: .53, size: 24, phase: 1.4, drift: 13),
  ];

  @override
  void dispose() {
    motion.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final base = widget.seedColor;
    final background = widget.dark
        ? Color.lerp(base, const Color(0xFF090D19), .78)!
        : Color.lerp(base, Colors.white, .91)!;
    final foreground = widget.dark ? Colors.white : Color.lerp(base, Colors.black, .18)!;

    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 450),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.lerp(background, base, widget.dark ? .30 : .12)!,
              background,
              Color.lerp(background, base, widget.dark ? .20 : .18)!,
            ],
          ),
        ),
        child: LayoutBuilder(builder: (context, box) {
          return Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              Positioned(
                width: box.maxWidth * .82,
                height: box.maxWidth * .82,
                left: -box.maxWidth * .30,
                top: box.maxHeight * .12,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: base.withOpacity(widget.dark ? .15 : .10),
                  ),
                ),
              ),
              Positioned(
                width: box.maxWidth * .9,
                height: box.maxWidth * .9,
                right: -box.maxWidth * .36,
                bottom: box.maxHeight * .04,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: base.withOpacity(widget.dark ? .17 : .12),
                  ),
                ),
              ),
              ...marks.asMap().entries.map((entry) {
                final mark = entry.value;
                return AnimatedBuilder(
                  animation: motion,
                  builder: (context, child) {
                    final t = motion.value * math.pi * 2 + mark.phase;
                    final dx = math.sin(t) * mark.drift;
                    final dy = math.cos(t * .82) * mark.drift * .78;
                    final rotation = math.sin(t * .55) * .20;
                    return Positioned(
                      left: box.maxWidth * mark.x - mark.size / 2 + dx,
                      top: box.maxHeight * mark.y - mark.size / 2 + dy,
                      child: Transform.rotate(
                        angle: rotation,
                        child: Opacity(
                          opacity: .13 + (math.sin(t) + 1) * .09,
                          child: child,
                        ),
                      ),
                    );
                  },
                  child: Icon(mark.icon, size: mark.size, color: foreground),
                );
              }),
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 104,
                      height: 104,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(32),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [base, Color.lerp(base, Colors.white, .36)!],
                        ),
                        border: Border.all(color: Colors.white.withOpacity(.42), width: 1.4),
                        boxShadow: [
                          BoxShadow(color: base.withOpacity(.30), blurRadius: 38, spreadRadius: 3, offset: const Offset(0, 14)),
                        ],
                      ),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Positioned(
                            width: 76, height: 76,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white.withOpacity(.20), width: 1.2),
                              ),
                            ),
                          ),
                          Transform.rotate(
                            angle: -.55,
                            child: const Icon(Icons.link_rounded, color: Colors.white, size: 59),
                          ),
                          const Positioned(
                            top: 15, right: 17,
                            child: Icon(Icons.auto_awesome_rounded, color: Colors.white, size: 19),
                          ),
                          Positioned(
                            bottom: 15, left: 17,
                            child: Icon(Icons.circle, color: Colors.white.withOpacity(.75), size: 7),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 25),
                    Text(
                      'Afghan Links',
                      style: TextStyle(
                        color: foreground,
                        fontSize: 29,
                        fontWeight: FontWeight.w900,
                        letterSpacing: .4,
                      ),
                    ),
                    const SizedBox(height: 9),
                    Text(
                      'ټول ګټور لینکونه، په یوه ځای کې',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: foreground.withOpacity(.72),
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 34),
                    SizedBox(
                      width: 34,
                      height: 34,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        valueColor: AlwaysStoppedAnimation<Color>(base),
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                bottom: 30,
                left: 0,
                right: 0,
                child: Text(
                  'DISCOVER • CONNECT • EXPLORE',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: foreground.withOpacity(.42),
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 2.1,
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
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

class _LinksShellState extends State<LinksShell> with SingleTickerProviderStateMixin {
  late final AnimationController _toolbarGlow = AnimationController(vsync: this, duration: const Duration(seconds: 7))..repeat();
  String get language => widget.language;
  Color get seedColor => widget.seedColor;
  int page = 0;
  String category = 'ټول';
  String selectedTopic = 'ټولې موضوعګانې';
  String query = '';
  final search = TextEditingController();
  final cats = const [
    ('ټیلیګرام لینکونه', Icons.send_rounded, Color(0xFF229ED9)),
    ('واټساپ لینکونه', Icons.chat_rounded, Color(0xFF25D366)),
    ('فېسبوک لینکونه', Icons.facebook_rounded, Color(0xFF1877F2)),
    ('انسټاګرام لینکونه', Icons.camera_alt_rounded, Color(0xFFE4405F)),
    ('یوټیوب لینکونه', Icons.play_circle_fill_rounded, Color(0xFFFF0033)),
    ('ټیک ټاک لینکونه', Icons.music_note_rounded, Color(0xFF252525)),
    ('نور لینکونه', Icons.apps_rounded, Color(0xFF8B70E8)),
  ];
  final topics = const ['تعليمي', 'ورزشي', 'تفريحي', 'ټکنالوژي', 'خبرونه', 'روغتيا', 'کاروبار', 'ديني', 'هنر او کلتور', 'سفر او ګرځندوی', 'ټولنيزې اړيکې', 'موسيقي', 'لوبې', 'نور'];
  late final items = <AppLink>[
    AppLink('Telegram', 'د پیغامونو، چینلونو او ګروپونو لپاره.', 'https://telegram.org', 'ټیلیګرام لینکونه', Icons.send_rounded, const Color(0xFF229ED9), favorite: true, topic: 'تعليمي'),
    AppLink('WhatsApp', 'د پیغامونو، غږیزو او ویډیويي اړیکو لپاره.', 'https://www.whatsapp.com', 'واټساپ لینکونه', Icons.chat_rounded, const Color(0xFF25D366), favorite: true, topic: 'ټولنيزې اړيکې'),
    AppLink('Facebook', 'له ملګرو سره اړیکې، پاڼې او ډلې.', 'https://www.facebook.com', 'فېسبوک لینکونه', Icons.facebook_rounded, const Color(0xFF1877F2), topic: 'ټولنيزې اړيکې'),
    AppLink('Instagram', 'انځورونه، کیسې او لنډې ویډیوګانې شریکې کړئ.', 'https://www.instagram.com', 'انسټاګرام لینکونه', Icons.camera_alt_rounded, const Color(0xFFE4405F), topic: 'هنر او کلتور'),
    AppLink('YouTube', 'ویډیوګانې وګورئ او خپل چینل جوړ کړئ.', 'https://www.youtube.com', 'یوټیوب لینکونه', Icons.play_circle_fill_rounded, const Color(0xFFFF0033), topic: 'تفريحي'),
    AppLink('TikTok', 'لنډې ویډیوګانې وګورئ او شریکې یې کړئ.', 'https://www.tiktok.com', 'ټیک ټاک لینکونه', Icons.music_note_rounded, const Color(0xFF252525), topic: 'تفريحي'),
    AppLink('Canva', 'د پوسټر، لوګو او ښکلو ډیزاینونو جوړولو وسیله.', 'https://www.canva.com', 'نور لینکونه', Icons.brush_rounded, const Color(0xFF826DE0), favorite: true, topic: 'هنر او کلتور'),
    AppLink('Pexels', 'وړیا عکسونه او ویډیوګانې په لوړ کیفیت.', 'https://www.pexels.com', 'نور لینکونه', Icons.photo_library_rounded, const Color(0xFF20B99D), topic: 'هنر او کلتور'),
    AppLink('Google Fonts', 'د پروژو لپاره ښکلي او وړیا فونټونه.', 'https://fonts.google.com', 'نور لینکونه', Icons.font_download_rounded, const Color(0xFF4E9CEB), favorite: true, topic: 'ټکنالوژي'),
    AppLink('ChatGPT', 'د لیکلو، زده کړې او نظریاتو لپاره هوښیار مرستیال.', 'https://chatgpt.com', 'نور لینکونه', Icons.auto_awesome_rounded, const Color(0xFF21A88F), topic: 'تعليمي'),
    AppLink('CapCut', 'د ویډیو ایډیټ او ښکلو اغېزو وسیله.', 'https://www.capcut.com', 'نور لینکونه', Icons.movie_creation_rounded, const Color(0xFFFF6B72), topic: 'هنر او کلتور'),
    AppLink('Fiverr', 'د ډیجیټلي خدمتونو او فریلانس کارونو بازار.', 'https://www.fiverr.com', 'نور لینکونه', Icons.work_outline_rounded, const Color(0xFFDB6FB1), topic: 'کاروبار'),
  ];

  String _tx(String value) {
    const en = <String, String>{
      'سلامونه! 👋':'Hello! 👋','Afghan Links':'Afghan Links','ستاسو ډیجیټلي نړۍ':'Your digital world','ټول ګټور لینکونه،\\nپه یوه ځای کې!':'Useful links,\\nall in one place!','د زده کړې، ډیزاین او کار لپاره غوره ویب‌پاڼې ومومئ.':'Discover useful websites for learning, design and work.','لینکونه وپلټئ':'Explore links','کټګورۍ':'Categories','موضوعات':'Topics','ټولې موضوعګانې':'All topics','ټولې وګوره':'View all','مشهور لینکونه':'Popular links','ټول لینکونه':'All links','د خپلې خوښې لینک ولټوه...':'Search links...','ټیلیګرام لینکونه':'Telegram Links','واټساپ لینکونه':'WhatsApp Links','فېسبوک لینکونه':'Facebook Links','انسټاګرام لینکونه':'Instagram Links','یوټیوب لینکونه':'YouTube Links','ټیک ټاک لینکونه':'TikTok Links','نور لینکونه':'Other Links','ټول':'All','کور':'Home','خوښ شوي':'Favorites','تنظیمات':'Settings','زما خوښې':'My favorites','خپل ساتل شوي لینکونه دلته ومومئ':'Find your saved links here','د خپلې خوښې موضوع وټاکئ':'Choose a category','تر اوسه لینک نشته':'No links yet','لینک زیات کړه':'Add link','نوی لینک زیاتول':'Add a new link','د لینک نوم':'Link title','URL یا ویب‌پته':'URL or website address','لنډه پېژندنه':'Short description','کټګوري':'Category','د پلېټفارم کټګوري':'Platform category','د فیسبوک ډول':'Facebook type','د ټیلیګرام ډول':'Telegram type','د واټساپ ډول':'WhatsApp type','د یوټیوب ډول':'YouTube type','د لینک په اړه معلومات':'About this link','لږ تر لږه ۳۰ کرکټرونه ولیکئ':'Enter at least 30 characters','د لینک په اړه معلومات باید لږ تر لږه ۳۰ کرکټرونه وي.':'Link information must be at least 30 characters.','چینل':'Channel','ګروپ':'Group','کمونيټي':'Community','ربات':'Bot','فېسبوک پاڼه':'Facebook Page','فېسبوک ایډي':'Facebook ID','د لینک موضوع':'Link topic','تعليمي':'Educational','ورزشي':'Sports','تفريحي':'Entertainment','ټکنالوژي':'Technology','خبرونه':'News','روغتيا':'Health','کاروبار':'Business','ديني':'Religious','هنر او کلتور':'Arts & culture','سفر او ګرځندوی':'Travel & tourism','ټولنيزې اړيکې':'Social','موسيقي':'Music','لوبې':'Gaming','لینک ثبت کړه':'Save link','مهرباني وکړئ نوم او سمه ویب‌پته ولیکئ.':'Please enter a title and a valid web address.','لینک خلاص کړه':'Open link','د اپ بڼه او نور انتخابونه تنظیم کړئ':'Customize the app appearance and options','ستاسو اپ، ستاسو خوښه':'Your app, your choice','تنظیمات په خپله خوښه بدل کړئ':'Customize your preferences','بڼه او نمایش':'Appearance','تیاره بڼه':'Dark mode','تیاره بڼه فعاله ده':'Dark mode is on','روښانه بڼه فعاله ده':'Light mode is on','د اپ رنګ':'App color','ارغواني اصلي رنګ':'Purple theme color','عمومي':'General','ژبه':'Language','پښتو':'Pashto','دري':'Dari','انګلیسي':'English','خبرتیاوې':'Notifications','د خبرتیاوو تنظیمات':'Notification settings','د اپ په اړه':'About app','نسخه':'Version','رنګونه وټاکئ':'Choose a color','ژبه وټاکئ':'Choose language','بدلون':'Change','ستاسو د خوښې رنګ':'Your selected color','لینکونه':'Links','ستاسو ګټور لینکونه په یوه ځای کې.':'Your useful links in one place.','اوس مهال د اپ ژبه پښتو ده.':'The app language is currently Pashto.','خبرتیاوې به د خدمت له نښلولو وروسته فعالې شي.':'Notifications will be enabled after connecting a notification service.',
    };
    const fa = <String, String>{
      'سلامونه! 👋':'سلام! 👋','Afghan Links':'اپلیکیشن لینک‌ها','ستاسو ډیجیټلي نړۍ':'دنیای دیجیتال شما','ټول ګټور لینکونه،\\nپه یوه ځای کې!':'تمام لینک‌های مفید،\\nدر یک‌جا!','د زده کړې، ډیزاین او کار لپاره غوره ویب‌پاڼې ومومئ.':'بهترین وب‌سایت‌ها برای آموزش، طراحی و کار را بیابید.','لینکونه وپلټئ':'جستجوی لینک‌ها','کټګورۍ':'دسته‌بندی‌ها','موضوعات':'موضوعات','ټولې موضوعګانې':'همه موضوعات','ټولې وګوره':'مشاهده همه','مشهور لینکونه':'لینک‌های محبوب','ټول لینکونه':'همه لینک‌ها','د خپلې خوښې لینک ولټوه...':'لینک دلخواه خود را جستجو کنید...','ټیلیګرام لینکونه':'لینک‌های تلگرام','واټساپ لینکونه':'لینک‌های واتساپ','فېسبوک لینکونه':'لینک‌های فیسبوک','انسټاګرام لینکونه':'لینک‌های اینستاگرام','یوټیوب لینکونه':'لینک‌های یوتیوب','ټیک ټاک لینکونه':'لینک‌های تیک‌تاک','نور لینکونه':'سایر لینک‌ها','ټول':'همه','کور':'خانه','خوښ شوي':'علاقه‌مندی‌ها','تنظیمات':'تنظیمات','زما خوښې':'علاقه‌مندی‌های من','خپل ساتل شوي لینکونه دلته ومومئ':'لینک‌های ذخیره‌شده خود را اینجا ببینید','د خپلې خوښې موضوع وټاکئ':'دسته‌بندی دلخواه را انتخاب کنید','تر اوسه لینک نشته':'هنوز لینکی وجود ندارد','لینک زیات کړه':'افزودن لینک','نوی لینک زیاتول':'افزودن لینک جدید','د لینک نوم':'نام لینک','URL یا ویب‌پته':'نشانی وب','لنډه پېژندنه':'توضیح کوتاه','کټګوري':'دسته‌بندی','د پلېټفارم کټګوري':'دسته‌بندی پلتفرم','د فیسبوک ډول':'نوع فیسبوک','د ټیلیګرام ډول':'نوع تلگرام','د واټساپ ډول':'نوع واتساپ','د یوټیوب ډول':'نوع یوتیوب','د لینک په اړه معلومات':'درباره این لینک','لږ تر لږه ۳۰ کرکټرونه ولیکئ':'حداقل ۳۰ نویسه وارد کنید','د لینک په اړه معلومات باید لږ تر لږه ۳۰ کرکټرونه وي.':'توضیحات لینک باید حداقل ۳۰ نویسه باشد.','چینل':'کانال','ګروپ':'گروه','کمونيټي':'انجمن','ربات':'ربات','فېسبوک پاڼه':'صفحه فیسبوک','فېسبوک ایډي':'شناسه فیسبوک','د لینک موضوع':'موضوع لینک','تعليمي':'آموزشی','ورزشي':'ورزشی','تفريحي':'سرگرمی','ټکنالوژي':'فناوری','خبرونه':'اخبار','روغتيا':'سلامتی','کاروبار':'کسب‌وکار','ديني':'دینی','هنر او کلتور':'هنر و فرهنگ','سفر او ګرځندوی':'سفر و گردشگری','ټولنيزې اړيکې':'ارتباطات اجتماعی','موسيقي':'موسیقی','لوبې':'بازی','لینک ثبت کړه':'ثبت لینک','مهرباني وکړئ نوم او سمه ویب‌پته ولیکئ.':'لطفاً نام و نشانی معتبر وارد کنید.','لینک خلاص کړه':'بازکردن لینک','د اپ بڼه او نور انتخابونه تنظیم کړئ':'ظاهر و گزینه‌های برنامه را تنظیم کنید','ستاسو اپ، ستاسو خوښه':'برنامه مطابق سلیقه شما','تنظیمات په خپله خوښه بدل کړئ':'تنظیمات دلخواه خود را تغییر دهید','بڼه او نمایش':'ظاهر و نمایش','تیاره بڼه':'حالت تاریک','تیاره بڼه فعاله ده':'حالت تاریک فعال است','روښانه بڼه فعاله ده':'حالت روشن فعال است','د اپ رنګ':'رنگ برنامه','ارغواني اصلي رنګ':'رنگ اصلی بنفش','عمومي':'عمومی','ژبه':'زبان','پښتو':'پشتو','دري':'دری','انګلیسي':'انگلیسی','خبرتیاوې':'اعلان‌ها','د خبرتیاوو تنظیمات':'تنظیمات اعلان‌ها','د اپ په اړه':'درباره برنامه','رنګونه وټاکئ':'انتخاب رنگ','ژبه وټاکئ':'انتخاب زبان','ستاسو د خوښې رنګ':'رنگ دلخواه شما','ستاسو ګټور لینکونه په یوه ځای کې.':'لینک‌های مفید شما در یک‌جا.','اوس مهال د اپ ژبه پښتو ده.':'زبان فعلی برنامه پشتو است.','د رنګونو نور انتخابونه به په راتلونکې نسخه کې اضافه شي.':'گزینه‌های رنگی بیشتر در نسخه آینده اضافه می‌شود.','خبرتیاوې به د خدمت له نښلولو وروسته فعالې شي.':'اعلان‌ها پس از اتصال سرویس فعال می‌شوند.'
    };
    return language == 'en' ? (en[value] ?? value) : language == 'fa' ? (fa[value] ?? value) : value;
  }

  List<AppLink> get visible {
    Iterable<AppLink> list = items;
    if (page == 2) list = list.where((e) => e.favorite);
    if (category != 'ټول' && page != 2) list = list.where((e) => e.category == category);
    if (page == 1 && selectedTopic != 'ټولې موضوعګانې') list = list.where((e) => e.topic == selectedTopic);
    if (query.isNotEmpty) list = list.where((e) => '${e.name} ${e.desc} ${e.category} ${e.topic}'.toLowerCase().contains(query.toLowerCase()));
    return list.toList();
  }

  @override
  void dispose() { _toolbarGlow.dispose(); search.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final pages = [_home(), _categories(), _favorites(), _settings()];
    return Directionality(textDirection: language == 'en' ? TextDirection.ltr : TextDirection.rtl, child: Scaffold(
      drawer: _sideDrawer(),
      drawerScrimColor: Colors.black.withOpacity(.48),
      body: SafeArea(child: AnimatedSwitcher(duration: const Duration(milliseconds: 250), child: pages[page])),
      floatingActionButton: page < 2 ? FloatingActionButton.extended(
        backgroundColor: seedColor, foregroundColor: Colors.white,
        onPressed: _add, icon: const Icon(Icons.add_link_rounded), label: Text(_tx('لینک زیات کړه')),
      ) : null,
      bottomNavigationBar: _nav(),
    ));
  }

  Widget _sideDrawer() {
    final bgColor = Theme.of(context).scaffoldBackgroundColor;
    final cardColor = Theme.of(context).cardColor;
    final entries = <(String, IconData)>[
      ('کورپاڼه', Icons.home_rounded),
      ('کټګورۍ', Icons.grid_view_rounded),
      ('خوښ شوي', Icons.favorite_rounded),
      ('تنظيمات', Icons.settings_rounded),
      ('د اپ په اړه', Icons.info_rounded),
    ];
    return Drawer(
      width: MediaQuery.of(context).size.width * .84,
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: Container(
        margin: const EdgeInsetsDirectional.only(end: 9, top: 8, bottom: 8),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadiusDirectional.only(
            topEnd: Radius.circular(30), bottomEnd: Radius.circular(30),
            topStart: Radius.circular(18), bottomStart: Radius.circular(18),
          ),
          border: Border.all(color: seedColor.withOpacity(.22)),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(.18), blurRadius: 28, offset: const Offset(8, 8))],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(22, 34, 22, 24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topRight, end: Alignment.bottomLeft,
                  colors: [seedColor, Color.lerp(seedColor, Colors.black, .34)!],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 70, height: 70,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(.17),
                      borderRadius: BorderRadius.circular(23),
                      border: Border.all(color: Colors.white.withOpacity(.48), width: 1.3),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(.12), blurRadius: 18, offset: const Offset(0, 8))],
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Transform.rotate(angle: -.48, child: const Icon(Icons.link_rounded, color: Colors.white, size: 39)),
                        const Positioned(top: 9, right: 10, child: Icon(Icons.auto_awesome_rounded, color: Colors.white, size: 15)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 17),
                  const Text('Afghan Links', style: TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.w900, letterSpacing: .3)),
                  const SizedBox(height: 5),
                  Text(_tx('ټول ګټور لینکونه، په یوه ځای کې'),
                    style: TextStyle(color: Colors.white.withOpacity(.82), fontSize: 11, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 15),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                    decoration: BoxDecoration(color: Colors.white.withOpacity(.15), borderRadius: BorderRadius.circular(30)),
                    child: const Text('DISCOVER • CONNECT • EXPLORE',
                      style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.w800, letterSpacing: 1.1)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 20, end: 20, bottom: 8),
              child: Align(alignment: AlignmentDirectional.centerStart,
                child: Text(_tx('اصلي مینو'), style: TextStyle(color: Theme.of(context).hintColor, fontSize: 11, fontWeight: FontWeight.w800))),
            ),
            ...List.generate(entries.length, (i) {
              final active = page == i;
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 3),
                child: Material(
                  color: active ? seedColor.withOpacity(.13) : Colors.transparent,
                  borderRadius: BorderRadius.circular(16),
                  child: ListTile(
                    dense: true,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    leading: Container(
                      width: 39, height: 39,
                      decoration: BoxDecoration(
                        color: active ? seedColor : seedColor.withOpacity(.10),
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: Icon(entries[i].$2, color: active ? Colors.white : seedColor, size: 21),
                    ),
                    title: Text(_tx(entries[i].$1), style: TextStyle(fontSize: 13, fontWeight: active ? FontWeight.w900 : FontWeight.w700,
                      color: active ? seedColor : Theme.of(context).textTheme.bodyLarge?.color)),
                    trailing: active ? Icon(Icons.chevron_right_rounded, color: seedColor) : null,
                    onTap: () {
                      Navigator.pop(context);
                      if (entries[i].$1 == 'د اپ په اړه') {
                        _openAbout();
                      } else {
                        setState(() => page = i);
                      }
                    },
                  ),
                ),
              );
            }),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.fromLTRB(17, 8, 17, 18),
              child: Container(
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: seedColor.withOpacity(.13)),
                ),
                child: Column(
                  children: [
                    ListTile(
                      dense: true,
                      leading: Icon(widget.dark ? Icons.light_mode_rounded : Icons.dark_mode_rounded, color: seedColor),
                      title: Text(_tx('بڼه بدلول'), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                      trailing: Switch.adaptive(value: widget.dark, activeColor: seedColor,
                        onChanged: (v) { widget.onDark(v); setState(() {}); }),
                    ),
                    Divider(height: 1, color: seedColor.withOpacity(.10)),
                    ListTile(
                      dense: true,
                      leading: Icon(Icons.palette_outlined, color: seedColor),
                      title: Text(_tx('د اپ رنګ'), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                      trailing: Container(width: 19, height: 19, decoration: BoxDecoration(
                        color: seedColor, shape: BoxShape.circle, border: Border.all(color: Theme.of(context).dividerColor))),
                      onTap: () { Navigator.pop(context); setState(() => page = 3); },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _home() => CustomScrollView(key: const ValueKey('home'), slivers: [
    SliverAppBar(
      pinned: true,
      floating: false,
      snap: false,
      expandedHeight: 116,
      toolbarHeight: 68,
      centerTitle: false,
      automaticallyImplyLeading: false,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      surfaceTintColor: Colors.transparent,
      title: const Text('Afghan Links', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900, letterSpacing: .2)),
      leading: Builder(
        builder: (ctx) => Padding(
          padding: const EdgeInsetsDirectional.only(start: 12, top: 7, bottom: 7),
          child: Container(
            decoration: BoxDecoration(
              color: seedColor.withOpacity(.12),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: seedColor.withOpacity(.22)),
            ),
            child: IconButton(
              tooltip: _tx('مینو'),
              onPressed: () => Scaffold.of(ctx).openDrawer(),
              icon: Icon(Icons.menu_rounded, color: seedColor, size: 26),
            ),
          ),
        ),
      ),
      actions: [
        IconButton.filledTonal(
          onPressed: () => widget.onDark(!widget.dark),
          icon: Icon(widget.dark ? Icons.light_mode_rounded : Icons.dark_mode_rounded),
        ),
        const SizedBox(width: 8),
      ],
      flexibleSpace: FlexibleSpaceBar(
        collapseMode: CollapseMode.parallax,
        background: AnimatedBuilder(
          animation: _toolbarGlow,
          builder: (context, child) {
            final t = _toolbarGlow.value * math.pi * 2;
            final glow = Color.lerp(seedColor, Colors.white, (math.sin(t) + 1) * .16)!;
            return Stack(
              fit: StackFit.expand,
              clipBehavior: Clip.hardEdge,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [seedColor.withOpacity(widget.dark ? .17 : .10), Theme.of(context).scaffoldBackgroundColor],
                    ),
                  ),
                ),
                Positioned(
                  left: -72 + math.sin(t) * 36,
                  bottom: -48 + math.cos(t * .8) * 8,
                  child: Container(
                    width: 230, height: 92,
                    decoration: BoxDecoration(
                      gradient: RadialGradient(colors: [glow.withOpacity(widget.dark ? .43 : .30), glow.withOpacity(.02), Colors.transparent], stops: const [0, .62, 1]),
                    ),
                  ),
                ),
                Positioned(
                  right: -70 + math.cos(t) * 34,
                  bottom: -52 + math.sin(t * .75) * 9,
                  child: Container(
                    width: 240, height: 100,
                    decoration: BoxDecoration(
                      gradient: RadialGradient(colors: [seedColor.withOpacity(widget.dark ? .38 : .25), seedColor.withOpacity(.02), Colors.transparent], stops: const [0, .62, 1]),
                    ),
                  ),
                ),
                Positioned(
                  left: 0, right: 0, bottom: 0,
                  child: Container(
                    height: 3,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft, end: Alignment.centerRight,
                        stops: [0, (.25 + (_toolbarGlow.value * .5)).clamp(.0, 1.0), 1],
                        colors: [Colors.transparent, glow.withOpacity(.78), Colors.transparent],
                      ),
                      boxShadow: [BoxShadow(color: glow.withOpacity(.36), blurRadius: 13, spreadRadius: 2)],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    ),
    SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(20, 5, 20, 16), child: TextField(
      controller: search, onChanged: (v) => setState(() => query = v),
      decoration: InputDecoration(hintText: _tx('د خپلې خوښې لینک ولټوه...'), prefixIcon: Icon(Icons.search_rounded, color: seedColor),
        suffixIcon: IconButton(onPressed: () { search.clear(); setState(() => query = ''); }, icon: const Icon(Icons.close_rounded))),
    ))),
    SliverToBoxAdapter(child: _heading(_tx('کټګورۍ'), _tx('ټولې وګوره'), () => setState(() => page = 1))),
    SliverToBoxAdapter(child: _categoryStrip()),
    SliverToBoxAdapter(child: _heading(_tx('مشهور لینکونه'), _tx('ټول لینکونه'), () => setState(() { category = 'ټول'; query = ''; search.clear(); }))),
    _grid(visible),
    const SliverToBoxAdapter(child: SizedBox(height: 90)),
  ]);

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
        Row(children: [Text([_tx(item.category), if (item.linkType.isNotEmpty) _tx(item.linkType), _tx(item.topic)].join(' • '), maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 9, color: seedColor, fontWeight: FontWeight.w800)), const Spacer(), Icon(Icons.arrow_outward_rounded, size: 16, color: seedColor)]),
      ])));

  Widget _categoryBrandIcon(String label, Color color, double size) {
    switch (label) {
      case 'ټیلیګرام لینکونه':
        return FaIcon(FontAwesomeIcons.telegram, color: color, size: size);
      case 'واټساپ لینکونه':
        return FaIcon(FontAwesomeIcons.whatsapp, color: color, size: size);
      case 'فېسبوک لینکونه':
        return FaIcon(FontAwesomeIcons.facebookF, color: color, size: size);
      case 'انسټاګرام لینکونه':
        return FaIcon(FontAwesomeIcons.instagram, color: color, size: size);
      case 'یوټیوب لینکونه':
        return FaIcon(FontAwesomeIcons.youtube, color: color, size: size);
      case 'ټیک ټاک لینکونه':
        return FaIcon(FontAwesomeIcons.tiktok, color: color, size: size);
      default:
        return Icon(Icons.apps_rounded, color: color, size: size);
    }
  }

  Widget _categories() => CustomScrollView(key: const ValueKey('cats'), slivers: [
    SliverToBoxAdapter(child: _pageTitle(_tx('کټګورۍ'), _tx('د خپلې خوښې موضوع وټاکئ'))),
    SliverPadding(padding: const EdgeInsets.all(20), sliver: SliverGrid(
      delegate: SliverChildBuilderDelegate((_, i) {
        final c = cats[i];
        return InkWell(borderRadius: BorderRadius.circular(23), onTap: () => setState(() => category = category == c.$1 ? 'ټول' : c.$1),
          child: Container(decoration: BoxDecoration(color: Theme.of(context).cardColor, borderRadius: BorderRadius.circular(23), border: Border.all(color: category == c.$1 ? seedColor : seedColor.withOpacity(.12))),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Container(width: 48, height: 48, decoration: BoxDecoration(color: c.$3.withOpacity(.13), borderRadius: BorderRadius.circular(16)), child: Center(child: _categoryBrandIcon(c.$1, c.$3, 25))),
              const SizedBox(height: 7), Text(_tx(c.$1), textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, height: 1.2, fontWeight: FontWeight.w800)),
              const SizedBox(height: 2), Text(_tx('لینکونه وپلټئ'), textAlign: TextAlign.center, style: TextStyle(fontSize: 9, color: Theme.of(context).hintColor)),
            ])));
      }, childCount: cats.length),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 9, mainAxisSpacing: 9, childAspectRatio: 1.02),
    )),
    SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(20, 8, 20, 10), child: Text(_tx('موضوعات'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)))),
    SliverToBoxAdapter(child: SizedBox(height: 48, child: ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      scrollDirection: Axis.horizontal,
      itemCount: topics.length + 1,
      separatorBuilder: (_, __) => const SizedBox(width: 8),
      itemBuilder: (_, i) {
        final value = i == 0 ? 'ټولې موضوعګانې' : topics[i - 1];
        final active = selectedTopic == value;
        return ChoiceChip(
          label: Text(_tx(value), style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: active ? Colors.white : Theme.of(context).colorScheme.onSurface)),
          selected: active,
          onSelected: (_) => setState(() => selectedTopic = value),
          selectedColor: seedColor,
          backgroundColor: Theme.of(context).cardColor,
          side: BorderSide(color: active ? seedColor : seedColor.withOpacity(.16)),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        );
      },
    ))),
    SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(20, 18, 20, 10), child: Text('${_tx('د')} ${_tx(category)} ${_tx('لینکونه')}', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900)))),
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
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [
              Color.lerp(seedColor, Colors.black, widget.dark ? .10 : .08)!,
              Color.lerp(seedColor, Colors.white, widget.dark ? .16 : .34)!,
            ],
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
        _tx('د اپ ټاکل شوی رنګ بدل کړئ'),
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
        _tx('د جوړوونکي، موخې او اړیکو معلومات'),
        () => _openAbout(),
      ),
      const SizedBox(height: 12),
      Center(child: Text(_tx('Afghan Links'), style: TextStyle(color: Theme.of(context).hintColor, fontSize: 11))),
    ],
  );

  void _openAbout() {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => _AboutAppPage(
        dark: widget.dark,
        seedColor: seedColor,
        language: language,
      ),
    ));
  }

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
            const SizedBox(width: 14), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(item.name, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w900)), Text([_tx(item.category), if (item.linkType.isNotEmpty) _tx(item.linkType), _tx(item.topic)].join(' • '), style: TextStyle(color: seedColor, fontWeight: FontWeight.w700, fontSize: 12))]))]),
          const SizedBox(height: 18), Text(_tx(item.desc), style: TextStyle(height: 1.8, color: Theme.of(context).hintColor)),
          if (item.info.isNotEmpty) ...[const SizedBox(height: 10), Text(_tx('د لینک په اړه معلومات'), style: const TextStyle(fontWeight: FontWeight.w900)), const SizedBox(height: 5), Text(item.info, style: TextStyle(height: 1.8, color: Theme.of(context).hintColor))],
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
    final name = TextEditingController(), url = TextEditingController(), desc = TextEditingController(), info = TextEditingController();
    String cat = cats.first.$1;
    String topic = topics.first;
    String linkType = '';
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
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: cat,
                decoration: InputDecoration(labelText: _tx('د پلېټفارم کټګوري')),
                items: cats.map((c) => DropdownMenuItem(value: c.$1, child: Text(_tx(c.$1)))).toList(),
                onChanged: (v) { if (v != null) update(() { cat = v; linkType = ''; }); },
              ),
              if (cat == 'ټیلیګرام لینکونه' || cat == 'واټساپ لینکونه' || cat == 'فېسبوک لینکونه' || cat == 'یوټیوب لینکونه') ...[
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: (cat == 'ټیلیګرام لینکونه' ? ['چینل', 'ګروپ', 'ربات'] : cat == 'واټساپ لینکونه' ? ['ګروپ', 'چینل', 'کمونيټي'] : cat == 'فېسبوک لینکونه' ? ['فېسبوک پاڼه', 'فېسبوک ایډي'] : ['چینل']).contains(linkType) ? linkType : (cat == 'ټیلیګرام لینکونه' ? 'چینل' : cat == 'واټساپ لینکونه' ? 'ګروپ' : cat == 'فېسبوک لینکونه' ? 'فېسبوک پاڼه' : 'چینل'),
                  decoration: InputDecoration(labelText: _tx(cat == 'فېسبوک لینکونه' ? 'د فیسبوک ډول' : cat == 'ټیلیګرام لینکونه' ? 'د ټیلیګرام ډول' : cat == 'واټساپ لینکونه' ? 'د واټساپ ډول' : 'د یوټیوب ډول')),
                  items: (cat == 'ټیلیګرام لینکونه' ? ['چینل', 'ګروپ', 'ربات'] : cat == 'واټساپ لینکونه' ? ['ګروپ', 'چینل', 'کمونيټي'] : cat == 'فېسبوک لینکونه' ? ['فېسبوک پاڼه', 'فېسبوک ایډي'] : ['چینل'])
                      .map((t) => DropdownMenuItem(value: t, child: Text(_tx(t)))).toList(),
                  onChanged: (v) { if (v != null) update(() => linkType = v); },
                ),
              ],
              if (cat == 'نور لینکونه') ...[
                const SizedBox(height: 10),
                TextField(
                  controller: info,
                  maxLines: 3,
                  maxLength: 300,
                  decoration: InputDecoration(labelText: _tx('د لینک په اړه معلومات'), hintText: _tx('لږ تر لږه ۳۰ کرکټرونه ولیکئ')),
                ),
              ],
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: topic,
                decoration: InputDecoration(labelText: _tx('د لینک موضوع')),
                items: topics.map((t) => DropdownMenuItem(value: t, child: Text(_tx(t)))).toList(),
                onChanged: (v) { if (v != null) update(() => topic = v); },
              ),
              const SizedBox(height: 18), SizedBox(width: double.infinity, child: FilledButton.icon(onPressed: () {
                final parsed = Uri.tryParse(url.text.trim());
                if (name.text.trim().isEmpty || parsed == null || !parsed.hasScheme || !['http', 'https'].contains(parsed.scheme)) { _snack(_tx('مهرباني وکړئ نوم او سمه ویب‌پته ولیکئ.')); return; }
                if (cat == 'نور لینکونه' && info.text.trim().length < 30) { _snack(_tx('د لینک په اړه معلومات باید لږ تر لږه ۳۰ کرکټرونه وي.')); return; }
                final selectedType = cat == 'ټیلیګرام لینکونه' ? (linkType.isEmpty ? 'چینل' : linkType) : cat == 'واټساپ لینکونه' ? (linkType.isEmpty ? 'ګروپ' : linkType) : cat == 'فېسبوک لینکونه' ? (linkType.isEmpty ? 'فېسبوک پاڼه' : linkType) : cat == 'یوټیوب لینکونه' ? 'چینل' : '';
                setState(() => items.insert(0, AppLink(name.text.trim(), desc.text.trim(), url.text.trim(), cat, Icons.link_rounded, seedColor, topic: topic, linkType: selectedType, info: info.text.trim())));
                Navigator.pop(sheet);
              }, icon: const Icon(Icons.add_link_rounded), label: Text(_tx('لینک ثبت کړه')))),
            ])))))));
  }

  void _snack(String value) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(value)));
}


class _AboutAppPage extends StatelessWidget {
  const _AboutAppPage({required this.dark, required this.seedColor, required this.language});
  final bool dark;
  final Color seedColor;
  final String language;

  String tx(String ps) {
    const en = {
      'د اپ په اړه':'About the app',
      'د جوړوونکي پېژندنه':'Meet the creator',
      'عبيدالله غفاري':'Obaidullah Ghafari',
      'د Afghan Links جوړوونکی':'Creator of Afghan Links',
      'Afghan Links د دې لپاره جوړ شوی چې ګټورې ویب‌پاڼې او ټولنیز لینکونه په یوه منظم، اسانه او ښکلي ځای کې راټول کړي. موخه دا ده چې کاروونکي د زده کړې، کار، ډیزاین، معلوماتو او اړیکو لپاره اړین سرچینې ژر ومومي.':'Afghan Links was created to bring useful websites and social links together in one organized, accessible place. Its goal is to help people quickly discover resources for learning, work, design, information and communication.',
      'د جوړوونکي په اړه':'About the creator',
      'عبيدالله غفاري د Afghan Links د جوړولو تر شا تخلیقي فکر او هڅه ده. دا پروژه د ډیجیټلي سرچینو د موندلو اسانتیا او د کاروونکو د وخت سپما لپاره پیل شوې ده.':'Obaidullah Ghafari is the creative effort behind Afghan Links. This project was started to make discovering digital resources easier and help users save time.',
      'د اپ ځانګړنې':'What makes the app useful',
      'ګټور لینکونه په کټګوریو او موضوعاتو کې':'Useful links organized by categories and topics',
      'د خوښې لینکونو د ساتلو اسانتیا':'Save links to your favorites',
      'چټک لټون او د لینک شریکول':'Quick search and link sharing',
      'روښانه او تیاره بڼه او د ژبې انتخاب':'Light and dark themes with language selection',
      'له موږ سره اړیکه':'Get in touch',
      'د اړیکو رسمي معلومات به په راتلونکې نسخه کې ورزیات شي.':'Official contact details will be added in a future version.',
      'د اپ پېژندپاڼه':'APP PROFILE',
      'نسخه ۱.۰':'Version 1.0',
      'جوړ شوی په مینه':'Made with care',
      'ټول حقونه خوندي دي':'All rights reserved',
    };
    const fa = {
      'د اپ په اړه':'درباره برنامه',
      'د جوړوونکي پېژندنه':'آشنایی با سازنده',
      'عبيدالله غفاري':'عبیدالله غفاری',
      'د Afghan Links جوړوونکی':'سازنده Afghan Links',
      'Afghan Links د دې لپاره جوړ شوی چې ګټورې ویب‌پاڼې او ټولنیز لینکونه په یوه منظم، اسانه او ښکلي ځای کې راټول کړي. موخه دا ده چې کاروونکي د زده کړې، کار، ډیزاین، معلوماتو او اړیکو لپاره اړین سرچینې ژر ومومي.':'Afghan Links برای گردآوری وب‌سایت‌ها و پیوندهای مفید در یک فضای منظم و زیبا ساخته شده است تا کاربران منابع آموزشی، کاری و ارتباطی را آسان‌تر پیدا کنند.',
      'د جوړوونکي په اړه':'درباره سازنده',
      'عبيدالله غفاري د Afghan Links د جوړولو تر شا تخلیقي فکر او هڅه ده. دا پروژه د ډیجیټلي سرچینو د موندلو اسانتیا او د کاروونکو د وخت سپما لپاره پیل شوې ده.':'عبیدالله غفاری سازنده Afghan Links است. این پروژه برای آسان‌سازی یافتن منابع دیجیتالی و صرفه‌جویی در وقت کاربران آغاز شده است.',
      'د اپ ځانګړنې':'ویژگی‌های برنامه',
      'ګټور لینکونه په کټګوریو او موضوعاتو کې':'لینک‌های مفید بر اساس دسته‌بندی و موضوع',
      'د خوښې لینکونو د ساتلو اسانتیا':'امکان ذخیره لینک‌های مورد علاقه',
      'چټک لټون او د لینک شریکول':'جستجوی سریع و اشتراک‌گذاری لینک',
      'روښانه او تیاره بڼه او د ژبې انتخاب':'حالت روشن و تاریک و انتخاب زبان',
      'له موږ سره اړیکه':'ارتباط با ما',
      'د اړیکو رسمي معلومات به په راتلونکې نسخه کې ورزیات شي.':'اطلاعات رسمی تماس در نسخه آینده افزوده خواهد شد.',
      'د اپ پېژندپاڼه':'معرفی برنامه',
      'نسخه ۱.۰':'نسخه ۱.۰',
      'جوړ شوی په مینه':'با علاقه ساخته شده',
      'ټول حقونه خوندي دي':'تمام حقوق محفوظ است',
    };
    return language == 'en' ? (en[ps] ?? ps) : language == 'fa' ? (fa[ps] ?? ps) : ps;
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).colorScheme.onSurface;
    final muted = Theme.of(context).hintColor;
    return Directionality(
      textDirection: language == 'en' ? TextDirection.ltr : TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(tx('د اپ په اړه'), style: const TextStyle(fontWeight: FontWeight.w900)),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
        ),
        body: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
              sliver: SliverList(delegate: SliverChildListDelegate([
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    gradient: LinearGradient(
                      begin: Alignment.topRight,
                      end: Alignment.bottomLeft,
                      colors: [seedColor, Color.lerp(seedColor, Colors.black, .42)!],
                    ),
                    boxShadow: [BoxShadow(color: seedColor.withOpacity(.27), blurRadius: 25, offset: const Offset(0, 12))],
                  ),
                  child: Column(children: [
                    Container(
                      width: 94, height: 94,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(.17),
                        borderRadius: BorderRadius.circular(29),
                        border: Border.all(color: Colors.white.withOpacity(.5), width: 1.4),
                      ),
                      child: const Icon(Icons.link_rounded, color: Colors.white, size: 55),
                    ),
                    const SizedBox(height: 17),
                    const Text('Afghan Links', style: TextStyle(color: Colors.white, fontSize: 27, fontWeight: FontWeight.w900)),
                    const SizedBox(height: 7),
                    Text(tx('د اپ پېژندپاڼه'), style: const TextStyle(color: Colors.white70, fontSize: 11, letterSpacing: 1.3, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 15),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                      decoration: BoxDecoration(color: Colors.white.withOpacity(.15), borderRadius: BorderRadius.circular(30)),
                      child: Text(tx('نسخه ۱.۰'), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 11)),
                    ),
                  ]),
                ),
                const SizedBox(height: 25),
                _heading(context, tx('د جوړوونکي پېژندنه'), seedColor),
                Container(
                  padding: const EdgeInsets.all(19),
                  decoration: _card(context, seedColor),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(children: [
                      Container(width: 58, height: 58, decoration: BoxDecoration(
                        gradient: LinearGradient(colors: [seedColor, Color.lerp(seedColor, Colors.white, .35)!]),
                        borderRadius: BorderRadius.circular(19)),
                        child: const Icon(Icons.person_rounded, color: Colors.white, size: 34)),
                      const SizedBox(width: 13),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(tx('عبيدالله غفاري'), style: TextStyle(color: text, fontSize: 19, fontWeight: FontWeight.w900)),
                        const SizedBox(height: 4),
                        Text(tx('د Afghan Links جوړوونکی'), style: TextStyle(color: muted, fontSize: 11)),
                      ])),
                      Icon(Icons.verified_rounded, color: seedColor, size: 23),
                    ]),
                    const SizedBox(height: 16),
                    Text(tx('د جوړوونکي په اړه'), style: TextStyle(color: seedColor, fontWeight: FontWeight.w900, fontSize: 14)),
                    const SizedBox(height: 7),
                    Text(tx('عبيدالله غفاري د Afghan Links د جوړولو تر شا تخلیقي فکر او هڅه ده. دا پروژه د ډیجیټلي سرچینو د موندلو اسانتیا او د کاروونکو د وخت سپما لپاره پیل شوې ده.'), style: TextStyle(color: muted, height: 1.9, fontSize: 12)),
                  ]),
                ),
                const SizedBox(height: 22),
                _heading(context, tx('د اپ په اړه'), seedColor),
                Container(
                  padding: const EdgeInsets.all(19),
                  decoration: _card(context, seedColor),
                  child: Text(tx('Afghan Links د دې لپاره جوړ شوی چې ګټورې ویب‌پاڼې او ټولنیز لینکونه په یوه منظم، اسانه او ښکلي ځای کې راټول کړي. موخه دا ده چې کاروونکي د زده کړې، کار، ډیزاین، معلوماتو او اړیکو لپاره اړین سرچینې ژر ومومي.'), style: TextStyle(color: muted, height: 1.95, fontSize: 13)),
                ),
                const SizedBox(height: 22),
                _heading(context, tx('د اپ ځانګړنې'), seedColor),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: _card(context, seedColor),
                  child: Column(children: [
                    _feature(context, Icons.category_rounded, tx('ګټور لینکونه په کټګوریو او موضوعاتو کې'), seedColor),
                    _feature(context, Icons.favorite_rounded, tx('د خوښې لینکونو د ساتلو اسانتیا'), seedColor),
                    _feature(context, Icons.search_rounded, tx('چټک لټون او د لینک شریکول'), seedColor),
                    _feature(context, Icons.palette_rounded, tx('روښانه او تیاره بڼه او د ژبې انتخاب'), seedColor),
                  ]),
                ),
                const SizedBox(height: 22),
                _heading(context, tx('له موږ سره اړیکه'), seedColor),
                Container(
                  padding: const EdgeInsets.all(17),
                  decoration: _card(context, seedColor),
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Icon(Icons.mail_outline_rounded, color: seedColor, size: 25),
                    const SizedBox(width: 12),
                    Expanded(child: Text(tx('د اړیکو رسمي معلومات به په راتلونکې نسخه کې ورزیات شي.'), style: TextStyle(color: muted, height: 1.8, fontSize: 12))),
                  ]),
                ),
                const SizedBox(height: 25),
                Center(child: Column(children: [
                  Icon(Icons.auto_awesome_rounded, color: seedColor, size: 22),
                  const SizedBox(height: 8),
                  Text(tx('جوړ شوی په مینه'), style: TextStyle(color: muted, fontSize: 11, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 5),
                  Text('© Afghan Links • ' + tx('ټول حقونه خوندي دي'), style: TextStyle(color: muted.withOpacity(.7), fontSize: 9)),
                ])),
              ])),
            ),
          ],
        ),
      ),
    );
  }

  static BoxDecoration _card(BuildContext context, Color color) => BoxDecoration(
    color: Theme.of(context).cardColor,
    borderRadius: BorderRadius.circular(23),
    border: Border.all(color: color.withOpacity(.14)),
    boxShadow: [BoxShadow(color: Colors.black.withOpacity(.035), blurRadius: 16, offset: const Offset(0, 6))],
  );

  static Widget _heading(BuildContext context, String title, Color color) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Row(children: [
      Container(width: 4, height: 20, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(8))),
      const SizedBox(width: 9),
      Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
    ]),
  );

  static Widget _feature(BuildContext context, IconData icon, String title, Color color) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 11),
    child: Row(children: [
      Container(width: 36, height: 36, decoration: BoxDecoration(color: color.withOpacity(.10), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: color, size: 19)),
      const SizedBox(width: 11),
      Expanded(child: Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700))),
      Icon(Icons.check_circle_rounded, color: color.withOpacity(.7), size: 17),
    ]),
  );
}
