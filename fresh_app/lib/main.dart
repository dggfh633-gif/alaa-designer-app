import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'backend/supabase_config.dart';

const brandBlue = Color(0xFF1976D2);
const brandCyan = Color(0xFF29B6F6);
const brandNavy = Color(0xFF0A2855);
const brandSky = Color(0xFF4FC3F7);
const pageBg = Color(0xFFF4F8FD);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseConfig.initialize();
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
          colorScheme: ColorScheme.fromSeed(seedColor: brandBlue),
          scaffoldBackgroundColor: pageBg,
          fontFamily: 'Roboto',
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
  int index = 0;
  static const tabs = [
    ('الرئيسية', Icons.home_rounded),
    ('الخدمات', Icons.auto_awesome_rounded),
    ('الباقات', Icons.workspace_premium_rounded),
    ('العروض', Icons.local_offer_rounded),
    ('أعمالنا', Icons.grid_view_rounded),
    ('حسابي', Icons.person_outline_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(onNavigate: (i) => setState(() => index = i)),
      const ServicesPage(),
      const PackagesPage(),
      const OffersPage(),
      const PortfolioPage(),
      const AccountPage(),
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: pageBg,
        titleSpacing: 18,
        title: Row(children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset('assets/alaa_logo.jpg',
                width: 54, height: 54, fit: BoxFit.contain),
          ),
          const SizedBox(width: 10),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('ALAA DESIGNER',
                  style: TextStyle(
                      color: brandNavy,
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                      letterSpacing: .5)),
              Text('إبداع • تصميم • حلول رقمية',
                  style: TextStyle(color: Colors.blueGrey, fontSize: 10)),
            ],
          ),
        ]),
        actions: [
          IconButton(
            onPressed: () => _notice(context, 'ستتوفر الإشعارات قريباً'),
            icon: const Icon(Icons.notifications_none_rounded,
                color: brandNavy),
          ),
        ],
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: KeyedSubtree(key: ValueKey(index), child: pages[index]),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (v) => setState(() => index = v),
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFE2F3FF),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: tabs
            .map((t) => NavigationDestination(icon: Icon(t.$2), label: t.$1))
            .toList(),
      ),
    );
  }
}

void _notice(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.onNavigate});
  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.fromLTRB(18, 10, 18, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(26),
              gradient: const LinearGradient(
                  colors: [brandNavy, brandBlue, brandCyan],
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft),
              boxShadow: const [
                BoxShadow(
                    color: Color(0x332976D2),
                    blurRadius: 22,
                    offset: Offset(0, 10))
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    height: 132,
                    width: 220,
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16)),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset('assets/alaa_logo.jpg',
                          fit: BoxFit.contain),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                const Text('أفكارك تستحق\nحضوراً استثنائياً',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 27,
                        height: 1.35,
                        fontWeight: FontWeight.w900)),
                const SizedBox(height: 8),
                const Text(
                    'نصنع لعلامتك التجارية تجربة بصرية ورقمية تليق بطموحك.',
                    style: TextStyle(
                        color: Color(0xFFE1F4FF), height: 1.8, fontSize: 13)),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () => onNavigate(1),
                  style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: brandNavy),
                  child: const Text('اكتشف خدماتنا',
                      style: TextStyle(fontWeight: FontWeight.w800)),
                )
              ],
            ),
          ),
          const SizedBox(height: 25),
          const SectionHeading(title: 'حلول إبداعية متكاملة',
              subtitle: 'كل ما تحتاجه لبناء حضورك الرقمي في مكان واحد'),
          const SizedBox(height: 12),
          const ServiceCard(icon: Icons.palette_outlined,
              title: 'التصميم والهوية البصرية',
              description: 'هويات مميزة وتصاميم تترك أثراً'),
          const ServiceCard(icon: Icons.language_rounded,
              title: 'المواقع والحلول الرقمية',
              description: 'مواقع عصرية وتجارب استخدام سلسة'),
          const ServiceCard(icon: Icons.phone_android_rounded,
              title: 'البرامج والتطبيقات',
              description: 'أفكارك تتحول إلى حلول تقنية'),
          const ServiceCard(icon: Icons.campaign_outlined,
              title: 'التسويق وإدارة الحسابات',
              description: 'حضور رقمي أقوى وتواصل أكثر فاعلية'),
          const SizedBox(height: 14),
          ActionBanner(
              title: 'اكتشف باقاتنا',
              subtitle: 'حلول متنوعة تناسب احتياج مشروعك',
              icon: Icons.workspace_premium_rounded,
              onTap: () => onNavigate(2)),
          const SizedBox(height: 10),
          ActionBanner(
              title: 'شاهد أحدث أعمالنا',
              subtitle: 'نماذج من الإبداع الذي نقدمه',
              icon: Icons.auto_awesome_mosaic_rounded,
              onTap: () => onNavigate(4)),
        ],
      );
}

