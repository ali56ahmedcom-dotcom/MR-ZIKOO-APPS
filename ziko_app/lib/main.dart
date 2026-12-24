
import 'package:flutter/material.dart';

void main() {
  runApp(const ZikoLiveApp());
}

const Color purple = Color(0xFF8B5CF6);
const Color gold = Color(0xFFFFD56A);
const Color dark = Color(0xFF100B1D);
const Color panel = Color(0xFF21162D);
const Color panel2 = Color(0xFF302044);

class ZikoLiveApp extends StatelessWidget {
  const ZikoLiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ZIKO LIVE',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: purple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: MainShell(),
      ),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int selectedIndex = 0;
  int coins = 60000;

  void openFeature(String title, IconData icon) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FeaturePage(title: title, icon: icon),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(onFeature: openFeature),
      DiscoverPage(onFeature: openFeature),
      const MessagesPage(),
      WalletPage(coins: coins),
      const ProfilePage(),
    ];

    return Scaffold(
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
    );
  }
}

class HomePage extends StatelessWidget {
  final void Function(String, IconData) onFeature;

  const HomePage({super.key, required this.onFeature});

  static const List<Map<String, dynamic>> rooms = [
    {
      'name': 'غرفة الملوك 👑',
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
      'name': 'عالم النجوم ⭐',
      'owner': 'SUPER',
      'members': '9/10',
      'icon': Icons.star,
    },
  ];

