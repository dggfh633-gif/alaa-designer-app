import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

const supabaseUrl = 'https://rotdnxqytoxqbvfhsres.supabase.co';
const supabaseKey = String.fromEnvironment('SUPABASE_ANON_KEY');
const whatsappNumber = '967772101805';

const navy = Color(0xFF0A2855);
const blue = Color(0xFF1976D2);
const cyan = Color(0xFF29B6F6);
const sky = Color(0xFF4FC3F7);
const ink = Color(0xFF10233F);
const pale = Color(0xFFF3F8FE);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (supabaseKey.isNotEmpty) {
    await Supabase.initialize(url: supabaseUrl, anonKey: supabaseKey);
  }
  runApp(const AlaaDesignerApp());
}

class AlaaDesignerApp extends StatelessWidget {
  const AlaaDesignerApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'ALAA DESIGNER',
        debugShowCheckedModeBanner: false,
        locale: const Locale('ar'),
        supportedLocales: const [Locale('ar'), Locale('en')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: 'Roboto',
          scaffoldBackgroundColor: pale,
          colorScheme: ColorScheme.fromSeed(
            seedColor: blue,
            primary: blue,
            secondary: cyan,
            surface: Colors.white,
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: pale,
            foregroundColor: navy,
            elevation: 0,
            centerTitle: false,
          ),
        ),
        home: const Directionality(
          textDirection: TextDirection.rtl,
          child: MainShell(),
        ),
      );
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int selected = 0;
  final pages = const [
    HomePage(),
    CatalogPage(table: 'app_services', title: 'خدماتنا', kind: CatalogKind.services),
    CatalogPage(table: 'app_packages', title: 'الباقات', kind: CatalogKind.packages),
    CatalogPage(table: 'app_offers', title: 'العروض', kind: CatalogKind.offers),
    PortfolioPage(),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 260),
            switchInCurve: Curves.easeOutCubic,
            child: KeyedSubtree(key: ValueKey(selected), child: pages[selected]),
          ),
        ),
        bottomNavigationBar: NavigationBar(
          height: 70,
          selectedIndex: selected,
          backgroundColor: Colors.white,
          indicatorColor: const Color(0xFFE2F3FF),
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          onDestinationSelected: (value) => setState(() => selected = value),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'الرئيسية'),
            NavigationDestination(icon: Icon(Icons.auto_awesome_outlined), selectedIcon: Icon(Icons.auto_awesome), label: 'الخدمات'),
            NavigationDestination(icon: Icon(Icons.workspace_premium_outlined), selectedIcon: Icon(Icons.workspace_premium), label: 'الباقات'),
            NavigationDestination(icon: Icon(Icons.local_offer_outlined), selectedIcon: Icon(Icons.local_offer), label: 'العروض'),
            NavigationDestination(icon: Icon(Icons.grid_view_rounded), selectedIcon: Icon(Icons.grid_view), label: 'أعمالنا'),
          ],
        ),
      );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 28),
        children: [
          Row(children: [
            Container(
              width: 54, height: 54,
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(color: navy, borderRadius: BorderRadius.circular(17)),
              child: Image.asset('assets/logo.png', fit: BoxFit.contain),
            ),
            const SizedBox(width: 12),
            const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('ALAA DESIGNER', style: TextStyle(color: navy, fontSize: 17, fontWeight: FontWeight.w900, letterSpacing: 1.1)),
              SizedBox(height: 3),
              Text('حلولك الإبداعية تبدأ من هنا', style: TextStyle(color: Color(0xFF6B7E96), fontSize: 12)),
            ])),
            IconButton(
              tooltip: 'تواصل معنا',
              onPressed: () => openWhatsApp('مرحباً، أريد التواصل مع ALAA DESIGNER'),
              icon: const Icon(Icons.chat_bubble_outline, color: blue),
            ),
          ]),
          const SizedBox(height: 20),
          const HeroPanel(),
          const SizedBox(height: 24),
          const SectionHeading(title: 'ماذا نقدم لك؟', subtitle: 'خدمات رقمية تصنع فرقاً لعلامتك التجارية'),
          const SizedBox(height: 13),
          GridView.count(
            crossAxisCount: 2, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 1.38,
            children: const [
              HomeFeature(icon: Icons.palette_outlined, title: 'التصميم الجرافيكي', desc: 'هويات وتصاميم إبداعية'),
              HomeFeature(icon: Icons.language, title: 'المواقع الإلكترونية', desc: 'حضور رقمي احترافي'),
              HomeFeature(icon: Icons.phone_android, title: 'البرامج والتطبيقات', desc: 'حلول تقنية ذكية'),
              HomeFeature(icon: Icons.campaign_outlined, title: 'إدارة الحسابات', desc: 'تسويق ونمو رقمي'),
            ],
          ),
          const SizedBox(height: 24),
          const SectionHeading(title: 'ابدأ مشروعك معنا', subtitle: 'أرسل تفاصيل طلبك وسنتواصل معك'),
          const SizedBox(height: 12),
          FilledButton.icon(
            style: FilledButton.styleFrom(backgroundColor: blue, padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RequestPage())),
            icon: const Icon(Icons.rocket_launch_outlined),
            label: const Text('اطلب خدمتك الآن', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(foregroundColor: navy, padding: const EdgeInsets.symmetric(vertical: 15), side: const BorderSide(color: Color(0xFFB9DDF6)), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
            onPressed: () => openWhatsApp('مرحباً، أريد الاستفسار عن خدمات ALAA DESIGNER'),
            icon: const Icon(Icons.whatsapp),
            label: const Text('تواصل عبر واتساب'),
          ),
          const SizedBox(height: 22),
          const Center(child: Text('ALAA DESIGNER  •  إبداع يواكب طموحك', style: TextStyle(color: Color(0xFF8292A8), fontSize: 11))),
        ],
      );
}

