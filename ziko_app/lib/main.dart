
import 'package:flutter/material.dart';

void main() => runApp(const ZikoLive());

const gold = Color(0xFFFFD56A);
const purple = Color(0xFF7137A8);
const dark = Color(0xFF100B18);
const card = Color(0xFF21162D);

class ZikoLive extends StatelessWidget {
  const ZikoLive({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ZIKO LIVE',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: gold,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const LoginPage(),
    );
  }
}

// ---------------- LOGIN ----------------

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF39204F), dark, Color(0xFF08060C)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(25),
              child: Column(
                children: [
                  const Icon(Icons.mic, size: 85, color: gold),
                  const SizedBox(height: 12),
                  const Text(
                    'ZIKO LIVE',
                    style: TextStyle(
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                      color: gold,
                      letterSpacing: 3,
                    ),
                  ),
                  const Text('VOICE • FRIENDS • MOMENTS',
                      style: TextStyle(color: Colors.white70)),
                  const SizedBox(height: 55),
                  const Text('مرحباً بك في عالم ZIKO LIVE',
                      style: TextStyle(fontSize: 21)),
                  const SizedBox(height: 25),
                  loginButton(context, 'المتابعة باستخدام Google',
                      Icons.g_mobiledata),
                  loginButton(context, 'المتابعة باستخدام Facebook',
                      Icons.facebook),
                  loginButton(context, 'الدخول برقم الهاتف',
                      Icons.phone_android),
                  loginButton(context, 'المتابعة باستخدام X',
                      Icons.close),
                  const SizedBox(height: 20),
                  TextButton(
                    onPressed: () => Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const MainPage()),
                    ),
                    child: const Text('دخول تجريبي إلى الواجهات',
                        style: TextStyle(color: gold)),
                  ),
                  const SizedBox(height: 30),
                  const Text('العربية  •  English',
                      style: TextStyle(color: Colors.white54)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget loginButton(BuildContext context, String text, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: SizedBox(
        width: double.infinity,
        height: 52,
        child: OutlinedButton.icon(
          onPressed: () {},
          icon: Icon(icon, color: gold),
          label: Text(text),
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.white,
            side: BorderSide(color: gold.withOpacity(.5)),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16)),
          ),
        ),
      ),
    );
  }
}

// ---------------- MAIN NAVIGATION ----------------

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int selected = 0;

  final pages = const [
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
          child: IndexedStack(index: selected, children: pages),
        ),
        bottomNavigationBar: NavigationBar(
          backgroundColor: card,
          indicatorColor: purple,
          selectedIndex: selected,
          onDestinationSelected: (i) => setState(() => selected = i),
          destinations: const [
            NavigationDestination(
                icon: Icon(Icons.home), label: 'الرئيسية'),
            NavigationDestination(
                icon: Icon(Icons.explore), label: 'استكشاف'),
            NavigationDestination(
                icon: Icon(Icons.chat), label: 'الرسائل'),
            NavigationDestination(
                icon: Icon(Icons.account_balance_wallet),
                label: 'المحفظة'),
            NavigationDestination(
                icon: Icon(Icons.person), label: 'حسابي'),
          ],
        ),
      ),
    );
  }
}

// ---------------- COMMON WIDGETS ----------------

Widget pageHeader(String title, {String? subtitle}) {
  return Padding(
    padding: const EdgeInsets.fromLTRB(18, 18, 18, 12),
    child: Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontSize: 25,
                      color: gold,
                      fontWeight: FontWeight.bold)),
              if (subtitle != null)
                Text(subtitle,
                    style: const TextStyle(color: Colors.white54)),
            ],
          ),
        ),
        const Icon(Icons.notifications_none, color: gold, size: 28),
      ],
    ),
  );
}

Widget sectionTitle(String title) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 12),
    child: Text(title,
        style: const TextStyle(
            color: gold, fontSize: 18, fontWeight: FontWeight.bold)),
  );
}

Widget glassCard({required Widget child, EdgeInsets? padding}) {
  return Container(
    padding: padding ?? const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: card,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: gold.withOpacity(.25)),
      boxShadow: [
        BoxShadow(color: purple.withOpacity(.15), blurRadius: 15)
      ],
    ),
    child: child,
  );
}

