import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

const Color brandBlue = Color(0xFF1976D2);
const Color brandCyan = Color(0xFF29B6F6);
const Color brandNavy = Color(0xFF0A2855);
const Color brandSky = Color(0xFF4FC3F7);

void main() => runApp(const AlaaDesignerFreshApp());

class AlaaDesignerFreshApp extends StatelessWidget {
  const AlaaDesignerFreshApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ALAA DESIGNER',
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar'), Locale('en')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: brandBlue,
          primary: brandBlue,
          secondary: brandCyan,
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: const Color(0xFFF4F8FD),
        fontFamily: 'Roboto',
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: FreshHomeScreen(),
      ),
    );
  }
}

class FreshHomeScreen extends StatefulWidget {
  const FreshHomeScreen({super.key});

  @override
  State<FreshHomeScreen> createState() => _FreshHomeScreenState();
}

class _FreshHomeScreenState extends State<FreshHomeScreen> {
  int selectedIndex = 0;

  static const destinations = [
    ('الرئيسية', Icons.home_rounded),
    ('الخدمات', Icons.auto_awesome_rounded),
    ('الباقات', Icons.workspace_premium_rounded),
    ('العروض', Icons.local_offer_rounded),
    ('أعمالنا', Icons.grid_view_rounded),
    ('حسابي', Icons.person_outline_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    final current = destinations[selectedIndex].$1;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF4F8FD),
        titleSpacing: 20,
        title: const Row(
          children: [
            _BrandMark(),
            SizedBox(width: 11),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('ALAA DESIGNER',
                    style: TextStyle(
                      color: brandNavy,
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                      letterSpacing: .7,
                    )),
                Text('إبداع • تصميم • حلول رقمية',
                    style: TextStyle(color: Colors.blueGrey, fontSize: 10)),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none_rounded,
                color: brandNavy),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 280),
        child: selectedIndex == 0
            ? const _HomeContent(key: ValueKey('home'))
            : _ComingSoonPage(
                key: ValueKey(current),
                title: current,
              ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (value) =>
            setState(() => selectedIndex = value),
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFE2F3FF),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: destinations
            .map((item) => NavigationDestination(
                  icon: Icon(item.$2),
                  label: item.$1,
                ))
            .toList(),
      ),
    );
  }
}

class _BrandMark extends StatelessWidget {
  const _BrandMark();

  @override
  Widget build(BuildContext context) => Container(
        width: 43,
        height: 43,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [brandNavy, brandBlue, brandCyan],
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
          ),
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [
            BoxShadow(
              color: Color(0x332976D2),
              blurRadius: 12,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset('assets/alaa_logo.jpg', fit: BoxFit.cover),
        ),
      );
}

class _HomeContent extends StatelessWidget {
  const _HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 30),
      children: [
        Container(
          padding: const EdgeInsets.all(23),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            gradient: const LinearGradient(
              colors: [brandNavy, brandBlue, brandCyan],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x332976D2),
                blurRadius: 24,
                offset: Offset(0, 12),
              ),
            ],
          ),
          child: Stack(
            children: [
              Positioned(
                left: -20,
                top: -30,
                child: Container(
                  width: 130,
                  height: 130,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(.07),
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(.13),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: const Text(
                      'YOUR DIGITAL CREATIVE PARTNER',
                      style: TextStyle(
                          color: Colors.white, fontSize: 9, letterSpacing: 1),
                    ),
                  ),
                  const SizedBox(height: 19),
                  const Text(
                    'أفكارك تستحق\nحضوراً استثنائياً',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 29,
                      height: 1.4,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'نصنع لعلامتك التجارية تجربة بصرية ورقمية تليق بطموحك.',
                    style: TextStyle(
                        color: Color(0xFFE1F4FF), height: 1.8, fontSize: 13),
                  ),
                  const SizedBox(height: 19),
                  FilledButton(
                    onPressed: () {},
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: brandNavy,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 19, vertical: 13),
                    ),
                    child: const Text('اكتشف خدماتنا',
                        style: TextStyle(fontWeight: FontWeight.w800)),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 27),
        const Text('حلول إبداعية متكاملة',
            style: TextStyle(
                color: brandNavy, fontSize: 21, fontWeight: FontWeight.w900)),
        const SizedBox(height: 6),
        const Text('كل ما تحتاجه لبناء حضورك الرقمي في مكان واحد',
            style: TextStyle(color: Colors.blueGrey, fontSize: 12)),
        const SizedBox(height: 15),
        const _ServiceTile(
          icon: Icons.palette_outlined,
          title: 'التصميم والهوية البصرية',
          subtitle: 'هوية تميزك وتصاميم تترك أثراً',
        ),
        const _ServiceTile(
          icon: Icons.language_rounded,
          title: 'المواقع والحلول الرقمية',
          subtitle: 'مواقع عصرية وتجارب استخدام سلسة',
        ),
        const _ServiceTile(
          icon: Icons.phone_android_rounded,
          title: 'البرامج والتطبيقات',
          subtitle: 'أفكارك تتحول إلى حلول تقنية',
        ),
        const _ServiceTile(
          icon: Icons.campaign_outlined,
          title: 'التسويق وإدارة الحسابات',
          subtitle: 'حضور رقمي أقوى وتواصل أكثر فاعلية',
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: const Color(0xFFE3EDF7)),
          ),
          child: const Row(
            children: [
              Icon(Icons.rocket_launch_rounded, color: brandBlue, size: 30),
              SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('لديك فكرة؟ لنبدأ بتنفيذها',
                        style: TextStyle(
                            color: brandNavy, fontWeight: FontWeight.w900)),
                    SizedBox(height: 4),
                    Text('اطلب خدمتك ودع الباقي علينا.',
                        style: TextStyle(
                            color: Colors.blueGrey, fontSize: 11)),
                  ],
                ),
              ),
              Icon(Icons.arrow_back_ios_new_rounded,
                  color: brandBlue, size: 17),
            ],
          ),
        ),
      ],
    );
  }
}

class _ServiceTile extends StatelessWidget {
  const _ServiceTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(19),
          border: Border.all(color: const Color(0xFFE3EDF7)),
        ),
        child: Row(
          children: [
            Container(
              width: 47,
              height: 47,
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5FF),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Icon(icon, color: brandBlue, size: 24),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          color: brandNavy,
                          fontSize: 13,
                          fontWeight: FontWeight.w800)),
                  const SizedBox(height: 4),
                  Text(subtitle,
                      style: const TextStyle(
                          color: Colors.blueGrey, fontSize: 10)),
                ],
              ),
            ),
            const Icon(Icons.chevron_left_rounded, color: brandSky),
          ],
        ),
      );
}

class _ComingSoonPage extends StatelessWidget {
  const _ComingSoonPage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.auto_awesome_rounded,
                color: brandBlue, size: 48),
            const SizedBox(height: 12),
            Text(title,
                style: const TextStyle(
                    color: brandNavy,
                    fontSize: 23,
                    fontWeight: FontWeight.w900)),
            const SizedBox(height: 7),
            const Text('هذا القسم ضمن مراحل تجهيز التطبيق الجديد.',
                style: TextStyle(color: Colors.blueGrey, fontSize: 12)),
          ],
        ),
      );
}