class SectionHeading extends StatelessWidget {
  const SectionHeading({super.key, required this.title, required this.subtitle});
  final String title;
  final String subtitle;
  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(
              color: brandNavy, fontSize: 21, fontWeight: FontWeight.w900)),
          const SizedBox(height: 5),
          Text(subtitle,
              style: const TextStyle(color: Colors.blueGrey, fontSize: 12)),
        ],
      );
}

class ServiceCard extends StatelessWidget {
  const ServiceCard({super.key, required this.icon,
      required this.title, required this.description});
  final IconData icon;
  final String title;
  final String description;
  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFE3EDF7))),
        child: Row(children: [
          Container(
            width: 48, height: 48,
            decoration: BoxDecoration(
                color: const Color(0xFFE8F5FF),
                borderRadius: BorderRadius.circular(15)),
            child: Icon(icon, color: brandBlue, size: 25),
          ),
          const SizedBox(width: 13),
          Expanded(child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(
                    color: brandNavy, fontSize: 13,
                    fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Text(description, style: const TextStyle(
                    color: Colors.blueGrey, fontSize: 11)),
              ])),
          const Icon(Icons.chevron_left_rounded, color: brandSky),
        ]),
      );
}

class ServicesPage extends StatefulWidget {
  const ServicesPage({super.key});
  @override
  State<ServicesPage> createState() => _ServicesPageState();
}

class _ServicesPageState extends State<ServicesPage> {
  Future<List<Map<String, dynamic>>>? _servicesFuture;

  @override
  void initState() {
    super.initState();
    _loadServices();
  }

  void _loadServices() {
    final client = SupabaseConfig.client;
    setState(() {
      _servicesFuture = client == null
          ? Future.error('تعذر الاتصال بقاعدة البيانات. تحقق من إعدادات الاتصال.')
          : client
              .from('app_services')
              .select('id,title,description,image_url,is_active,sort_order')
              .eq('is_active', true)
              .order('sort_order')
              .then((rows) => List<Map<String, dynamic>>.from(rows));
    });
  }

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const SectionHeading(
              title: 'خدماتنا',
              subtitle: 'نحوّل أفكارك إلى حضور بصري ورقمي مميز'),
          const SizedBox(height: 16),
          FutureBuilder<List<Map<String, dynamic>>>(
            future: _servicesFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Padding(
                  padding: EdgeInsets.all(36),
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              if (snapshot.hasError) {
                return InfoCard(
                  icon: Icons.cloud_off_rounded,
                  title: 'تعذر تحميل الخدمات',
                  subtitle: 'تحقق من اتصال الإنترنت وإعدادات قاعدة البيانات، ثم أعد المحاولة.',
                );
              }
              final services = snapshot.data ?? [];
              if (services.isEmpty) {
                return const InfoCard(
                  icon: Icons.inbox_outlined,
                  title: 'لا توجد خدمات منشورة حالياً',
                  subtitle: 'ستظهر الخدمات هنا عند إضافتها وتفعيلها من قاعدة البيانات.',
                );
              }
              return Column(
                children: services.map((service) {
                  final title = (service['title'] ?? '').toString();
                  final description = (service['description'] ?? '').toString();
                  final imageUrl = (service['image_url'] ?? '').toString();
                  if (imageUrl.isNotEmpty) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: const Color(0xFFE3EDF7)),
                      ),
                      child: Row(children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            imageUrl,
                            width: 54,
                            height: 54,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => const Icon(
                                Icons.image_not_supported_outlined,
                                color: brandBlue, size: 34),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(title, style: const TextStyle(
                                color: brandNavy, fontWeight: FontWeight.w800)),
                            const SizedBox(height: 4),
                            Text(description, style: const TextStyle(
                                color: Colors.blueGrey, fontSize: 11)),
                          ],
                        )),
                      ]),
                    );
                  }
                  return ServiceCard(
                    icon: Icons.auto_awesome_rounded,
                    title: title,
                    description: description,
                  );
                }).toList(),
              );
            },
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: _loadServices,
            icon: const Icon(Icons.refresh_rounded),
            label: const Text('تحديث الخدمات'),
          ),
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: () => _requestDialog(context, 'طلب خدمة'),
            icon: const Icon(Icons.send_rounded),
            label: const Text('اطلب خدمتك الآن'),
          ),
        ],
      );
}

