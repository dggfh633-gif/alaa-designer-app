import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

const supabaseUrl = 'https://rotdnxqytoxqbvfhsres.supabase.co';
const supabaseKey = String.fromEnvironment('SUPABASE_ANON_KEY');
const whatsappNumber = '967772101805';

const navy = Color(0xFF092B55);
const blue = Color(0xFF1678C8);
const sky = Color(0xFF61C5F2);
const gold = Color(0xFFF2BD35);
const ink = Color(0xFF123052);
const pale = Color(0xFFF2F8FD);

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
    debugShowCheckedModeBanner: false,
    title: 'ALAA DESIGNER',
    locale: const Locale('ar'),
    supportedLocales: const [Locale('ar'), Locale('en')],
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    theme: ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: pale,
      colorScheme: ColorScheme.fromSeed(seedColor: blue, brightness: Brightness.light, primary: blue, secondary: gold, surface: Colors.white),
      fontFamily: 'Roboto',
      appBarTheme: const AppBarTheme(backgroundColor: pale, foregroundColor: navy, elevation: 0),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFDCEEFF),
        labelTextStyle: WidgetStateProperty.resolveWith((s) => TextStyle(fontSize: 11, fontWeight: s.contains(WidgetState.selected) ? FontWeight.bold : FontWeight.w500, color: navy)),
      ),
    ),
    home: const HomeShell(),
  );
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});
  @override State<HomeShell> createState() => _HomeShellState();
}
class _HomeShellState extends State<HomeShell> {
  int index = 0;
  final pages = const [HomePage(), CatalogPage(table: 'app_services', title: 'خدماتنا', icon: Icons.design_services_rounded), CatalogPage(table: 'app_projects', title: 'معرض الأعمال', icon: Icons.grid_view_rounded), CatalogPage(table: 'app_packages', title: 'الباقات', icon: Icons.workspace_premium_rounded), CatalogPage(table: 'app_offers', title: 'العروض', icon: Icons.local_offer_rounded)];
  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      body: SafeArea(child: IndexedStack(index: index, children: pages)),
      bottomNavigationBar: NavigationBar(
        height: 70, selectedIndex: index, onDestinationSelected: (v) => setState(() => index = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home_rounded), label: 'الرئيسية'),
          NavigationDestination(icon: Icon(Icons.design_services_outlined), label: 'الخدمات'),
          NavigationDestination(icon: Icon(Icons.grid_view_outlined), label: 'الأعمال'),
          NavigationDestination(icon: Icon(Icons.workspace_premium_outlined), label: 'الباقات'),
          NavigationDestination(icon: Icon(Icons.local_offer_outlined), label: 'العروض'),
        ],
      ),
    ),
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(18, 14, 18, 28),
    children: [
      Row(children: [
        Container(width: 48, height: 48, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15), boxShadow: const [BoxShadow(color: Color(0x14092B55), blurRadius: 12)]), padding: const EdgeInsets.all(5), child: Image.asset('assets/logo.png', fit: BoxFit.contain)),
        const SizedBox(width: 12),
        const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('ALAA DESIGNER', style: TextStyle(color: navy, fontSize: 17, fontWeight: FontWeight.w900, letterSpacing: .5)), Text('إبداع يصنع هويتك الرقمية', style: TextStyle(color: Colors.black54, fontSize: 12))]),
        const Spacer(),
        IconButton.filledTonal(onPressed: () => openWhatsApp('مرحباً، أرغب بالتواصل مع ALAA DESIGNER'), icon: const Icon(Icons.chat_bubble_outline_rounded, color: navy)),
      ]),
      const SizedBox(height: 22),
      Container(
        padding: const EdgeInsets.all(23),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          gradient: const LinearGradient(colors: [Color(0xFF69C9F3), Color(0xFF197BC8), navy], begin: Alignment.topRight, end: Alignment.bottomLeft),
          boxShadow: const [BoxShadow(color: Color(0x33216DAA), blurRadius: 22, offset: Offset(0, 10))],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: Colors.white.withOpacity(.17), borderRadius: BorderRadius.circular(30)), child: const Text('حلول إبداعية وتقنية', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12))),
          const SizedBox(height: 18),
          const Text('خلّ علامتك التجارية\nتترك أثراً لا يُنسى', style: TextStyle(color: Colors.white, fontSize: 29, height: 1.4, fontWeight: FontWeight.w900)),
          const SizedBox(height: 10),
          const Text('نصمم لك حضوراً رقمياً مميزاً، من الفكرة إلى الإطلاق.', style: TextStyle(color: Color(0xFFEAF7FF), height: 1.8, fontSize: 14)),
          const SizedBox(height: 20),
          FilledButton.icon(
            style: FilledButton.styleFrom(backgroundColor: gold, foregroundColor: navy, padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13)),
            onPressed: () => openWhatsApp('مرحباً، أرغب بطلب خدمة من ALAA DESIGNER'),
            icon: const Icon(Icons.arrow_back_rounded), label: const Text('اطلب خدمتك الآن', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ]),
      ),
      const SizedBox(height: 25),
      const Text('ماذا نقدم لك؟', style: TextStyle(color: navy, fontSize: 21, fontWeight: FontWeight.w900)),
      const SizedBox(height: 13),
      const Wrap(spacing: 10, runSpacing: 10, children: [
        FeatureChip(icon: Icons.storefront_rounded, label: 'المتاجر الإلكترونية'),
        FeatureChip(icon: Icons.campaign_rounded, label: 'التسويق والإعلانات'),
        FeatureChip(icon: Icons.web_rounded, label: 'المواقع والتطبيقات'),
        FeatureChip(icon: Icons.palette_rounded, label: 'التصميم والهوية'),
        FeatureChip(icon: Icons.manage_accounts_rounded, label: 'إدارة الحسابات'),
      ]),
      const SizedBox(height: 25),
      Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22), border: Border.all(color: const Color(0xFFDDEBF7))),
        child: const Row(children: [
          Icon(Icons.auto_awesome_rounded, color: gold, size: 28), SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('أفكارك تستحق الأفضل', style: TextStyle(color: navy, fontWeight: FontWeight.bold, fontSize: 15)), SizedBox(height: 4), Text('تصفح خدماتنا وباقاتنا وأحدث أعمالنا من التطبيق.', style: TextStyle(color: Colors.black54, height: 1.6, fontSize: 12))])),
        ]),
      ),
      const SizedBox(height: 18),
      const Center(child: Text('ALAA DESIGNER  •  إبداع بهوية أصيلة', style: TextStyle(color: Colors.black38, fontSize: 11))),
    ],
  );
}