Widget goldButton(String text, VoidCallback onTap) {
  return SizedBox(
    height: 46,
    child: ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: gold,
        foregroundColor: dark,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14)),
      ),
      child: Text(text,
          style: const TextStyle(fontWeight: FontWeight.bold)),
    ),
  );
}

// ---------------- HOME ----------------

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
              prefixIcon: const Icon(Icons.search, color: gold),
              filled: true,
              fillColor: card,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none),
            ),
          ),
        ),
        sectionTitle('الغرف المباشرة'),
        SizedBox(
          height: 42,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: const [
              'الكل', 'شائعة', 'جديدة', 'الأصدقاء', 'موسيقى', 'دردشة'
            ].map((e) => Padding(
              padding: EdgeInsets.symmetric(horizontal: 5),
              child: Chip(
                label: Text(e),
                backgroundColor: card,
                side: BorderSide(color: gold),
              ),
            )).toList(),
          ),
        ),
        roomCard(context, 'مجلس الملوك 👑', 'ZIKO OWNER', '24'),
        roomCard(context, 'سهرة الأصدقاء ❤️', 'Ahmed', '18'),
        roomCard(context, 'عالم المواهب 🎤', 'Mido', '12'),
        roomCard(context, 'قهوة ZIKO ☕', 'Sara', '9'),
        sectionTitle('المميزون اليوم'),
        SizedBox(
          height: 110,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: List.generate(
              8,
              (i) => Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 29,
                      backgroundColor: purple,
                      child: Text('${i + 1}',
                          style: const TextStyle(color: gold)),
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

Widget roomCard(BuildContext context, String name, String owner, String count) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 7),
    child: InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => RoomPage(roomName: name)),
      ),
      child: glassCard(
        child: Row(
          children: [
            Container(
              width: 75,
              height: 75,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: const LinearGradient(
                    colors: [purple, Color(0xFF382044)]),
              ),
              child: const Icon(Icons.graphic_eq, color: gold, size: 38),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16)),
                  Text('صاحب الغرفة: $owner',
                      style: const TextStyle(color: Colors.white60)),
                  const Text('Room ID: 100245',
                      style: TextStyle(color: gold, fontSize: 11)),
                ],
              ),
            ),
            Column(
              children: [
                const Icon(Icons.people, color: gold),
                Text(count),
                const Text('مباشر',
                    style: TextStyle(color: Colors.greenAccent, fontSize: 11)),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

// ---------------- DISCOVER ----------------

class DiscoverPage extends StatelessWidget {
  const DiscoverPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        pageHeader('الاستكشاف', subtitle: 'اكتشف أشخاصاً ومحتوى جديداً'),
        sectionTitle('التصنيفات'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: ['صور', 'منشورات', 'مواهب', 'أصدقاء', 'عائلات', 'غرف']
              .map((e) => Chip(
                    label: Text(e),
                    backgroundColor: card,
                    side: const BorderSide(color: gold),
                  ))
              .toList(),
        ),
        sectionTitle('أحدث المنشورات'),
        postCard('Ahmed ZIKO', 'أهلاً بأصدقاء ZIKO LIVE ❤️'),
        postCard('Sara', 'يوم جميل مع أحلى أصدقاء 🌹'),
        postCard('Mido', 'نورتوا عائلتنا الجديدة 👑'),
      ],
    );
  }
}

Widget postCard(String user, String text) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 7),
    child: glassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            const CircleAvatar(
                backgroundColor: purple,
                child: Icon(Icons.person, color: gold)),
            const SizedBox(width: 10),
            Text(user, style: const TextStyle(fontWeight: FontWeight.bold)),
            const Spacer(),
            const Icon(Icons.more_horiz, color: gold),
          ]),
          const SizedBox(height: 16),
          Text(text, style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 18),
          const Row(
            children: [
              Icon(Icons.favorite_border, color: gold),
              SizedBox(width: 5),
              Text('إعجاب'),
              SizedBox(width: 25),
              Icon(Icons.comment_outlined, color: gold),
              SizedBox(width: 5),
              Text('تعليق'),
            ],
          ),
        ],
      ),
    ),
  );
}

