
import 'package:flutter/material.dart';

void main() {
  runApp(const ZikoLiveApp());
}

const purple = Color(0xFF985BFF);
const dark = Color(0xFF10091D);
const panel = Color(0xFF201532);
const gold = Color(0xFFFFD477);

class ZikoLiveApp extends StatelessWidget {
  const ZikoLiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ZIKO LIVE',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: dark,
        colorScheme: const ColorScheme.dark(primary: purple),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int tab = 0;
  int top = 0;

  final rooms = [
    ['👑', 'غرفة الملوك', 'ZIKO', '28/30'],
    ['🎵', 'سهرانين مع بعض', 'ADMIN', '16/20'],
    ['⭐', 'عالم النجوم', 'SUPER', '9/10'],
    ['💜', 'أصدقاء ZIKO', 'ZIKO', '12/15'],
    ['🔥', 'لمة الأحباب', 'VIP', '18/20'],
    ['🌙', 'سهرة عربية', 'OWNER', '7/15'],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: tab,
          children: [
            homePage(),
            simplePage('الألعاب', '🎮', 'قريباً ألعاب وتحديات ممتعة'),
            simplePage('استكشاف', '🌍', 'اكتشف الصور والمنشورات والأصدقاء'),
            simplePage('المحادثات', '💬', 'محادثاتك الخاصة ستظهر هنا'),
            profilePage(),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: panel,
        indicatorColor: purple.withOpacity(.25),
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => tab = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'الرئيسية',
          ),
          NavigationDestination(
            icon: Icon(Icons.sports_esports_outlined),
            label: 'الألعاب',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            label: 'استكشاف',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline),
            label: 'المحادثات',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'الملف الشخصي',
          ),
        ],
      ),
    );
  }

  Widget homePage() {
    return ListView(
      padding: const EdgeInsets.all(15),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('ZIKO LIVE',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFD8B8FF),
                  letterSpacing: 2,
                )),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.notifications_none),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF713CC0), Color(0xFF29163E)],
            ),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: purple.withOpacity(.5)),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('أهلاً بيكم في ZIKO LIVE',
                  style: TextStyle(fontSize: 21,
                      fontWeight: FontWeight.bold)),
              SizedBox(height: 9),
              Text('مكانك للأصدقاء واللحظات الجميلة',
                  style: TextStyle(color: Colors.white70)),
              SizedBox(height: 15),
              Row(children: [
                Icon(Icons.graphic_eq, color: gold),
                SizedBox(width: 8),
                Text('عيش اللحظة وشارك أصحابك'),
              ]),
            ],
          ),
        ),
        const SizedBox(height: 22),
        Row(
          children: [
            topButton('أول توب في الثروة', 0),
            const SizedBox(width: 7),
            topButton('أول توب في الغرف', 1),
            const SizedBox(width: 7),
            topButton('أول توب في CP', 2),
          ],
        ),
        const SizedBox(height: 25),
        const Text('الغرف الشائعة',
            style: TextStyle(fontSize: 20,
                fontWeight: FontWeight.bold)),
        const SizedBox(height: 14),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: rooms.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 11,
            mainAxisSpacing: 11,
            childAspectRatio: .95,
          ),
          itemBuilder: (context, i) => roomCard(rooms[i]),
        ),
        const SizedBox(height: 24),
        const Text('الدول',
            style: TextStyle(fontSize: 20,
                fontWeight: FontWeight.bold)),
        const SizedBox(height: 13),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            country('🇪🇬', 'مصر'),
            country('🇸🇦', 'السعودية'),
            country('🇦🇪', 'الإمارات'),
            country('🇰🇼', 'الكويت'),
            country('🇲🇦', 'المغرب'),
            country('🇩🇿', 'الجزائر'),
          ],
        ),
        const SizedBox(height: 25),
      ],
    );
  }

  Widget topButton(String title, int index) {
    final active = top == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() => top = index);
          showLeaders(title);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(
              vertical: 13, horizontal: 3),
          decoration: BoxDecoration(
            color: active ? purple.withOpacity(.3) : panel,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
                color: active ? gold : purple.withOpacity(.35)),
          ),
          child: Text(title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontSize: 10, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }

  void showLeaders(String title) {
    showModalBottomSheet(
      context: context,
      backgroundColor: panel,
      builder: (context) => SizedBox(
        height: 360,
        child: Column(
          children: [
            const SizedBox(height: 20),
            Text(title, style: const TextStyle(
                fontSize: 21, fontWeight: FontWeight.bold,
                color: gold)),
            const SizedBox(height: 12),
            const Text('قائمة المتصدرين',
                style: TextStyle(color: Colors.white70)),
            const SizedBox(height: 25),
            const Text('🥇    المركز الأول',
                style: TextStyle(fontSize: 18)),
            const SizedBox(height: 15),
            const Text('🥈    المركز الثاني',
                style: TextStyle(fontSize: 18)),
            const SizedBox(height: 15),
            const Text('🥉    المركز الثالث',
                style: TextStyle(fontSize: 18)),
            const Spacer(),
            const Padding(
              padding: EdgeInsets.all(15),
              child: Text('بيانات تجريبية - سيتم ربط الترتيب الحقيقي لاحقاً',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white54)),
            ),
          ],
        ),
      ),
    );
  }

  Widget roomCard(List<String> room) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('سيتم تفعيل دخول الغرف الصوتية في المرحلة القادمة'),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: panel,
          borderRadius: BorderRadius.circular(17),
          border: Border.all(color: purple.withOpacity(.35)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 47,
                  height: 47,
                  decoration: BoxDecoration(
                    color: purple.withOpacity(.2),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  alignment: Alignment.center,
                  child: Text(room[0],
                      style: const TextStyle(fontSize: 26)),
                ),
                const Icon(Icons.graphic_eq, color: purple),
              ],
            ),
            const SizedBox(height: 12),
            Text(room[1],
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 14)),
            const SizedBox(height: 5),
            Text('المالك: ${room[2]}',
                style: const TextStyle(
                    fontSize: 11, color: Colors.white60)),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Icon(Icons.people_alt_outlined,
                    size: 16, color: gold),
                Text(room[3],
                    style: const TextStyle(
                        color: Colors.white70, fontSize: 11)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget country(String flag, String name) {
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: 15, vertical: 12),
      decoration: BoxDecoration(
        color: panel,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: purple.withOpacity(.3)),
      ),
      child: Text('$flag  $name'),
    );
  }

  Widget profilePage() {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const SizedBox(height: 20),
        const CircleAvatar(
          radius: 48,
          backgroundColor: purple,
          child: Icon(Icons.person, size: 55, color: Colors.white),
        ),
        const SizedBox(height: 13),
        const Center(
          child: Text('ZIKO LIVE',
              style: TextStyle(fontSize: 23,
                  fontWeight: FontWeight.bold)),
        ),
        const SizedBox(height: 6),
        const Center(
          child: Text('ID: 100001',
              style: TextStyle(color: Colors.white60)),
        ),
        const SizedBox(height: 25),
        Row(
          children: [
            Expanded(child: membership(
                'VIP', 'عضوية VIP', purple, Icons.workspace_premium)),
            const SizedBox(width: 12),
            Expanded(child: membership(
                'SVIP', 'عضوية SVIP', gold, Icons.diamond)),
          ],
        ),
        const SizedBox(height: 25),
        profileOption(Icons.storefront, 'المتجر'),
        profileOption(Icons.people, 'الأصدقاء'),
        profileOption(Icons.emoji_events, 'المستوى والإنجازات'),
        profileOption(Icons.settings, 'الإعدادات'),
        profileOption(Icons.security, 'الخصوصية والأمان'),
        profileOption(Icons.support_agent, 'الدعم والمساعدة'),
      ],
    );
  }

  Widget membership(String title, String subtitle,
      Color color, IconData icon) {
    return GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            backgroundColor: panel,
            title: Text(title, style: TextStyle(color: color)),
            content: Text('تفاصيل ومميزات $subtitle ستضاف لاحقاً.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('إغلاق'),
              ),
            ],
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [color.withOpacity(.3), panel],
          ),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: color.withOpacity(.8)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 34),
            const SizedBox(height: 10),
            Text(title, style: TextStyle(
                color: color, fontWeight: FontWeight.bold,
                fontSize: 19)),
            const SizedBox(height: 5),
            Text(subtitle, style: const TextStyle(fontSize: 11)),
          ],
        ),
      ),
    );
  }

  Widget profileOption(IconData icon, String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: panel,
        borderRadius: BorderRadius.circular(13),
      ),
      child: ListTile(
        leading: Icon(icon, color: purple),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 15),
        onTap: () {},
      ),
    );
  }

  Widget simplePage(String title, String emoji, String description) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 65)),
          const SizedBox(height: 15),
          Text(title, style: const TextStyle(
              fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text(description,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white60)),
        ],
      ),
    );
  }
}