class FeatureChip extends StatelessWidget {
  const FeatureChip({super.key, required this.icon, required this.label});
  final IconData icon; final String label;
  @override Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: const Color(0xFFDCEAF6))),
    child: Row(mainAxisSize: MainAxisSize.min, children: [Icon(icon, color: blue, size: 18), const SizedBox(width: 7), Text(label, style: const TextStyle(color: ink, fontWeight: FontWeight.w600, fontSize: 12))]),
  );
}

class CatalogPage extends StatefulWidget {
  const CatalogPage({super.key, required this.table, required this.title, required this.icon});
  final String table; final String title; final IconData icon;
  @override State<CatalogPage> createState() => _CatalogPageState();
}
class _CatalogPageState extends State<CatalogPage> {
  late Future<List<Map<String, dynamic>>> future;
  @override void initState() { super.initState(); future = _loadRows(widget.table); }
  Future<void> refresh() async { setState(() => future = _loadRows(widget.table)); await future; }
  @override Widget build(BuildContext context) {
    if (supabaseKey.isEmpty) return _pageFrame(widget.title, _message('يلزم تمرير مفتاح Supabase العام عند بناء التطبيق لتفعيل المحتوى المباشر.'));
    return _pageFrame(widget.title, FutureBuilder<List<Map<String, dynamic>>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator(color: blue));
        if (snapshot.hasError) return _message('تعذر تحميل المحتوى حالياً. اسحب الشاشة للتحديث أو تحقق من اتصال قاعدة البيانات.');
        final rows = snapshot.data ?? [];
        if (rows.isEmpty) return _message('لا توجد عناصر منشورة حالياً. ستظهر هنا عند إضافتها من لوحة الإدارة.');
        return RefreshIndicator(
          onRefresh: refresh,
          child: ListView.builder(padding: const EdgeInsets.fromLTRB(16, 12, 16, 24), itemCount: rows.length, itemBuilder: (context, i) => _rowCard(context, rows[i], widget.icon)),
        );
      },
    ));
  }
}