// ---------------- ROOM ----------------

class RoomPage extends StatefulWidget {
  final String roomName;
  const RoomPage({super.key, required this.roomName});

  @override
  State<RoomPage> createState() => _RoomPageState();
}

class _RoomPageState extends State<RoomPage> {
  bool muted = false;
  int combo = 1;
  String roomTab = 'الكل';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.roomName),
        backgroundColor: card,
        actions: [
          IconButton(
              onPressed: () {},
              icon: const Icon(Icons.more_vert, color: gold))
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
                Icon(Icons.diamond, color: gold, size: 35),
                Text('أهلاً بكم في غرفة ZIKO LIVE',
                    style: TextStyle(color: gold, fontSize: 18)),
                Text('Room ID: 100245',
                    style: TextStyle(color: Colors.white54)),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: 12,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                mainAxisSpacing: 12,
                crossAxisSpacing: 10,
                childAspectRatio: .8,
              ),
              itemBuilder: (_, i) => Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: i == 0 ? gold : purple, width: 2),
                      boxShadow: [
                        BoxShadow(
                            color: i == 0
                                ? gold.withOpacity(.3)
                                : purple.withOpacity(.2),
                            blurRadius: 12)
                      ],
                    ),
                    child: CircleAvatar(
                      radius: 28,
                      backgroundColor: card,
                      child: Icon(
                        i == 0 ? Icons.person : Icons.add,
                        color: gold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(i == 0 ? 'صاحب الغرفة' : 'مقعد ${i + 1}',
                      style: const TextStyle(fontSize: 10)),
                ],
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: ['الكل', 'الدردشة', 'الهدايا'].map((e) {
              return TextButton(
                onPressed: () => setState(() => roomTab = e),
                child: Text(e,
                    style: TextStyle(
                        color: roomTab == e ? gold : Colors.white70)),
              );
            }).toList(),
          ),
          Container(
            height: 95,
            padding: const EdgeInsets.all(12),
            color: card,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                roomAction(Icons.mic, muted ? 'فتح المايك' : 'كتم',
                    () => setState(() => muted = !muted)),
                roomAction(Icons.card_giftcard, 'الهدايا', () {
                  showGiftPanel(context, (n) => setState(() => combo = n));
                }),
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

Widget roomAction(IconData icon, String label, VoidCallback action) {
  return InkWell(
    onTap: action,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: gold, size: 26),
        const SizedBox(height: 5),
        Text(label, style: const TextStyle(fontSize: 11)),
      ],
    ),
  );
}

// ---------------- GIFTS + COMBO ----------------

void showGiftPanel(BuildContext context, Function(int) onCombo) {
  int quantity = 1;
  String receiver = 'الكل';
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: card,
    builder: (context) => StatefulBuilder(
      builder: (context, setModal) => Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('متجر الهدايا',
                style: TextStyle(
                    color: gold, fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            Wrap(
              spacing: 12,
              children: [
                giftItem('🦁', 'أسد ZIKO', '5000'),
                giftItem('👑', 'تاج الملوك', '2500'),
                giftItem('🏰', 'قلعة ZIKO', '10000'),
                giftItem('💎', 'ماسة', '500'),
              ],
            ),
            const SizedBox(height: 15),
            DropdownButton<String>(
              value: receiver,
              isExpanded: true,
              dropdownColor: card,
              items: ['الكل', 'نفسي', 'مستخدم محدد']
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (v) => setModal(() => receiver = v!),
            ),
            const SizedBox(height: 8),
            const Text('الكمية'),
            Wrap(
              spacing: 7,
              children: [1, 2, 4, 10, 20, 50, 70].map((n) {
                return ChoiceChip(
                  label: Text('$n'),
                  selected: quantity == n,
                  selectedColor: gold,
                  onSelected: (_) => setModal(() => quantity = n),
                );
              }).toList(),
            ),
            const SizedBox(height: 15),
            Text('الإجمالي: ${quantity * 5000} كوين'),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: goldButton('إرسال الهدية', () {
                    Navigator.p
