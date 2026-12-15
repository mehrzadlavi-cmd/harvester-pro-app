
import 'package:flutter/material.dart';

void main() => runApp(const HarvesterProApp());

const ink = Color(0xFF172B24);
const green = Color(0xFF237A52);
const pale = Color(0xFFF3F6F2);
const gold = Color(0xFFE2A83B);

class HarvesterProApp extends StatelessWidget {
  const HarvesterProApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'HARVESTER PRO',
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: green, brightness: Brightness.light),
      scaffoldBackgroundColor: pale,
      fontFamily: 'Roboto',
      cardTheme: CardThemeData(color: Colors.white, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
    ),
    home: const Directionality(textDirection: TextDirection.rtl, child: RoleSelectionPage()),
  );
}

enum UserRole { farmer, mechanic, seller, admin }

extension RoleText on UserRole {
  String get title => switch (this) {
    UserRole.farmer => 'کشاورز و مالک کمباین',
    UserRole.mechanic => 'تعمیرکار و متخصص فنی',
    UserRole.seller => 'فروشنده قطعات',
    UserRole.admin => 'مدیر سامانه',
  };
  String get subtitle => switch (this) {
    UserRole.farmer => 'مدیریت دستگاه، قطعات و سرویس‌ها',
    UserRole.mechanic => 'اطلس فنی، عیب‌یابی و گزارش تعمیر',
    UserRole.seller => 'فروشگاه، موجودی و سفارش‌ها',
    UserRole.admin => 'مدیریت کاربران و محتوای سامانه',
  };
  IconData get icon => switch (this) {
    UserRole.farmer => Icons.agriculture,
    UserRole.mechanic => Icons.build_circle_outlined,
    UserRole.seller => Icons.storefront_outlined,
    UserRole.admin => Icons.admin_panel_settings_outlined,
  };
}

class RoleSelectionPage extends StatelessWidget {
  const RoleSelectionPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: Center(child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 620),
      child: ListView(padding: const EdgeInsets.all(22), children: [
        const SizedBox(height: 26),
        Container(
          height: 150, decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFF173B2C), Color(0xFF2D8058)]),
            borderRadius: BorderRadius.circular(26)),
          child: const Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(Icons.agriculture, color: Colors.white, size: 48),
            SizedBox(height: 8),
            Text('HARVESTER PRO', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 24, letterSpacing: 1.5)),
            Text('سامانه هوشمند قطعات و تعمیرات کمباین', style: TextStyle(color: Colors.white70, fontSize: 13)),
          ]),
        ),
        const SizedBox(height: 28),
        const Text('ورود به فضای کاری', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800, color: ink)),
        const SizedBox(height: 7),
        const Text('نوع حساب کاربری را انتخاب کنید. سطح دسترسی هر نقش جداگانه تعریف شده است.', style: TextStyle(color: Colors.black54, height: 1.7)),
        const SizedBox(height: 18),
        ...UserRole.values.where((r) => r != UserRole.admin).map((role) => RoleTile(role: role)),
        const SizedBox(height: 6),
        OutlinedButton.icon(
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DashboardPage(role: UserRole.admin))),
          icon: const Icon(Icons.admin_panel_settings_outlined),
          label: const Text('ورود مدیر سامانه (نمایش نمونه)'),
        ),
        const SizedBox(height: 22),
        const Text('نسخه مفهومی 0.1 • داده‌ها و حساب‌ها در این نمونه محلی و آزمایشی هستند.', textAlign: TextAlign.center, style: TextStyle(color: Colors.black45, fontSize: 11)),
      ]),
    ))),
  );
}

class RoleTile extends StatelessWidget {
  final UserRole role;
  const RoleTile({super.key, required this.role});
  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.only(bottom: 11),
    child: ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 17, vertical: 9),
      leading: CircleAvatar(radius: 25, backgroundColor: const Color(0xFFE5F1E9), child: Icon(role.icon, color: green)),
      title: Text(role.title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(role.subtitle),
      trailing: const Icon(Icons.arrow_back_ios_new, size: 17),
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DashboardPage(role: role))),
    ),
  );
}