class HeroPanel extends StatelessWidget {
  const HeroPanel({super.key});
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(23),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          gradient: const LinearGradient(colors: [navy, blue, Color(0xFF168FD5)], begin: Alignment.topRight, end: Alignment.bottomLeft),
          boxShadow: const [BoxShadow(color: Color(0x332976D2), blurRadius: 22, offset: Offset(0, 10))],
        ),
        child: Stack(children: [
          Positioned(left: -26, top: -30, child: Container(width: 125, height: 125, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(.07)))),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: Colors.white.withOpacity(.13), borderRadius: BorderRadius.circular(30), border: Border.all(color: Colors.white24)), child: const Text('DESIGN • DIGITAL • TECHNOLOGY', style: TextStyle(color: Colors.white, fontSize: 9, letterSpacing: 1.1))),
            const SizedBox(height: 17),
            const Text('خلّ علامتك التجارية\nتترك أثراً لا يُنسى', style: TextStyle(color: Colors.white, fontSize: 27, height: 1.4, fontWeight: FontWeight.w900)),
            const SizedBox(height: 10),
            const Text('نحوّل أفكارك إلى تجارب بصرية ورقمية مميزة.', style: TextStyle(color: Color(0xFFDCEFFF), height: 1.7, fontSize: 13)),
            const SizedBox(height: 18),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: navy, padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12)),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RequestPage())),
              child: const Text('ابدأ الآن  ←', style: TextStyle(fontWeight: FontWeight.w800)),
            ),
          ]),
        ]),
      );
}

class SectionHeading extends StatelessWidget {
  const SectionHeading({super.key, required this.title, required this.subtitle});
  final String title, subtitle;
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(color: navy, fontSize: 20, fontWeight: FontWeight.w900)),
        const SizedBox(height: 4),
        Text(subtitle, style: const TextStyle(color: Color(0xFF74869D), fontSize: 12)),
      ]);
}

class HomeFeature extends StatelessWidget {
  const HomeFeature({super.key, required this.icon, required this.title, required this.desc});
  final IconData icon; final String title, desc;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(19), border: Border.all(color: const Color(0xFFE2EDF8)), boxShadow: const [BoxShadow(color: Color(0x080A2855), blurRadius: 12, offset: Offset(0, 5))]),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
          Container(width: 38, height: 38, decoration: BoxDecoration(color: const Color(0xFFE7F5FF), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: blue, size: 21)),
          const SizedBox(height: 9),
          Text(title, style: const TextStyle(color: navy, fontSize: 13, fontWeight: FontWeight.w800)),
          const SizedBox(height: 3),
          Text(desc, style: const TextStyle(color: Color(0xFF8190A4), fontSize: 10)),
        ]),
      );
}

enum CatalogKind { services, packages, offers, portfolio }

class CatalogPage extends StatelessWidget {
  const CatalogPage({super.key, required this.table, required this.title, required this.kind});
  final String table, title; final CatalogKind kind;

