import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

const supabaseUrl = 'https://rotdnxqytoxqbvfhsres.supabase.co';
const supabaseKey = String.fromEnvironment('SUPABASE_ANON_KEY');
const whatsappNumber = '967772101805';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (supabaseKey.isNotEmpty) {
    await Supabase.initialize(
      url: supabaseUrl,
      anonKey: supabaseKey,
    );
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
          brightness: Brightness.dark,
          scaffoldBackgroundColor: const Color(0xFF071426),
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFFE7B943),
            brightness: Brightness.dark,
            primary: const Color(0xFFE7B943),
            secondary: const Color(0xFF55B9F3),
            surface: const Color(0xFF10243D),
          ),
          fontFamily: 'Roboto',
        ),
        home: const HomeShell(),
      );
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int index = 0;

  final pages = const [
    HomePage(),
    CatalogPage(
      table: 'app_services',
      title: 'خدماتنا',
      icon: Icons.design_services,
    ),
    CatalogPage(
      table: 'app_projects',
      title: 'معرض الأعمال',
      icon: Icons.grid_view,
    ),
    CatalogPage(
      table: 'app_packages',
      title: 'الباقات',
      icon: Icons.workspace_premium,
    ),
    CatalogPage(
      table: 'app_offers',
      title: 'العروض',
      icon: Icons.local_offer,
    ),
  ];

  @override
  Widget build(BuildContext context) => Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          body: SafeArea(child: pages[index]),
          bottomNavigationBar: NavigationBar(
            selectedIndex: index,
            backgroundColor: const Color(0xFF0C1D32),
            indicatorColor: const Color(0x33E7B943),
            onDestinationSelected: (v) => setState(() => index = v),
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'الرئيسية',
              ),
              NavigationDestination(
                icon: Icon(Icons.design_services_outlined),
                label: 'الخدمات',
              ),
              NavigationDestination(
                icon: Icon(Icons.grid_view_outlined),
                label: 'الأعمال',
              ),
              NavigationDestination(
                icon: Icon(Icons.workspace_premium_outlined),
                label: 'الباقات',
              ),
              NavigationDestination(
                icon: Icon(Icons.local_offer_outlined),
                label: 'العروض',
              ),
            ],
          ),
        ),
      );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 16),
          Center(
            child: Image.asset(
              'assets/logo.png',
              height: 112,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              gradient: const LinearGradient(
                colors: [Color(0xFF153B65), Color(0xFF09182B)],
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
              ),
              border: Border.all(color: const Color(0x66E7B943)),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x332F9FE0),
                  blurRadius: 28,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ALAA DESIGNER',
                  style: TextStyle(
                    color: Color(0xFFE7B943),
                    fontSize: 15,
                    letterSpacing: 2,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 14),
                Text(
                  'خلّ علامتك التجارية\nتترك أثراً لا يُنسى',
                  style: TextStyle(
                    fontSize: 29,
                    height: 1.4,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  'حلول إبداعية للتصميم والهوية الرقمية والتقنية.',
                  style: TextStyle(
                    color: Colors.white70,
                    height: 1.7,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          const Text(
            'اكتشف عالمنا',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          const Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              FeatureChip(icon: Icons.brush, label: 'تصميم إبداعي'),
              FeatureChip(icon: Icons.language, label: 'تصميم مواقع'),
              FeatureChip(icon: Icons.phone_android, label: 'تطبيقات وبرامج'),
              FeatureChip(icon: Icons.campaign, label: 'إدارة حسابات'),
            ],
          ),
          const SizedBox(height: 28),
          FilledButton.icon(
            onPressed: () => openWhatsApp(
              'مرحباً، أرغب بالاستفسار عن خدمات ALAA DESIGNER',
            ),
            icon: const Icon(Icons.chat),
            label: const Padding(
              padding: EdgeInsets.all(13),
              child: Text('تواصل معنا عبر واتساب'),
            ),
          ),
        ],
      );
}

class FeatureChip extends StatelessWidget {
  const FeatureChip({
    super.key,
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) => Chip(
        avatar: Icon(
          icon,
          size: 18,
          color: const Color(0xFFE7B943),
        ),
        label: Text(label),
        backgroundColor: const Color(0xFF10243D),
        side: BorderSide(
          color: Colors.white.withOpacity(.08),
        ),
      );
}

class CatalogPage extends StatelessWidget {
  const CatalogPage({
    super.key,
    required this.table,
    required this.title,
    required this.icon,
  });

  final String table;
  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    if (supabaseKey.isEmpty) {
      return _emptySetup(title);
    }