Future<List<Map<String, dynamic>>> _loadRows(String table) async {
  final data = await Supabase.instance.client.from(table).select().limit(100);
  return (data as List).whereType<Map<String, dynamic>>().toList();
}

Widget _pageFrame(String title, Widget body) => Column(children: [
  Padding(padding: const EdgeInsets.fromLTRB(20, 17, 20, 12), child: Row(children: [
    Container(width: 38, height: 38, decoration: BoxDecoration(color: const Color(0xFFDDEEFF), borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.auto_awesome_rounded, color: blue)),
    const SizedBox(width: 11), Text(title, style: const TextStyle(color: navy, fontSize: 22, fontWeight: FontWeight.w900)),
  ])),
  Expanded(child: body),
]);
Widget _message(String text) => Center(child: Padding(padding: const EdgeInsets.all(28), child: Text(text, textAlign: TextAlign.center, style: const TextStyle(color: Colors.black54, height: 1.9))));
Widget _rowCard(BuildContext context, Map<String, dynamic> row, IconData icon) {
  final title = (row['title'] ?? row['name'] ?? row['service_name'] ?? 'عنصر من ALAA DESIGNER').toString();
  final description = (row['description'] ?? row['details'] ?? '').toString();
  final imageUrl = (row['image_url'] ?? row['image'] ?? '').toString().trim();
  return Card(
    color: Colors.white, elevation: 1, shadowColor: const Color(0x14092B55),
    margin: const EdgeInsets.only(bottom: 14),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20), side: const BorderSide(color: Color(0xFFE2EDF7))),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: () => showModalBottomSheet(context: context, isScrollControlled: true, backgroundColor: Colors.white, shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))), builder: (_) => _detailsSheet(context, title, description, imageUrl)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (imageUrl.isNotEmpty) Image.network(imageUrl, height: 170, width: double.infinity, fit: BoxFit.cover, errorBuilder: (_, __, ___) => _imageFallback(icon))
        else _imageFallback(icon),
        Padding(padding: const EdgeInsets.fromLTRB(16, 14, 16, 16), child: Row(children: [
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(color: navy, fontWeight: FontWeight.w900, fontSize: 16)),
            if (description.isNotEmpty) ...[const SizedBox(height: 6), Text(description, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.black54, height: 1.6, fontSize: 12))],
          ])),
          const Icon(Icons.arrow_back_ios_new_rounded, size: 16, color: blue),
        ])),
      ]),
    ),
  );
}
Widget _imageFallback(IconData icon) => Container(height: 125, width: double.infinity, decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFFE4F5FF), Color(0xFFD4E8FA)])), child: Icon(icon, size: 48, color: blue));

Widget _detailsSheet(BuildContext context, String title, String description, String imageUrl) => SafeArea(
  child: Padding(padding: const EdgeInsets.fromLTRB(20, 12, 20, 24), child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
    Center(child: Container(width: 42, height: 4, decoration: BoxDecoration(color: Colors.black12, borderRadius: BorderRadius.circular(8)))),
    const SizedBox(height: 18),
    if (imageUrl.isNotEmpty) ClipRRect(borderRadius: BorderRadius.circular(18), child: Image.network(imageUrl, height: 180, width: double.infinity, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const SizedBox.shrink())),
    Text(title, style: const TextStyle(color: navy, fontSize: 21, fontWeight: FontWeight.w900)),
    if (description.isNotEmpty) Padding(padding: const EdgeInsets.only(top: 10), child: Text(description, style: const TextStyle(color: Colors.black54, height: 1.8))),
    const SizedBox(height: 20),
    SizedBox(width: double.infinity, child: FilledButton.icon(onPressed: () => openWhatsApp('مرحباً، أرغب بالاستفسار عن: $title'), icon: const Icon(Icons.chat_rounded), label: const Text('استفسر عبر واتساب'), style: FilledButton.styleFrom(backgroundColor: navy, padding: const EdgeInsets.all(14)))),
  ])),
);

Future<void> openWhatsApp(String message) async {
  final uri = Uri.parse('https://wa.me/$whatsappNumber?text=${Uri.encodeComponent(message)}');
  await launchUrl(uri, mode: LaunchMode.externalApplication);
}