  @override
  Widget build(BuildContext context) {
    if (supabaseKey.isEmpty) return CatalogFrame(title: title, child: const SetupNotice());
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: Supabase.instance.client.from(table).select().limit(60),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) return CatalogFrame(title: title, child: const Center(child: CircularProgressIndicator()));
        if (snapshot.hasError) return CatalogFrame(title: title, child: const EmptyNotice(text: 'تعذر تحميل المحتوى حالياً. تحقق من اتصال الإنترنت وإعداد قاعدة البيانات.'));
        final rows = (snapshot.data ?? []).where(isVisible).toList();
        if (rows.isEmpty) return CatalogFrame(title: title, child: EmptyNotice(text: emptyText(kind)));
        return CatalogFrame(title: title, child: ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          itemCount: rows.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, i) => CatalogCard(row: rows[i], kind: kind),
        ));
      },
    );
  }
}

bool isVisible(Map<String, dynamic> row) {
  for (final key in ['is_active', 'is_visible', 'is_published', 'active', 'published']) {
    if (row[key] == false) return false;
  }
  return true;
}

String emptyText(CatalogKind kind) => switch (kind) {
  CatalogKind.services => 'ستظهر خدماتنا هنا قريباً.',
  CatalogKind.packages => 'نعمل على تجهيز باقاتنا المميزة.',
  CatalogKind.offers => 'لا توجد عروض نشطة حالياً. تابعنا لتصلك أحدث العروض.',
  CatalogKind.portfolio => 'سيتم عرض أحدث أعمالنا هنا.',
};

class CatalogFrame extends StatelessWidget {
  const CatalogFrame({super.key, required this.title, required this.child});
  final String title; final Widget child;
  @override
  Widget build(BuildContext context) => Column(children: [
        Padding(padding: const EdgeInsets.fromLTRB(18, 18, 18, 12), child: Row(children: [
          Expanded(child: Text(title, style: const TextStyle(color: navy, fontSize: 23, fontWeight: FontWeight.w900))),
          Container(width: 40, height: 40, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(13)), child: const Icon(Icons.tune_rounded, color: blue)),
        ])),
        Expanded(child: child),
      ]);
}

class CatalogCard extends StatelessWidget {
  const CatalogCard({super.key, required this.row, required this.kind});
  final Map<String, dynamic> row; final CatalogKind kind;
  String get title => (row['title'] ?? row['name'] ?? row['service_name'] ?? row['package_name'] ?? row['offer_name'] ?? 'خدمة ALAA DESIGNER').toString();
  String get description => (row['description'] ?? row['details'] ?? row['subtitle'] ?? '').toString();
  String? get imageUrl => (row['image_url'] ?? row['cover_url'] ?? row['image'] ?? row['photo_url'])?.toString();
  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFE3EDF7)), boxShadow: const [BoxShadow(color: Color(0x080A2855), blurRadius: 12, offset: Offset(0, 5))]),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (imageUrl != null && imageUrl!.startsWith('http')) ClipRRect(borderRadius: const BorderRadius.vertical(top: Radius.circular(20)), child: Image.network(imageUrl!, height: 160, width: double.infinity, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const SizedBox(height: 70))),
          Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(color: navy, fontSize: 17, fontWeight: FontWeight.w900)),
            if (description.isNotEmpty) ...[const SizedBox(height: 7), Text(description, style: const TextStyle(color: Color(0xFF72849B), height: 1.6, fontSize: 12))],
            const SizedBox(height: 12),
            Row(children: [
              Expanded(child: Text(kind == CatalogKind.offers ? 'عرض مميز' : kind == CatalogKind.packages ? 'باقة خدمات' : 'اطلب التفاصيل', style: const TextStyle(color: blue, fontSize: 11, fontWeight: FontWeight.bold))),
              TextButton.icon(onPressed: () => openWhatsApp('مرحباً، أريد الاستفسار عن: $title'), icon: const Icon(Icons.arrow_back, size: 16), label: const Text('استفسر الآن')),
            ]),
          ])),
        ]),
      );
}

class PortfolioPage extends StatelessWidget {
  const PortfolioPage({super.key});
  @override
  Widget build(BuildContext context) => const CatalogPage(table: 'app_projects', title: 'معرض أعمالنا', kind: CatalogKind.portfolio);
}

class RequestPage extends StatefulWidget {
  const RequestPage({super.key});
  @override
  State<RequestPage> createState() => _RequestPageState();
}

class _RequestPageState extends State<RequestPage> {
  final name = TextEditingController(), phone = TextEditingController(), details = TextEditingController();
  String service = 'التصميم الجرافيكي';
  bool sending = false;
  final services = const ['التصميم الجرافيكي', 'تصميم الهوية التجارية', 'تصميم موقع إلكتروني', 'برمجة تطبيق أو برنامج', 'إدارة حسابات التواصل', 'خدمة أخرى'];

