
import 'package:flutter/material.dart';

void main() {
  runApp(const ZikoLiveApp());
}

const Color purple = Color(0xFF8B5CF6);
const Color gold = Color(0xFFFFD56A);
const Color bg = Color(0xFF100B1D);
const Color panel = Color(0xFF21162D);

class ZikoLiveApp extends StatelessWidget {
  const ZikoLiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ZIKO LIVE',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: purple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const MainPage(),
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
        body: IndexedStack(
          index: selectedIndex,
          children: pages,
        ),
        bottomNavigationBar: NavigationBar(
          backgroundColor: panel,
          indicatorColor: purple.withOpacity(0.3),
          selectedIndex: selectedIndex,
          onDestinationSelected: (index) {
            setState(() => selectedIndex = index);
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home, color: gold),
              label: 'الرئيسية',
            ),
            NavigationDestination(
              icon: Icon(Icons.explore_outlined),
              label: 'اكتشف',
            ),
            NavigationDestination(
              icon: Icon(Icons.chat_bubble_outline),
              label: 'الرسائل',
            ),
            NavigationDestination(
              icon: Icon(Icons.account_balance_wallet_outlined),
              label: 'المحفظة',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              label: 'حسابي',
            ),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, dynamic>> rooms = const [
    {
      'name': 'غرفة الملوك',
      'owner': 'ZIKO',
      'members': '28/30',
      'icon': Icons.workspace_premium,
    },
    {
      'name': 'سهرانين مع بعض',
      'owner': 'VIP',
      'members': '16/20',
      'icon': Icons.music_note,
    },
    {
      'name': 'أصدقاء ZIKO',
      'owner': 'ADMIN',
      'members': '12/15',
      'icon': Icons.people,
    },
    {
      'name': 'عالم النجوم',
      'owner': 'SUPER',
      'members': '9/10',
      'icon': Icons.star,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              const Icon(Icons.diamond, color: gold, size: 32),
              const SizedBox(width: 8),
              const Text(
                'ZIKO LIVE',
                style: TextStyle(
                  color: gold,
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.notifications_none),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.search),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF7137A8), Color(0xFF32164F)],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: gold.withOpacity(0.5)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'أهلاً بيك في ZIKO LIVE',
                  style: TextStyle(
                    color: gold,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text('مكانك المميز للأصدقاء والغرف الصوتية'),
                SizedBox(height: 12),
                Text(
                  'عيش اللحظة مع أصحابك',
                  style: TextStyle(fontSize: 15),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'الغرف الصوتية',
            style: TextStyle(
              fontSize: 20,
              color: gold,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          ...rooms.map((room) => roomCard(context, room)),
          const SizedBox(height: 20),
          const Text(
            'مميزات التطبيق',
            style: TextStyle(
              fontSize: 20,
              color: gold,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          const Row(
            children: [
              Expanded(child: FeatureCard(icon: Icons.card_giftcard, title: 'الهدايا')),
              SizedBox(width: 10),
              Expanded(child: FeatureCard(icon: Icons.military_tech, title: 'VIP')),
              SizedBox(width: 10),
              Expanded(child: FeatureCard(icon: Icons.groups, title: 'الأصدقاء')),
            ],
          ),
        ],
      ),
    );
  }
}

Widget roomCard(BuildContext context, Map<String, dynamic> room) {
  return GestureDetector(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => RoomPage(
            roomName: room['name'] as String,
            owner: room['owner'] as String,
          ),
        ),
      );
    },
    child: Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: panel,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: purple.withOpacity(0.5)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 27,
            backgroundColor: purple.withOpacity(0.3),
            child: Icon(room['icon'] as IconData, color: gold, size: 28),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  room['name'] as String,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'المالك: ${room['owner']}',
                  style: const TextStyle(color: Colors.white60),
                ),
              ],
            ),
          ),
          Column(
            children: [
              const Icon(Icons.people, color: gold),
              Text(room['members'] as String),
            ],
          ),
        ],
      ),
    ),
  );
}

class FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;

  const FeatureCard({
    super.key,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 5),
      decoration: BoxDecoration(
        color: panel,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Icon(icon, color: gold, size: 28),
          const SizedBox(height: 8),
          Text(title),
        ],
      ),
    );
  }
}

class RoomPage extends StatefulWidget {
  final String roomName;
  final String owner;