    return FutureBuilder<List<Map<String, dynamic>>>(
      future: _loadRows(table),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return _pageFrame(
            title,
            const Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        // التعديل: إظهار الخطأ الحقيقي من Supabase
        if (snapshot.hasError) {
          return _pageFrame(
            title,
            _message('خطأ Supabase:\n${snapshot.error}'),
          );
        }

        final rows = snapshot.data ?? [];

        if (rows.isEmpty && table == 'app_services') {
          final defaults = _defaultServices;
          return _pageFrame(
            title,
            GridView.builder(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 14,
                childAspectRatio: 1.12,
              ),
              itemCount: defaults.length,
              itemBuilder: (context, i) => _serviceCard(defaults[i], _serviceIcon(defaults[i]['title'] as String)),
            ),
          );
        }

        if (rows.isEmpty) {
          return _pageFrame(
            title,
            _message(
              'لا توجد عناصر منشورة حالياً. ستظهر التحديثات هنا عند إضافتها من لوحة الإدارة.',
            ),
          );
        }

        if (table == 'app_services') {
          return _pageFrame(
            title,
            Column(
              children: [
                _servicesBanner(),
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: .82,
                    ),
                    itemCount: rows.length,
                    itemBuilder: (context, i) => _serviceCard(rows[i], _serviceIcon((rows[i]['title'] ?? rows[i]['name'] ?? rows[i]['service_name'] ?? '').toString())),
                  ),
                ),
              ],
            ),
          );
        }

        return _pageFrame(
          title,
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: rows.length,
            itemBuilder: (context, i) => _rowCard(rows[i], icon),
          ),
        );
      },
    );
  }

  Widget _emptySetup(String title) => _pageFrame(
        title,
        _message(
          'ملفات التطبيق جاهزة. يلزم تمرير مفتاح Supabase العام عند البناء لتفعيل المحتوى المباشر.',
        ),
      );
}

Future<List<Map<String, dynamic>>> _loadRows(String table) async {
  final data = await Supabase.instance.client
      .from(table)
      .select()
      .limit(100);

  return (data as List)
      .whereType<Map<String, dynamic>>()
      .toList();
}

Widget _pageFrame(String title, Widget body) => Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 10),
          child: Row(
            children: [
              const Icon(
                Icons.auto_awesome,
                color: Color(0xFFE7B943),
              ),
              const SizedBox(width: 10),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        Expanded(child: body),
      ],
    );

Widget _message(String text) => Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white70,
            height: 1.8,
          ),
        ),
      ),
    );

Widget _servicesBanner() => Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          colors: [Color(0xFF174D86), Color(0xFF07172F)],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        border: Border.all(color: const Color(0x66E7B943)),
        boxShadow: const [BoxShadow(color: Color(0x332F9FE0), blurRadius: 18)],
      ),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('خلّ علامتك التجارية', style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w800)),
                Text('ما تُنسى...', style: TextStyle(color: Color(0xFFFFD34F), fontSize: 24, fontWeight: FontWeight.w900)),
                Text('حلول إبداعية تصنع حضورك', style: TextStyle(color: Colors.white70, fontSize: 11)),
              ],
            ),
          ),
          Image.asset('assets/logo.png', width: 78, height: 68, fit: BoxFit.contain),
        ],
      ),
    );

const List<Map<String, dynamic>> _defaultServices = [
  {'title': 'تصميم الشعارات والهويات التجارية', 'description': 'هوية بصرية تميّز علامتك وتبقى في الذاكرة.'},
  {'title': 'تصميم الإعلانات والمنشورات', 'description': 'تصاميم جذابة توصل رسالتك بوضوح.'},
  {'title': 'تصميم المواقع الإلكترونية', 'description': 'مواقع عصرية بتجربة استخدام سهلة.'},
  {'title': 'تصميم وبرمجة التطبيقات', 'description': 'أفكارك تتحول إلى تطبيقات عملية.'},
  {'title': 'تصميم البرامج والأنظمة', 'description': 'حلول رقمية تساعدك على تنظيم عملك.'},
  {'title': 'إدارة حسابات التواصل الاجتماعي', 'description': 'حضور رقمي منظم ومحتوى مستمر.'},
  {'title': 'تصميم المطبوعات والبروشورات', 'description': 'مطبوعات احترافية بهوية متناسقة.'},
  {'title': 'المونتاج وتصميم الفيديوهات', 'description': 'محتوى مرئي إبداعي يلفت الانتباه.'},
];