class PackagesPage extends StatelessWidget {
  const PackagesPage({super.key});
  static const packages = [
    ('باقة الانطلاقة الرقمية', 'للمشاريع الناشئة وبداية حضور احترافي',
        Icons.rocket_launch_rounded, 'تفاصيل الباقة عند الطلب'),
    ('باقة الهوية المتكاملة', 'لبناء علامة تجارية واضحة ومميزة',
        Icons.workspace_premium_rounded, 'تفاصيل الباقة عند الطلب'),
    ('باقة الحضور الرقمي', 'لتطوير حضورك عبر المنصات الرقمية',
        Icons.public_rounded, 'تفاصيل الباقة عند الطلب'),
  ];
  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const SectionHeading(title: 'باقاتنا',
              subtitle: 'اختر الباقة الأقرب لاحتياج مشروعك'),
          const SizedBox(height: 16),
          ...packages.map((p) => Container(
                margin: const EdgeInsets.only(bottom: 14),
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: const Color(0xFFDCEBFA)),
                    boxShadow: const [BoxShadow(
                        color: Color(0x0D0A2855),
                        blurRadius: 14, offset: Offset(0, 5))]),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 52, height: 52,
                      decoration: BoxDecoration(
                          gradient: const LinearGradient(
                              colors: [brandBlue, brandCyan]),
                          borderRadius: BorderRadius.circular(16)),
                      child: Icon(p.$3, color: Colors.white, size: 27),
                    ),
                    const SizedBox(height: 14),
                    Text(p.$1, style: const TextStyle(
                        color: brandNavy, fontSize: 18,
                        fontWeight: FontWeight.w900)),
                    const SizedBox(height: 6),
                    Text(p.$2, style: const TextStyle(
                        color: Colors.blueGrey, fontSize: 12)),
                    const SizedBox(height: 13),
                    Row(children: [
                      const Icon(Icons.info_outline,
                          size: 17, color: brandBlue),
                      const SizedBox(width: 6),
                      Text(p.$4, style: const TextStyle(
                          color: brandBlue, fontWeight: FontWeight.w700,
                          fontSize: 12)),
                    ]),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () => _requestDialog(context, p.$1),
                        child: const Text('استفسر عن الباقة'),
                      ),
                    )
                  ],
                ),
              )),
        ],
      );
}

class OffersPage extends StatelessWidget {
  const OffersPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const SectionHeading(title: 'العروض والتخفيضات',
              subtitle: 'عروض استثنائية، وفرص مميزة'),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: const LinearGradient(
                    colors: [brandNavy, brandBlue, brandCyan],
                    begin: Alignment.topRight, end: Alignment.bottomLeft)),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.local_offer_rounded,
                    color: Colors.white, size: 36),
                SizedBox(height: 16),
                Text('ترقبوا عروضنا القادمة',
                    style: TextStyle(color: Colors.white,
                        fontSize: 22, fontWeight: FontWeight.w900)),
                SizedBox(height: 8),
                Text('نعمل على تجهيز عروض مميزة لخدمات التصميم والحلول الرقمية.',
                    style: TextStyle(color: Color(0xFFE1F4FF),
                        height: 1.8, fontSize: 13)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const InfoCard(
              icon: Icons.notifications_active_outlined,
              title: 'ابقَ على اطلاع',
              subtitle: 'ستظهر العروض النشطة هنا عند إضافتها من لوحة الإدارة.'),
        ],
      );
}

