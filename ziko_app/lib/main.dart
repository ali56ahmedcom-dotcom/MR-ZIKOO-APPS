
import 'package:flutter/material.dart';

const purple = Color(0xFF8B5CF6);
const gold = Color(0xFFFFD56A);
const dark = Color(0xFF100B1D);
const panel = Color(0xFF21162D);

void main() {
  runApp(const ZikoLiveApp());
}

class ZikoLiveApp extends StatelessWidget {
  const ZikoLiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ZIKO LIVE',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: purple,
          brightness: Brightness.dark,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: dark,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int tab = 0;
  int coins = 60000;
  String userName = 'ZIKO';
  String bio = 'أهلاً بيكم في ZIKO LIVE';
  final Map<String, List<String>> chats = {
    'أحمد': ['أهلاً بيك في ZIKO LIVE 👋'],
    'سارة': ['نورت التطبيق 💜'],
    'محمد': ['إزيك؟'],
  };

  void toast(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  void openRoom(String roomName) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RoomPage(
          roomName: roomName,
          onGift: (cost) {
            if (coins < cost) {
              toast('رصيدك التجريبي غير كافٍ');
              return;
            }
            setState(() => coins -= cost);
            toast('تم إرسال الهدية تجريبياً 🎁');
          },
        ),
      ),
    );
  }

  void openFeature(String name) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => FeaturePage(title: name)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(
        coins: coins,
        onRoom: openRoom,
        onFeature: openFeature,
        onNotifications: () => openFeature('الإشعارات'),
      ),
      DiscoverPage(onRoom: openRoom, onFeature: openFeature),
      MessagesPage(chats: chats),
      WalletPage(coins: coins, onRecharge: () {
        setState(() => coins += 10000);
        toast('تمت إضافة 10,000 عملة تجريبية');
      }),
      ProfilePage(
        name: userName,
        bio: bio,
        coins: coins,
        onEdit: (name, description) {
          setState(() {
            userName = name;
            bio = description;
          });
        },
        onFeature: openFeature,
      ),
    ];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(child: pages[tab]),
        bottomNavigationBar: NavigationBar(
          backgroundColor: panel,
          indicatorColor: purple.withOpacity(.25),
          selectedIndex: tab,
          onDestinationSelected: (value) => setState(() => tab = value),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'الرئيسية',
            ),
            NavigationDestination(
              icon: Icon(Icons.explore_outlined),
              selectedIcon: Icon(Icons.explore),
              label: 'اكتشف',
            ),
            NavigationDestination(
              icon: Icon(Icons.chat_bubble_outline),
              selectedIcon: Icon(Icons.chat),
              label: 'الرسائل',
            ),
            NavigationDestination(
              icon: Icon(Icons.account_balance_wallet_outlined),
              selectedIcon: Icon(Icons.account_balance_wallet),
              label: 'المحفظة',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'حسابي',
            ),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final int coins;
  final Function(String) onRoom;
  final Function(String) onFeature;
  final VoidCallback onNotifications;

  const HomePage({
    super.key,
    required this.coins,
    required this.onRoom,
    required this.onFeature,
    required this.onNotifications,
  });

  @override
  Widget build(BuildContext context) {
    final features = [
      'العائلات',
      'نظام CP',
      'المستويات والشهرة',
      'الوكالات والإدارة',
      'الألعاب والمهام',
      'اللحظات',
      'استوديو المواهب',
      'صندوق الحظ',
      'الفعاليات',
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                'ZIKO LIVE',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: gold,
                ),
              ),
            ),
            IconButton(
              onPressed: onNotifications,
              icon: const Icon(Icons.notifications_none, color: gold),
            ),
            const Icon(Icons.monetization_on, color: gold),
            const SizedBox(width: 5),
            Text('$coins'),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [purple, Color(0xFF39205D), panel],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('عالمك الصوتي يبدأ هنا',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              Text('غرف • أصدقاء • ألعاب • هدايا'),
            ],
          ),
        ),
        const SizedBox(height: 22),
        const SectionTitle('الغرف الصوتية'),
        RoomCard(
          title: 'غرفة الملوك 👑',
          subtitle: 'غرفة عامة • 28/30',
          onTap: () => onRoom('غرفة الملوك 👑'),
        ),
        RoomCard(
          title: 'سهرانين مع بعض',
          subtitle: 'غرفة عامة • 16/20',
          onTap: () => onRoom('سهرانين مع بعض'),
        ),
        RoomCard(
          title: 'أصدقاء ZIKO',
          subtitle: 'غرفة الأصدقاء • 12/15',
          onTap: () => onRoom('أصدقاء ZIKO'),
        ),
        const SizedBox(height: 22),
        const SectionTitle('عالم ZIKO LIVE'),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: features.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 1.08,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemBuilder: (context, index) {
            final icons = [
              Icons.groups,
              Icons.favorite,
              Icons.military_tech,
              Icons.business,
              Icons.sports_esports,
              Icons.camera_alt,
              Icons.mic,
              Icons.card_giftcard,
              Icons.event,
            ];
            return FeatureTile(
              title: features[index],
              icon: icons[index],
              onTap: () => onFeature(features[index]),
            );
          },
        ),
      ],
    );
  }
}