IconData _serviceIcon(String title) {
  if (title.contains('شعار') || title.contains('هوية')) return Icons.auto_awesome;
  if (title.contains('إعلان') || title.contains('منشور')) return Icons.campaign;
  if (title.contains('موقع')) return Icons.language;
  if (title.contains('تطبيق')) return Icons.phone_iphone;
  if (title.contains('برامج') || title.contains('أنظمة')) return Icons.code;
  if (title.contains('حسابات')) return Icons.groups;
  if (title.contains('مطبوعات') || title.contains('بروشور')) return Icons.print;
  if (title.contains('فيديو') || title.contains('مونتاج')) return Icons.movie;
  return Icons.design_services;
}


String? _serviceImageFile(String title) {
  if (title.contains('موقع')) return '01-web-design.jpg';
  if (title.contains('شعار') || title.contains('هوية')) return '04-brand-identity.jpg';
  if (title.contains('إعلان') || title.contains('منشور')) return '05-advertising.jpg';
  if (title.contains('حسابات')) return '03-social-media.jpg';
  if (title.contains('مطبوعات') || title.contains('بروشور')) return '06-print-design.jpg';
  if (title.contains('فيديو') || title.contains('مونتاج')) return '07-video-editing.jpg';
  if (title.contains('تطبيق')) return '08-software-development.jpg';
  if (title.contains('برامج') || title.contains('أنظمة')) return '02-graphic-design.jpg';
  return null;
}

Widget _serviceCard(Map<String, dynamic> row, IconData icon) {
  final title = (row['title'] ??
          row['name'] ??
          row['service_name'] ??
          'خدمة ALAA DESIGNER')
      .toString();
  final description =
      (row['description'] ?? row['details'] ?? '').toString();
  final storedImageUrl = (row['image_url'] ??
          row['image'] ??
          row['image_path'] ??
          row['photo_url'] ??
          row['cover_url'] ??
          '')
      .toString()
      .trim();
  final imageFile = _serviceImageFile(title);
  final imageUrl = storedImageUrl.startsWith('http')
      ? storedImageUrl
      : (supabaseKey.isNotEmpty && imageFile != null
          ? Supabase.instance.client.storage
              .from('app-media')
              .getPublicUrl(imageFile)
          : '');

  return Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      gradient: const LinearGradient(
        colors: [Color(0xFF123C70), Color(0xFF06152C)],
        begin: Alignment.topRight,
        end: Alignment.bottomLeft,
      ),
      border: Border.all(color: const Color(0xFFE7B943), width: 1.15),
      boxShadow: const [
        BoxShadow(
          color: Color(0x442F9FE0),
          blurRadius: 15,
          offset: Offset(0, 5),
        ),
      ],
    ),
    clipBehavior: Clip.antiAlias,
    child: Row(
      children: [
        Expanded(
          flex: 5,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF287AB6), Color(0xFF071A35)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Icon(icon, size: 42, color: const Color(0xFFFFD34F)),
              ),
              if (imageUrl.startsWith('http'))
                Image.network(
                  imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                ),
              Positioned(
                right: -18,
                top: 0,
                bottom: 0,
                child: Container(
                  width: 34,
                  decoration: BoxDecoration(
                    border: Border(
                      right: BorderSide(
                        color: const Color(0xFFFFD34F).withOpacity(.8),
                        width: 2,
                      ),
                    ),
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          flex: 5,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(9, 8, 10, 8),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 13,
                    height: 1.35,
                  ),
                ),
                if (description.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 10,
                      height: 1.3,
                    ),
                  ),
                ],
                const SizedBox(height: 7),
                Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    width: 27,
                    height: 27,
                    decoration: const BoxDecoration(
                      color: Color(0xFFFFC928),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.chevron_left,
                      color: Color(0xFF071426),
                      size: 22,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

Widget _rowCard(Map<String, dynamic> row, IconData icon) {
  final title = (row['title'] ??
          row['name'] ??
          row['service_name'] ??
          'عنصر من ALAA DESIGNER')
      .toString();

  final description =
      (row['description'] ?? row['details'] ?? '').toString();

  return Card(
    color: const Color(0xFF10243D),
    margin: const EdgeInsets.only(bottom: 12),
    child: ListTile(
      leading: Icon(
        icon,
        color: const Color(0xFFE7B943),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: description.isEmpty
          ? null
          : Text(
              description,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
      trailing: const Icon(
        Icons.arrow_back_ios_new,
        size: 15,
      ),
    ),
  );
}

Future<void> openWhatsApp(String message) async {
  final uri = Uri.parse(
    'https://wa.me/$whatsappNumber?text=${Uri.encodeComponent(message)}',
  );

  await launchUrl(
    uri,
    mode: LaunchMode.externalApplication,
  );
}