class PortfolioPage extends StatelessWidget {
  const PortfolioPage({super.key});
  static const works = [
    (Icons.storefront_rounded, 'الهويات التجارية'),
    (Icons.ads_click_rounded, 'التصاميم الإعلانية'),
    (Icons.web_rounded, 'المواقع الإلكترونية'),
    (Icons.phone_iphone_rounded, 'التطبيقات والواجهات'),
  ];
  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const SectionHeading(title: 'معرض أعمالنا',
              subtitle: 'مساحة لعرض نماذج من مشاريعنا الإبداعية'),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: works.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, crossAxisSpacing: 12,
                mainAxisSpacing: 12, childAspectRatio: .95),
            itemBuilder: (context, i) => Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFDCEBFA))),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 68, height: 68,
                    decoration: BoxDecoration(
                        gradient: const LinearGradient(
                            colors: [brandNavy, brandBlue, brandCyan]),
                        borderRadius: BorderRadius.circular(20)),
                    child: Icon(works[i].$1,
                        color: Colors.white, size: 34),
                  ),
                  const SizedBox(height: 12),
                  Text(works[i].$2, textAlign: TextAlign.center,
                      style: const TextStyle(color: brandNavy,
                          fontWeight: FontWeight.w800, fontSize: 13)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          const Text('سيتم عرض صور المشاريع الفعلية عند ربط معرض الأعمال.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.blueGrey, fontSize: 11)),
        ],
      );
}

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const SectionHeading(title: 'حسابي',
              subtitle: 'تواصل معنا وابدأ طلبك بسهولة'),
          const SizedBox(height: 18),
          const InfoCard(icon: Icons.person_outline_rounded,
              title: 'ملف العميل',
              subtitle: 'يمكن تفعيل الحسابات ومتابعة الطلبات بعد ربط قاعدة البيانات.'),
          const SizedBox(height: 10),
          const InfoCard(icon: Icons.receipt_long_outlined,
              title: 'طلباتي',
              subtitle: 'ستظهر طلباتك وحالة تنفيذها في هذا القسم.'),
          const SizedBox(height: 10),
          const InfoCard(icon: Icons.support_agent_rounded,
              title: 'الدعم والتواصل',
              subtitle: 'يسعدنا استقبال استفساراتك وطلباتك.'),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () => _requestDialog(context, 'طلب جديد'),
            icon: const Icon(Icons.add_circle_outline),
            label: const Text('إنشاء طلب خدمة'),
          ),
        ],
      );
}

class InfoCard extends StatelessWidget {
  const InfoCard({super.key, required this.icon,
      required this.title, required this.subtitle});
  final IconData icon;
  final String title;
  final String subtitle;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFE3EDF7))),
        child: Row(children: [
          Icon(icon, color: brandBlue, size: 27),
          const SizedBox(width: 12),
          Expanded(child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(
                    color: brandNavy, fontWeight: FontWeight.w800)),
                const SizedBox(height: 5),
                Text(subtitle, style: const TextStyle(
                    color: Colors.blueGrey, fontSize: 11, height: 1.6)),
              ])),
        ]),
      );
}

class ActionBanner extends StatelessWidget {
  const ActionBanner({super.key, required this.title,
      required this.subtitle, required this.icon, required this.onTap});
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFFE3EDF7))),
          child: Row(children: [
            Icon(icon, color: brandBlue, size: 28),
            const SizedBox(width: 12),
            Expanded(child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(
                      color: brandNavy, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 3),
                  Text(subtitle, style: const TextStyle(
                      color: Colors.blueGrey, fontSize: 11)),
                ])),
            const Icon(Icons.arrow_back_ios_new_rounded,
                color: brandBlue, size: 16),
          ]),
        ),
      );
}

void _requestDialog(BuildContext context, String subject) {
  final name = TextEditingController();
  final details = TextEditingController();
  showDialog(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(subject, style: const TextStyle(
          color: brandNavy, fontWeight: FontWeight.w900)),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(controller: name,
              decoration: const InputDecoration(
                  labelText: 'الاسم', border: OutlineInputBorder())),
          const SizedBox(height: 10),
          TextField(controller: details, maxLines: 3,
              decoration: const InputDecoration(
                  labelText: 'تفاصيل الطلب',
                  border: OutlineInputBorder())),
          const SizedBox(height: 8),
          const Text('نموذج أولي: سيتم حفظ وإرسال الطلب بعد ربط قاعدة البيانات.',
              style: TextStyle(color: Colors.blueGrey, fontSize: 10)),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(dialogContext),
            child: const Text('إغلاق')),
        FilledButton(
          onPressed: () {
            Navigator.pop(dialogContext);
            _notice(context, 'واجهة الطلب جاهزة، وسيتم تفعيل الإرسال بعد ربط قاعدة البيانات.');
          },
          child: const Text('إرسال'),
        ),
      ],
    ),
  );
}