class DashboardPage extends StatefulWidget {
  final UserRole role;
  const DashboardPage({super.key, required this.role});
  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int tab = 0;
  @override
  Widget build(BuildContext context) {
    final titles = ['خانه', 'اطلس قطعات', 'عیب‌یابی', 'سرویس‌ها'];
    return Scaffold(
      appBar: AppBar(
        title: const Text('HARVESTER PRO', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1)),
        actions: [IconButton(onPressed: () => _notice(context, 'اعلان‌ها در نسخه بعدی فعال می‌شوند.'), icon: const Icon(Icons.notifications_none))],
      ),
      body: IndexedStack(index: tab, children: [
        HomeTab(role: widget.role),
        const PartsTab(),
        const DiagnosisTab(),
        const ServiceTab(),
      ]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'خانه'),
          NavigationDestination(icon: Icon(Icons.view_in_ar_outlined), label: 'اطلس'),
          NavigationDestination(icon: Icon(Icons.troubleshoot), label: 'عیب‌یابی'),
          NavigationDestination(icon: Icon(Icons.event_note_outlined), label: 'سرویس'),
        ],
      ),
    );
  }
}

class HomeTab extends StatelessWidget {
  final UserRole role;
  const HomeTab({super.key, required this.role});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    Text('سلام، ${role.title}', style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w800, color: ink)),
    const SizedBox(height: 5),
    const Text('مرجع یکپارچه قطعات، نگهداری و تعمیرات ماشین‌آلات برداشت', style: TextStyle(color: Colors.black54)),
    const SizedBox(height: 18),
    Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: ink, borderRadius: BorderRadius.circular(22)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Row(children: [Icon(Icons.agriculture, color: Colors.white, size: 30), SizedBox(width: 9), Text('دستگاه منتخب', style: TextStyle(color: Colors.white70))]),
        const SizedBox(height: 12),
        const Text('FM World Alfa', style: TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        const Text('کمباین برنج زنجیری • مدل مرجع در انتظار تطبیق پلاک', style: TextStyle(color: Colors.white70, fontSize: 12)),
        const SizedBox(height: 15),
        OutlinedButton.icon(
          style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: const BorderSide(color: Colors.white54)),
          onPressed: () => _notice(context, 'نمای سه‌بعدی دقیق پس از دریافت مدل CAD/GLB تأییدشده فعال می‌شود.'),
          icon: const Icon(Icons.view_in_ar), label: const Text('مشاهده اطلس سه‌بعدی'),
        )
      ]),
    ),
    const SizedBox(height: 18),
    const Text('دسترسی سریع', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    const SizedBox(height: 10),
    GridView.count(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), crossAxisCount: 2, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 1.45, children: [
      QuickCard(icon: Icons.search, title: 'جست‌وجوی قطعه', subtitle: 'نام یا شماره فنی'),
      QuickCard(icon: Icons.menu_book_outlined, title: 'راهنمای تعمیر', subtitle: 'مستندات فنی'),
      QuickCard(icon: Icons.storefront, title: 'فروشگاه قطعات', subtitle: 'استعلام و سفارش'),
      QuickCard(icon: Icons.history, title: 'سوابق دستگاه', subtitle: 'سرویس و تعمیرات'),
    ]),
    const SizedBox(height: 16),
    const InfoBanner(),
  ]);
}

class QuickCard extends StatelessWidget {
  final IconData icon; final String title; final String subtitle;
  const QuickCard({super.key, required this.icon, required this.title, required this.subtitle});
  @override
  Widget build(BuildContext context) => Card(child: Padding(padding: const EdgeInsets.all(13), child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
    Icon(icon, color: green, size: 25), const SizedBox(height: 8),
    Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
    Text(subtitle, style: const TextStyle(color: Colors.black45, fontSize: 11)),
  ])));
}

class InfoBanner extends StatelessWidget {
  const InfoBanner({super.key});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: const Color(0xFFFFF3D9), borderRadius: BorderRadius.circular(16)),
    child: const Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(Icons.info_outline, color: Color(0xFF9A6715)),
      SizedBox(width: 9),
      Expanded(child: Text('اطلاعات فنی و شماره قطعات تا زمان تطبیق با دفترچه یا پلاک همان دستگاه، قطعی تلقی نمی‌شوند.', style: TextStyle(height: 1.6, color: Color(0xFF77551E), fontSize: 12))),
    ]),
  );
}

