import 'package:flutter/material.dart';

void main() => runApp(const ZikoLiveApp());

const Color zikoGold = Color(0xFFFFD56A);
const Color zikoPurple = Color(0xFF7137A8);
const Color zikoBg = Color(0xFF100B18);
const Color zikoCard = Color(0xFF21162D);

class ZikoLiveApp extends StatelessWidget {
  const ZikoLiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ZIKO LIVE',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: zikoBg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: zikoGold,
          brightness: Brightness.dark,
        ),
      ),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF39204F), zikoBg, Color(0xFF08060C)],
            ),
          ),
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const Icon(Icons.mic, size: 82, color: zikoGold),
                    const SizedBox(height: 12),
                    const Text(
                      'ZIKO LIVE',
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.w900,
                        color: zikoGold,
                        letterSpacing: 2,
                      ),
                    ),
                    const Text(
                      'VOICE • FRIENDS • MOMENTS',
                      style: TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 42),
                    const Text(
                      'مرحباً بك في عالم ZIKO LIVE',
                      style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 24),
                    _loginOption(Icons.g_mobiledata, 'المتابعة باستخدام Google'),
                    _loginOption(Icons.facebook, 'المتابعة باستخدام Facebook'),
                    _loginOption(Icons.phone_android, 'الدخول برقم الهاتف'),
                    _loginOption(Icons.close, 'المتابعة باستخدام X'),
                    const SizedBox(height: 18),
                    TextButton(
                      onPressed: () => Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const MainPage()),
                      ),
                      child: const Text(
                        'دخول تجريبي إلى الواجهات',
                        style: TextStyle(color: zikoGold, fontSize: 16),
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text('العربية  •  English',
                        style: TextStyle(color: Colors.white54)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _loginOption(IconData icon, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 11),
      child: SizedBox(
        width: double.infinity,
        height: 52,
        child: OutlinedButton.icon(
          onPressed: () {},
          icon: Icon(icon, color: zikoGold),
          label: Text(label),
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.white,
            side: BorderSide(color: zikoGold.withOpacity(0.5)),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
        ),
      ),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    HomePage(),
    DiscoverPage(),
    MessagesPage(),
    WalletPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(
          child: IndexedStack(index: selectedIndex, children: pages),
        ),
        bottomNavigationBar: NavigationBar(
          backgroundColor: zikoCard,
          indicatorColor: zikoPurple,
          selectedIndex: selectedIndex,
          onDestinationSelected: (index) {
            setState(() => selectedIndex = index);
          },
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home), label: 'الرئيسية'),
            NavigationDestination(icon: Icon(Icons.explore), label: 'استكشاف'),
            NavigationDestination(icon: Icon(Icons.chat), label: 'الرسائل'),
            NavigationDestination(
              icon: Icon(Icons.account_balance_wallet),
              label: 'المحفظة',
            ),
            NavigationDestination(icon: Icon(Icons.person), label: 'حسابي'),
          ],
        ),
      ),
    );
  }
}

Widget pageHeader(String title, {String? subtitle}) {
  return Padding(
    padding: const EdgeInsets.fromLTRB(18, 18, 18, 12),
    child: Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 25,
                  color: zikoGold,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (subtitle != null)
                Text(subtitle, style: const TextStyle(color: Colors.white54)),
            ],
          ),
        ),
        const Icon(Icons.notifications_none, color: zikoGold, size: 28),
      ],
    ),
  );
}

Widget sectionTitle(String title) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 12),
    child: Text(
      title,
      style: const TextStyle(
        color: zikoGold,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}

Widget glassCard({required Widget child, EdgeInsets? padding}) {
  return Container(
    padding: padding ?? const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: zikoCard,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: zikoGold.withOpacity(0.25)),
      boxShadow: [
        BoxShadow(color: zikoPurple.withOpacity(0.15), blurRadius: 15),
      ],
    ),
    child: child,
  );
}

Widget goldButton(String label, VoidCallback onPressed) {
  return SizedBox(
    height: 46,
    child: ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: zikoGold,
        foregroundColor: zikoBg,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
    ),
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        pageHeader('ZIKO LIVE', subtitle: 'عالمك.. صوتك.. أصدقاؤك'),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'ابحث عن غرفة أو مستخدم...',
              prefixIcon: const Icon(Icons.search, color: zikoGold),
              filled: true,
              fillColor: zikoCard,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        sectionTitle('الغرف المباشرة'),
        SizedBox(
          height: 48,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: ['الكل', 'شائعة', 'جديدة', 'الأصدقاء', 'موسيقى', 'دردشة']
                .map(
                  (item) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: Chip(
                      label: Text(item),
                      backgroundColor: zikoCard,
                      side: const BorderSide(color: zikoGold),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
        roomCard(context, 'مجلس الملوك 👑', 'ZIKO OWNER', '24'),
        roomCard(context, 'سهرة الأصدقاء ❤️', 'Ahmed', '18'),
        roomCard(context, 'عالم المواهب 🎤', 'Mido', '12'),
        roomCard(context, 'قهوة ZIKO ☕', 'Sara', '9'),
        sectionTitle('المميزون اليوم'),
        SizedBox(
          height: 112,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: List.generate(
              8,
              (index) => Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 29,
                      backgroundColor: zikoPurple,
                      child: Text(
                        '${index + 1}',
                        style: const TextStyle(color: zikoGold),
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text('مستخدم'),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

Widget roomCard(
  BuildContext context,
  String name,
  String owner,
  String count,
) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 7),
    child: InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => RoomPage(roomName: name)),
        );
      },
      child: glassCard(
        child: Row(
          children: [
            Container(
              width: 75,
              height: 75,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: const LinearGradient(
                  colors: [zikoPurple, Color(0xFF382044)],
                ),
              ),
              child: const Icon(Icons.graphic_eq, color: zikoGold, size: 38),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    'صاحب الغرفة: $owner',
                    style: const TextStyle(color: Colors.white60),
                  ),
                  const Text(
                    'Room ID: 100245',
                    style: TextStyle(color: zikoGold, fontSize: 11),
                  ),
                ],
              ),
            ),
            Column(
              children: [
                const Icon(Icons.people, color: zikoGold),
                Text(count),
                const Text(
                  'مباشر',
                  style: TextStyle(color: Colors.greenAccent, fontSize: 11),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

class DiscoverPage extends StatelessWidget {
  const DiscoverPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        pageHeader('الاستكشاف', subtitle: 'اكتشف أشخاصاً ومحتوى جديداً'),
        sectionTitle('التصنيفات'),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: ['صور', 'منشورات', 'مواهب', 'أصدقاء', 'عائلات', 'غرف']
                .map(
                  (item) => Chip(
                    label: Text(item),
                    backgroundColor: zikoCard,
                    side: const BorderSide(color: zikoGold),
                  ),
                )
                .toList(),
          ),
        ),
        sectionTitle('أحدث المنشورات'),
        postCard('Ahmed ZIKO', 'أهلاً بأصدقاء ZIKO LIVE ❤️'),
        postCard('Sara', 'يوم جميل مع أحلى أصدقاء 🌹'),
        postCard('Mido', 'نورتوا عائلتنا الجديدة 👑'),
      ],
    );
  }
}