  static const List<Map<String, dynamic>> features = [
    {'title': 'الهدايا وPK', 'icon': Icons.card_giftcard},
    {'title': 'العائلات', 'icon': Icons.groups},
    {'title': 'CP', 'icon': Icons.favorite},
    {'title': 'المستويات والشهرة', 'icon': Icons.military_tech},
    {'title': 'الوكالات والإدارة', 'icon': Icons.admin_panel_settings},
    {'title': 'الألعاب والمهام', 'icon': Icons.sports_esports},
    {'title': 'اللحظات', 'icon': Icons.camera_alt},
    {'title': 'استوديو المواهب', 'icon': Icons.mic_external_on},
    {'title': 'صندوق الحظ والفعاليات', 'icon': Icons.redeem},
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
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: () => onFeature('الإشعارات', Icons.notifications),
                icon: const Icon(Icons.notifications_none),
              ),
              IconButton(
                onPressed: () => onFeature('البحث', Icons.search),
                icon: const Icon(Icons.search),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF7137A8), Color(0xFF32164F)],
              ),
              borderRadius: BorderRadius.circular(22),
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
                Text('عيش اللحظة مع أصحابك ✨'),
              ],
            ),
          ),
          const SizedBox(height: 22),
          const SectionTitle(title: 'الغرف الصوتية'),
          const SizedBox(height: 10),
          ...rooms.map(
            (room) => RoomCard(
              name: room['name'] as String,
              owner: room['owner'] as String,
              members: room['members'] as String,
              icon: room['icon'] as IconData,
            ),
          ),
          const SizedBox(height: 20),
          const SectionTitle(title: 'عالم ZIKO LIVE'),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: features.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 0.95,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemBuilder: (context, index) {
              final item = features[index];
              return FeatureTile(
                title: item['title'] as String,
                icon: item['icon'] as IconData,
                onTap: () => onFeature(
                  item['title'] as String,
                  item['icon'] as IconData,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class RoomCard extends StatelessWidget {
  final String name;
  final String owner;
  final String members;
  final IconData icon;

  const RoomCard({
    super.key,
    required this.name,
    required this.owner,
    required this.members,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => RoomPage(roomName: name, owner: owner),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 11),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: panel,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: purple.withOpacity(0.45)),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 27,
              backgroundColor: purple.withOpacity(0.25),
              child: Icon(icon, color: gold, size: 27),
            ),
            const SizedBox(width: 12),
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
                  const SizedBox(height: 5),
                  Text(
                    'المالك: $owner',
                    style: const TextStyle(color: Colors.white60),
                  ),
                ],
              ),
            ),
            Column(
              children: [
                const Icon(Icons.people, color: gold),
                Text(members),
              ],
            ),
            const SizedBox(width: 6),
            const Icon(Icons.emoji_events, color: gold),
          ],
        ),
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
  bool muted = true;
  bool soundOn = true;
  bool roomMinimized = false;

  void showGifts() {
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
                  'اختر هديتك 🎁',
                  style: TextStyle(
                    color: gold,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 18),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: panel,
        title: Text(widget.roomName),
        actions: [
          IconButton(
            onPressed: () => setState(() => roomMinimized = !roomMinimized),
            icon: const Icon(Icons.picture_in_picture_alt, color: gold),
          ),
          IconButton(
            onPressed: () => showInfo(context, 'كأس الغرفة', 'ترتيب وتحديات الغرفة'),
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
                const Icon(Icons.diamond, color: gold, size: 36),
                const SizedBox(height: 8),
                Text(
                  widget.roomName,
                  style: const TextStyle(
                    color: gold,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text('المالك: ${widget.owner}'),
                if (roomMinimized)
                  const Text(
                    'الغرفة في وضع التصغير التجريبي',
                    style: TextStyle(color: gold),
                  ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(12),
            child: SectionTitle(title: 'مقاعد المتحدثين'),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: 20,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                childAspectRatio: 0.82,
                crossAxisSpacing: 8,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    CircleAvatar(
                      radius: 29,
                      backgroundColor: index == 0
                          ? gold.withOpacity(0.25)
                          : purple.withOpacity(0.25),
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
            padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 5),
            color: panel,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                RoomAction(
                  icon: muted ? Icons.mic_off : Icons.mic,
                  title: muted ? 'فتح المايك' : 'كتم',
                  onTap: () => setState(() => muted = !muted),
                ),
                RoomAction(
                  icon: soundOn ? Icons.volume_up : Icons.volume_off,
                  title: 'الصوت',
                  onTap: () => setState(() => soundOn = !soundOn),
                ),
                RoomAction(
                  icon: Icons.card_giftcard,
                  title: 'الهدايا',
                  onTap: showGifts,
                ),
                RoomAction(
                  icon: Icons.people,
                  title: 'الأعضاء',
                  onTap: () => showInfo(context, 'الأعضاء', 'قائمة أعضاء الغرفة التجريبية'),
                ),
                RoomAction(
                  icon: Icons.settings,
                  title: 'الإعدادات',
                  onTap: () => showInfo(context, 'إعدادات الغرفة', 'إعدادات تجريبية للغرفة'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class RoomAction extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const RoomAction({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: gold, size: 25),
          const SizedBox(height: 5),
          Text(title, style: const TextStyle(fontSize: 10)),
        ],
      ),
    );
  }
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
  final void Function(String, IconData) onFeature;

  const DiscoverPage({super.key, required this.onFeature});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const PageHeading(title: 'اكتشف', subtitle: 'اكتشف عالم ZIKO LIVE'),
          const SizedBox(height: 18),
          FeatureTile(
            title: 'الغرف النشطة',
            icon: Icons.meeting_room,
            onTap: () => onFeature('الغرف النشطة', Icons.meeting_room),
          ),
          FeatureTile(
            title: 'الأصدقاء الجدد',
            icon: Icons.person_add,
            onTap: () => onFeature('الأصدقاء الجدد', Icons.person_add),
          ),
          FeatureTile(
            title: 'الترتيب اليومي',
            icon: Icons.leaderboard,
            onTap: () => onFeature('الترتيب اليومي', Icons.leaderboard),
          ),
          FeatureTile(
            title: 'الفعاليات',
            icon: Icons.event,
            onTap: () => onFeature('الفعاليات', Icons.event),
          ),
        ],
      ),
    );
  }
}

class MessagesPage extends StatelessWidget {
  const MessagesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const PageHeading(title: 'الرسائل', subtitle: 'محادثاتك وأصدقاؤك'),
          const SizedBox(height: 15),
          ListTile(
            leading: const CircleAvatar(
              backgroundColor: purple,
              child: Icon(Icons.person, color: gold),
            ),
            title: const Text('فريق ZIKO LIVE'),
            subtitle: const Text('أهلاً بيك في التطبيق'),
            trailing: const Icon(Icons.chevron_left),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ChatPage(name: 'فريق ZIKO LIVE'),
                ),
              );
            },
          ),
          const Divider(),
          ListTile(
            leading: const CircleAvatar(
              backgroundColor: panel2,
              child: Icon(Icons.support_agent, color: gold),
            ),
            title: const Text('الدعم الفني'),
            subtitle: const Text('مركز المساعدة'),
            trailing: const Icon(Icons.chevron_left),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ChatPage(name: 'الدعم الفني'),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class ChatPage extends StatefulWidget {
  final String name;

  const ChatPage({super.key, required this.name});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController controller = TextEditingController();
  final List<String> messages = ['أهلاً بيك في ZIKO LIVE'];

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void sendMessage() {
    final value = controller.text.trim();
    if (value.isEmpty) return;
    setState(() {
      messages.add(value);
      controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.name), backgroundColor: panel),
      body: Co