class PartsTab extends StatelessWidget {
  const PartsTab({super.key});
  final groups = const [
    ('موتور و خنک‌کاری', Icons.settings),
    ('انتقال قدرت', Icons.sync_alt),
    ('حرکت زنجیری', Icons.track_changes),
    ('برش و تغذیه', Icons.content_cut),
    ('خرمن‌کوب و جداسازی', Icons.tune),
    ('هیدرولیک', Icons.water),
    ('برق و کنترل', Icons.electrical_services),
    ('کابین و تجهیزات', Icons.airline_seat_recline_normal),
  ];
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    const Text('اطلس قطعات', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
    const SizedBox(height: 6),
    const Text('مجموعه موردنظر را انتخاب کنید. اطلاعات هر قطعه پس از تأیید مستندات فنی تکمیل می‌شود.', style: TextStyle(color: Colors.black54, height: 1.6)),
    const SizedBox(height: 14),
    TextField(decoration: InputDecoration(hintText: 'جست‌وجوی نام یا شماره قطعه', prefixIcon: const Icon(Icons.search), filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none))),
    const SizedBox(height: 14),
    ...groups.map((g) => Card(child: ListTile(leading: CircleAvatar(backgroundColor: const Color(0xFFE5F1E9), child: Icon(g.$2, color: green)), title: Text(g.$1, style: const TextStyle(fontWeight: FontWeight.w600)), trailing: const Icon(Icons.chevron_left), onTap: () => _notice(context, 'فهرست مستند قطعات این مجموعه هنوز وارد نشده است.')))),
  ]);
}

class DiagnosisTab extends StatelessWidget {
  const DiagnosisTab({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    const Text('عیب‌یابی', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
    const SizedBox(height: 8),
    const Text('علامت مشاهده‌شده را انتخاب کنید تا مسیر بررسی مناسب نمایش داده شود.', style: TextStyle(color: Colors.black54)),
    const SizedBox(height: 14),
    ...[
      ('موتور روشن نمی‌شود', Icons.power_settings_new),
      ('افت توان موتور', Icons.speed),
      ('مشکل حرکت یا زنجیر', Icons.track_changes),
      ('اختلال در برداشت و خرمن‌کوبی', Icons.agriculture),
      ('مشکل سیستم هیدرولیک', Icons.water_drop_outlined),
      ('ایراد برق و سنسورها', Icons.electrical_services),
    ].map((e) => Card(child: ListTile(leading: Icon(e.$2, color: green), title: Text(e.$1), trailing: const Icon(Icons.chevron_left), onTap: () => showDialog(context: context, builder: (_) => AlertDialog(title: Text(e.$1), content: const Text('برای ارائه مسیر عیب‌یابی معتبر، ابتدا مدل دقیق دستگاه و علائم تکمیلی باید مشخص شود. از ادامه کار با دستگاه ناایمن خودداری کنید.'), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('متوجه شدم'))])))),
  ]);
}

class ServiceTab extends StatelessWidget {
  const ServiceTab({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    const Text('سرویس و سوابق', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
    const SizedBox(height: 8),
    const Text('ثبت سرویس‌های دوره‌ای، تعمیرات و قطعات تعویض‌شده.', style: TextStyle(color: Colors.black54)),
    const SizedBox(height: 18),
    Card(child: Padding(padding: const EdgeInsets.all(18), child: Column(children: [
      const Icon(Icons.event_available, size: 42, color: green),
      const SizedBox(height: 9),
      const Text('هنوز سابقه‌ای ثبت نشده است', style: TextStyle(fontWeight: FontWeight.bold)),
      const SizedBox(height: 6),
      const Text('پس از افزودن دستگاه، می‌توانید سوابق نگهداری آن را ثبت کنید.', textAlign: TextAlign.center, style: TextStyle(color: Colors.black54)),
      const SizedBox(height: 12),
      FilledButton.icon(onPressed: () => _notice(context, 'فرم ثبت سرویس در مرحله بعد توسعه داده می‌شود.'), icon: const Icon(Icons.add), label: const Text('ثبت سرویس جدید')),
    ]))),
  ]);
}

void _notice(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message), behavior: SnackBarBehavior.floating));
}