  const RoomPage({
    super.key,
    required this.roomName,
    required this.owner,
  });

  @override
  State<RoomPage> createState() => _RoomPageState();
}

class _RoomPageState extends State<RoomPage> {
  bool muted = false;
  bool soundEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: panel,
          title: Text(widget.roomName),
          actions: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.emoji_events, color: gold),
            ),
          ],
        ),
        body: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              color: panel,
              child: Column(
                children: [
                  const Icon(Icons.diamond, color: gold, size: 35),
                  const SizedBox(height: 8),
                  Text(
                    widget.roomName,
                    style: const TextStyle(
                      fontSize: 21,
                      color: gold,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text('المالك: ${widget.owner}'),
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
                  childAspectRatio: 0.8,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 15,
                ),
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      CircleAvatar(
                        radius: 29,
                        backgroundColor: index == 0
                            ? gold.withOpacity(0.3)
                            : purple.withOpacity(0.3),
                        child: Icon(
                          index == 0 ? Icons.person : Icons.mic_none,
                          color: gold,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        index == 0 ? widget.owner : 'مقعد ${index + 1}',
                        style: const TextStyle(fontSize: 11),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  );
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.all(12),
              color: panel,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  roomAction(
                    muted ? Icons.mic_off : Icons.mic,
                    muted ? 'فتح المايك' : 'كتم',
                    () => setState(() => muted = !muted),
                  ),
                  roomAction(
                    soundEnabled ? Icons.volume_up : Icons.volume_off,
                    'الصوت',
                    () => setState(
                      () => soundEnabled = !soundEnabled,
                    ),
                  ),
                  roomAction(
                    Icons.card_giftcard,
                    'الهدايا',
                    () => showGiftPanel(context),
                  ),
                  roomAction(
                    Icons.people,
                    'الأعضاء',
                    () {},
                  ),
                  roomAction(
                    Icons.settings,
                    'الإعدادات',
                    () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget roomAction(
  IconData icon,
  String title,
  VoidCallback onTap,
) {
  return InkWell(
    onTap: onTap,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: gold, size: 25),
        const SizedBox(height: 4),
        Text(title, style: const TextStyle(fontSize: 10)),
      ],
    ),
  );
}

void showGiftPanel(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: panel,
    builder: (context) {
      return Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'اختر هديتك',
                style: TextStyle(
                  color: gold,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  GiftItem(icon: Icons.favorite, title: 'قلب', price: '100'),
                  GiftItem(icon: Icons.local_florist, title: 'وردة', price: '500'),
                  GiftItem(icon: Icons.diamond, title: 'ماسة', price: '1000'),
                  GiftItem(icon: Icons.workspace_premium, title: 'تاج', price: '5000'),
                ],
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('إغلاق'),
              ),
            ],
          ),
        ),
      );
    },
  );
}

class GiftItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String price;

  const GiftItem({
    super.key,
    required this.icon,
    required this.title,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: gold, size: 30),
        const SizedBox(height: 7),
        Text(title),
        Text(price, style: const TextStyle(color: gold)),
      ],
    );
  }
}

class DiscoverPage extends StatelessWidget {
  const DiscoverPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimplePage(
      title: 'اكتشف',
      icon: Icons.explore,
      description: 'اكتشف الغرف والأصدقاء والمجتمع',
    );
  }
}

class MessagesPage extends StatelessWidget {
  const MessagesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimplePage(
      title: 'الرسائل',
      icon: Icons.chat,
      description: 'رسائلك ومحادثاتك ستظهر هنا',
    );
  }
}

class WalletPage extends StatelessWidget {
  const WalletPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimplePage(
      title: 'المحفظة',
      icon: Icons.account_balance_wallet,
      description: 'رصيدك: 0 عملة',
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimplePage(
      title: 'حسابي',
      icon: Icons.person,
      description: 'ملفك الشخصي وإعدادات حسابك',
    );
  }
}

class SimplePage extends StatelessWidget {
  final String title;
  final IconData icon;
  final String description;

  const SimplePage({
    super.key,
    required this.title,
    required this.icon,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: gold, size: 65),
            const SizedBox(height: 15),
            Text(
              title,
              style: const TextStyle(
                color: gold,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(description),
          ],
        ),
      ),
    );
  }
}