Widget postCard(String user, String content) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 7),
    child: glassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                backgroundColor: zikoPurple,
                child: Icon(Icons.person, color: zikoGold),
              ),
              const SizedBox(width: 10),
              Text(user, style: const TextStyle(fontWeight: FontWeight.bold)),
              const Spacer(),
              const Icon(Icons.more_horiz, color: zikoGold),
            ],
          ),
          const SizedBox(height: 16),
          Text(content, style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 18),
          const Row(
            children: [
              Icon(Icons.favorite_border, color: zikoGold),
              SizedBox(width: 5),
              Text('إعجاب'),
              SizedBox(width: 25),
              Icon(Icons.comment_outlined, color: zikoGold),
              SizedBox(width: 5),
              Text('تعليق'),
            ],
          ),
        ],
      ),
    ),
  );
}

class RoomPage extends StatefulWidget {
  final String roomName;
  const RoomPage({super.key, required this.roomName});

  @override
  State<RoomPage> createState() => _RoomPageState();
}

class _RoomPageState extends State<RoomPage> {
  bool muted = false;
  String roomTab = 'الكل';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.roomName),
        backgroundColor: zikoCard,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_vert, color: zikoGold),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: const Color(0xFF291738),
            child: const Column(
              children: [
                Icon(Icons.diamond, color: zikoGold, size: 35),
                Text(
                  'أهلاً بكم في غرفة ZIKO LIVE',
                  style: TextStyle(color: zikoGold, fontSize: 18),
                ),
                Text(
                  'Room ID: 100245',
                  style: TextStyle(color: Colors.white54),
                ),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: 12,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                mainAxisSpacing: 12,
                crossAxisSpacing: 10,
                childAspectRatio: 0.8,
              ),
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: index == 0 ? zikoGold : zikoPurple,
                          width: 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: index == 0
                                ? zikoGold.withOpacity(0.3)
                                : zikoPurple.withOpacity(0.2),
                            blurRadius: 12,
                          ),
                        ],
                      ),
                      child: CircleAvatar(
                        radius: 28,
                        backgroundColor: zikoCard,
                        child: Icon(
                          index == 0 ? Icons.person : Icons.add,
                          color: zikoGold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      index == 0 ? 'صاحب الغرفة' : 'مقعد ${index + 1}',
                      style: const TextStyle(fontSize: 10),
                    ),
                  ],
                );
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: ['الكل', 'الدردشة', 'الهدايا'].map((item) {
              return TextButton(
                onPressed: () => setState(() => roomTab = item),
                child: Text(
                  item,
                  style: TextStyle(
                    color: roomTab == item ? zikoGold : Colors.white70,
                  ),
                ),
              );
            }).toList(),
          ),
          Container(
            height: 95,
            padding: const EdgeInsets.all(12),
            color: zikoCard,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                roomAction(
                  Icons.mic,
                  muted ? 'فتح المايك' : 'كتم',
                  () => setState(() => muted = !muted),
                ),
                roomAction(
                  Icons.card_giftcard,
                  'الهدايا',
                  () => showGiftPanel(context),
                ),
                roomAction(Icons.people, 'الأعضاء', () {}),
                roomAction(Icons.settings, 'الإعدادات', () {}),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Widget roomAction(IconData icon, String label, VoidCallback onTap) {
  return InkWell(
    onTap: onTap,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: zikoGold, size: 26),
        const SizedBox(height: 5),
        Text(label, style: const TextStyle(fontSize: 11)),
      ],
    ),
  );
}

void showGiftPanel(BuildContext context) {
  int quantity = 1;
  String receiver = 'الكل';

  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: zikoCard,
    builder: (sheetContext) {
      return StatefulBuilder(
        builder: (context, setModalState) {
          return Padding(
            padding: const EdgeInsets.all(18),
            child: SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'متجر الهدايا',
                      style: TextStyle(
                        color: zikoGold,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 1