class DiscoverPage extends StatelessWidget {
  final Function(String) onRoom;
  final Function(String) onFeature;

  const DiscoverPage({
    super.key,
    required this.onRoom,
    required this.onFeature,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const PageHeading(title: 'اكتشف'),
        const SizedBox(height: 15),
        const TextField(
          decoration: InputDecoration(
            hintText: 'ابحث عن غرف أو أصدقاء',
            prefixIcon: Icon(Icons.search),
            filled: true,
            fillColor: panel,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(15)),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 18),
        RoomCard(
          title: 'غرفة النجوم ⭐',
          subtitle: 'غرفة عامة • متاحة الآن',
          onTap: () => onRoom('غرفة النجوم ⭐'),
        ),
        RoomCard(
          title: 'وكالة الأبطال',
          subtitle: 'غرفة وكالة • متاحة الآن',
          onTap: () => onRoom('وكالة الأبطال'),
        ),
        FeatureTile(
          title: 'استوديو المواهب',
          icon: Icons.mic,
          onTap: () => onFeature('استوديو المواهب'),
        ),
      ],
    );
  }
}

class MessagesPage extends StatelessWidget {
  final Map<String, List<String>> chats;

  const MessagesPage({super.key, required this.chats});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const PageHeading(title: 'الرسائل الخاصة'),
        const SizedBox(height: 15),
        ...chats.keys.map((name) => Card(
              color: panel,
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: purple,
                  child: Icon(Icons.person, color: Colors.white),
                ),
                title: Text(name),
                subtitle: Text(
                  chats[name]!.isEmpty ? 'ابدأ المحادثة' : chats[name]!.last,
                  maxLines: 1,
                ),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ChatPage(friendName: name),
                    ),
                  );
                },
              ),
            )),
        const SizedBox(height: 15),
        FilledButton.icon(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('قائمة الأصدقاء التجريبية')),
            );
          },
          icon: const Icon(Icons.person_add),
          label: const Text('إضافة صديق'),
        ),
      ],
    );
  }
}

class ChatPage extends StatefulWidget {
  final String friendName;

  const ChatPage({super.key, required this.friendName});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final controller = TextEditingController();
  final messages = <String>['أهلاً بيك 👋'];

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void send() {
    final value = controller.text.trim();
    if (value.isEmpty) return;
    setState(() => messages.add(value));
    controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text(widget.friendName)),
        body: Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(15),
                itemCount: messages.length,
                itemBuilder: (context, index) => Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(13),
                    decoration: BoxDecoration(
                      color: purple.withOpacity(.25),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Text(messages[index]),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('إرفاق الصور قيد التطوير')),
                    ),
                    icon: const Icon(Icons.image),
                  ),
                  Expanded(
                    child: TextField(
                      controller: controller,
                      decoration: const InputDecoration(
                        hintText: 'اكتب رسالتك...',
                        filled: true,
                        fillColor: panel,
                        border: OutlineInputBorder(),
                      ),
                      onSubmitted: (_) => send(),
                    ),
                  ),
                  IconButton(
                    onPressed: send,
                    icon: const Icon(Icons.send, color: gold),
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

class WalletPage extends StatelessWidget {
  final int coins;
  final VoidCallback onRecharge;

  const WalletPage({
    super.key,
    required this.coins,
    required this.onRecharge,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const PageHeading(title: 'المحفظة'),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [purple, panel]),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              const Icon(Icons.monetization_on, color: gold, size: 48),
              const Text('رصيد العملات'),
              Text(
                '$coins',
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: gold,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        FilledButton.icon(
          onPressed: onRecharge,
          icon: const Icon(Icons.add),
          label: const Text('إضافة 10,000 عملة تجريبية'),
        ),
        const SizedBox(height: 12),
        ListTile(
          tileColor: panel,
          leading: const Icon(Icons.history),
          title: const Text('سجل العمليات'),
          onTap: () => showInfo(context, 'سجل العمليات', 'لا توجد عمليات حقيقية بعد.'),
        ),
        ListTile(
          tileColor: panel,
          leading: const Icon(Icons.card_giftcard),
          title: const Text('الهدايا'),
          onTap: () => showInfo(context, 'الهدايا', 'متجر الهدايا قيد التجهيز.'),
        ),
      ],
    );
  }
}