  @override
  void dispose() { name.dispose(); phone.dispose(); details.dispose(); super.dispose(); }

  Future<void> submit() async {
    if (name.text.trim().length < 2 || phone.text.trim().length < 7) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('يرجى إدخال الاسم ورقم تواصل صحيح.')));
      return;
    }
    if (supabaseKey.isEmpty) {
      await openWhatsApp('طلب خدمة جديد\nالاسم: ${name.text}\nالهاتف: ${phone.text}\nالخدمة: $service\nالتفاصيل: ${details.text}');
      return;
    }
    setState(() => sending = true);
    try {
      await Supabase.instance.client.from('app_requests').insert({
        'client_name': name.text.trim(), 'phone': phone.text.trim(),
        'service_name': service, 'details': details.text.trim(),
      });
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم إرسال طلبك بنجاح. سنتواصل معك قريباً.')));
      Navigator.pop(context);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('لم نتمكن من إرسال الطلب. حاول مرة أخرى أو تواصل عبر واتساب.')));
    } finally { if (mounted) setState(() => sending = false); }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: pale,
        appBar: AppBar(title: const Text('طلب خدمة جديدة', style: TextStyle(fontWeight: FontWeight.w900))),
        body: ListView(padding: const EdgeInsets.all(18), children: [
          const Text('خلّنا نبدأ فكرتك', style: TextStyle(color: navy, fontSize: 24, fontWeight: FontWeight.w900)),
          const SizedBox(height: 6),
          const Text('أدخل بياناتك وتفاصيل الخدمة المطلوبة.', style: TextStyle(color: Color(0xFF7789A0))),
          const SizedBox(height: 22),
          formField(name, 'الاسم الكامل', Icons.person_outline),
          const SizedBox(height: 13),
          formField(phone, 'رقم الهاتف / واتساب', Icons.phone_outlined, keyboard: TextInputType.phone),
          const SizedBox(height: 13),
          DropdownButtonFormField<String>(
            value: service, decoration: inputDecoration('الخدمة المطلوبة', Icons.work_outline),
            items: services.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
            onChanged: (v) => setState(() => service = v ?? service),
          ),
          const SizedBox(height: 13),
          TextField(controller: details, maxLines: 5, decoration: inputDecoration('تفاصيل الطلب (اختياري)', Icons.notes_outlined)),
          const SizedBox(height: 22),
          FilledButton(
            onPressed: sending ? null : submit,
            style: FilledButton.styleFrom(backgroundColor: blue, padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
            child: sending ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : const Text('إرسال الطلب', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 10),
          TextButton.icon(onPressed: () => openWhatsApp('مرحباً، أريد طلب خدمة من ALAA DESIGNER'), icon: const Icon(Icons.chat), label: const Text('أو أرسل طلبك عبر واتساب')),
        ]),
      );
}

Widget formField(TextEditingController controller, String label, IconData icon, {TextInputType? keyboard}) => TextField(
  controller: controller, keyboardType: keyboard, decoration: inputDecoration(label, icon),
);

InputDecoration inputDecoration(String label, IconData icon) => InputDecoration(
  labelText: label, prefixIcon: Icon(icon, color: blue),
  filled: true, fillColor: Colors.white,
  border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: Color(0xFFDCE8F4))),
  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: Color(0xFFDCE8F4))),
);

class SetupNotice extends StatelessWidget {
  const SetupNotice({super.key});
  @override
  Widget build(BuildContext context) => const EmptyNotice(text: 'سيظهر المحتوى المنشور هنا تلقائياً بعد ربط قاعدة البيانات وإضافة الخدمات من لوحة الإدارة.');
}

class EmptyNotice extends StatelessWidget {
  const EmptyNotice({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) => Center(child: Padding(padding: const EdgeInsets.all(28), child: Column(mainAxisSize: MainAxisSize.min, children: [
    Container(width: 70, height: 70, decoration: BoxDecoration(color: const Color(0xFFE3F3FF), borderRadius: BorderRadius.circular(24)), child: const Icon(Icons.auto_awesome, color: blue, size: 34)),
    const SizedBox(height: 15),
    Text(text, textAlign: TextAlign.center, style: const TextStyle(color: Color(0xFF75869C), height: 1.8)),
  ])));
}

Future<void> openWhatsApp(String message) async {
  final uri = Uri.parse('https://wa.me/$whatsappNumber?text=${Uri.encodeComponent(message)}');
  await launchUrl(uri, mode: LaunchMode.externalApplication);
}