class ProfilePage extends StatelessWidget {
  final String name;
  final String bio;
  final int coins;
  final Function(String, String) onEdit;
  final Function(String) onFeature;

  const ProfilePage({
    super.key,
    required this.name,
    required this.bio,
    required this.coins,
    required this.onEdit,
    required this.onFeature,
  });

  Future<void> edit(BuildContext context) async {
    final nameController = TextEditingController(text: name);
    final bioController = TextEditingController(text: bio);

    await showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: panel,
        title: const Text('تعديل الملف الشخصي'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'الاسم'),
            ),
            TextField(
              controller: bioController,
              decoration: const InputDecoration(labelText: 'النبذة'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () {
              onEdit(nameController.text.trim(), bioController.text.trim());
              Navigator.pop(dialogContext);
            },
            child: const Text('حفظ'),
          ),
        ],
      ),
    );
    nameController.dispose();
    bioController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const PageHeading(title: 'حسابي'),
        const SizedBox(height: 20),
        Center(
          child: Column(
            children: [
              const CircleAvatar(
                radius: 48,
                backgroundColor: purple,
                child: Icon(Icons.person, size: 55),
              ),
              const SizedBox(height: 12),
              Text(name, style: const TextStyle(fontSize: 23)),
              const SizedBox(height: 5),
              const Text('ID: 100036', style: TextStyle(color: gold)),
              Text(bio, textAlign: TextAlign.center),
            ],
          ),
        ),
        const SizedBox(height: 18),
        FilledButton.icon(
          onPressed: () => edit(context),
          icon: const Icon(Icons.edit),
          label: const Text('تعديل الملف الشخصي'),
        ),
        const SizedBox(height: 15),
        ProfileOption(
          icon: Icons.military_tech,
          title: 'مستوياتي وإنجازاتي',
          onTap: () => onFeature('المستويات والشهرة'),
        ),
        ProfileOption(
          icon: Icons.card_giftcard,
          title: 'إطاراتي وهداياي',
          onTap: () => onFeature('المتجر والإطارات'),
        ),
        ProfileOption(
          icon: Icons.groups,
          title: 'عائلتي',
          onTap: () => onFeature('العائلات'),
        ),
        ProfileOption(
          icon: Icons.favorite,
          title: 'شريك CP',
          onTap: () => onFeature('نظام CP'),
        ),
        ProfileOption(
          icon: Icons.business,
          title: 'الوكالات',
          onTap: () => onFeature('الوكالات والإدارة'),
        ),
        ProfileOption(
          icon: Icons.settings,
          title: 'الإعدادات والخصوصية',
          onTap: () => onFeature('الإعدادات والخصوصية'),
        ),
      ],
    );
  }
}

class RoomPage extends StatefulWidget {
  final String roomName;
  final Function(int) onGift;

  const RoomPage({
    super.key,
    required this.roomName,
    required this.onGift,
  });

  @override
  State<RoomPage> createState() => _RoomPageState();
}

class _RoomPageState extends State<RoomPage> {
  bool muted = true;
  bool joined = false;
  final Set<int> occupied = {0, 1, 2, 4};

  void message(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text)),
    );
  }

  void giftPanel() {
    showModalBottomSheet(
      context: context,
      backgroundColor: panel,
      builder: (context) => Padding(
        padding: const EdgeInsets.all(18),
        child: Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            const SizedBox(
              width: double.infinity,
              child: Text('اختر هدية',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ),
            ...[
              ['وردة 🌹', 100],
              ['قلب ❤️', 500],
              ['تاج 👑', 1000],
              ['سيارة 🚗', 5000],
            ].map((gift) => SizedBox(
                  width: 140,
                  child: OutlinedButton(
                    onPressed: () {
     
