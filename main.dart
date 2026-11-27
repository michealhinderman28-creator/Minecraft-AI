import 'package:flutter/material.dart';

void main() => runApp(const MinecraftAIApp());

const bg = Color(0xFF0B100D);
const panel = Color(0xFF151F19);
const green = Color(0xFF45D483);
const muted = Color(0xFF9CB2A3);

class MinecraftAIApp extends StatelessWidget {
  const MinecraftAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Minecraft AI',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: green,
          brightness: Brightness.dark,
          surface: panel,
        ),
        useMaterial3: true,
        fontFamily: null,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selected = 0;
  final pages = const [
    ChatPage(),
    ImagePage(),
    VideoPage(),
    SkriptPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: bg,
          titleSpacing: 18,
          title: const Row(
            children: [
              Icon(Icons.memory_rounded, color: green),
              SizedBox(width: 9),
              Text('Minecraft AI', style: TextStyle(fontWeight: FontWeight.w800)),
            ],
          ),
          actions: [
            IconButton(
              tooltip: 'الإعدادات',
              onPressed: () => showDialog(
                context: context,
                builder: (_) => const AlertDialog(
                  title: Text('الإعدادات'),
                  content: Text('هذه نسخة أولية. سيتم ربط الحسابات والذكاء الاصطناعي في المراحل القادمة.'),
                ),
              ),
              icon: const Icon(Icons.settings_outlined),
            ),
          ],
        ),
        body: SafeArea(child: pages[selected]),
        bottomNavigationBar: NavigationBar(
          backgroundColor: panel,
          indicatorColor: green.withOpacity(.18),
          selectedIndex: selected,
          onDestinationSelected: (v) => setState(() => selected = v),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.chat_bubble_outline), selectedIcon: Icon(Icons.chat), label: 'محادثة'),
            NavigationDestination(icon: Icon(Icons.image_outlined), selectedIcon: Icon(Icons.image), label: 'الصور'),
            NavigationDestination(icon: Icon(Icons.movie_outlined), selectedIcon: Icon(Icons.movie), label: 'الفيديو'),
            NavigationDestination(icon: Icon(Icons.code), selectedIcon: Icon(Icons.code_rounded), label: 'Skript'),
          ],
        ),
      ),
    );
  }
}

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});
  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final controller = TextEditingController();
  final messages = <String>[
    'هلا! أنا Minecraft AI 👋',
    'أكدر أساعدك بأفكار Minecraft وشرح Skript. ربط نموذج الذكاء الاصطناعي راح نضيفه بالمرحلة القادمة.',
  ];

  void send() {
    final value = controller.text.trim();
    if (value.isEmpty) return;
    setState(() {
      messages.add(value);
      messages.add('وصلت رسالتك! هذه نسخة الواجهة الأولية؛ نحتاج ربط خدمة AI حتى أقدر أجاوب عليها فعلياً.');
      controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.fromLTRB(16, 10, 16, 8),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFF183B28), Color(0xFF14231A)]),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: green.withOpacity(.25)),
          ),
          child: const Row(
            children: [
              CircleAvatar(backgroundColor: Color(0xFF254A34), child: Icon(Icons.smart_toy_outlined, color: green)),
              SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('مساعد Minecraft الذكي', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                SizedBox(height: 4),
                Text('أفكار • سكربتات • إضافات • مساعدة', style: TextStyle(color: muted, fontSize: 12)),
              ])),
              Icon(Icons.circle, color: green, size: 9),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: messages.length,
            itemBuilder: (context, index) {
              final mine = index > 1 && index.isEven;
              return Align(
                alignment: mine ? Alignment.centerLeft : Alignment.centerRight,
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 310),
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(13),
                  decoration: BoxDecoration(
                    color: mine ? const Color(0xFF244832) : panel,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(messages[index], style: const TextStyle(height: 1.4)),
                ),
              );
            },
          ),
        ),
        Container(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
          color: panel,
          child: Row(
            children: [
              IconButton(onPressed: () => _notice(context, 'إرفاق الصور سيتم تفعيله في المرحلة القادمة.'), icon: const Icon(Icons.add_photo_alternate_outlined, color: green)),
              Expanded(
                child: TextField(
                  controller: controller,
                  onSubmitted: (_) => send(),
                  decoration: InputDecoration(
                    hintText: 'اكتب سؤالك عن ماينكرافت...',
                    filled: true,
                    fillColor: bg,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide.none),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filled(
                style: IconButton.styleFrom(backgroundColor: green, foregroundColor: bg),
                onPressed: send,
                icon: const Icon(Icons.send_rounded),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class ImagePage extends StatelessWidget {
  const ImagePage({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    icon: Icons.image_search,
    title: 'تحليل الصور',
    description: 'ارفع صورة من ماينكرافت حتى نحللها ونشرح محتواها بعد ربط خدمة الرؤية بالذكاء الاصطناعي.',
    action: 'اختيار صورة',
    onTap: () => _notice(context, 'اختيار الصور وتحليلها سيتم تفعيله بالمرحلة القادمة.'),
    foot: 'الحد المخطط: 1000 صورة، ثم انتظار 10 دقائق. سيتم تطبيقه على الخادم حتى لا يمكن تجاوزه بتغيير الهاتف.',
  );
}

class VideoPage extends StatelessWidget {
  const VideoPage({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    icon: Icons.movie_creation_outlined,
    title: 'صناعة الفيديو',
    description: 'أنشئ فيديو من وصف تكتبه أو من صور ترفعها. المدة المستهدفة تصل إلى 60 ثانية.',
    action: 'إنشاء فيديو',
    onTap: () => _notice(context, 'مولّد الفيديو يحتاج ربط خدمة توليد فيديو. لم يتم تفعيله بعد.'),
    foot: 'توليد فيديو دقيقة كاملة قد يتطلب عدة مقاطع وخدمة توفر خطة مجانية أو محدودة.',
  );
}

class SkriptPage extends StatelessWidget {
  const SkriptPage({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    icon: Icons.code_rounded,
    title: 'مساعد Skript',
    description: 'اطلب سكربت لماينكرافت Java، أو الصق كودك حتى نساعدك بتحديد الأخطاء وإصلاحها.',
    action: 'إنشاء سكربت',
    onTap: () => _notice(context, 'مولّد الأكواد الذكي سيتم ربطه في المرحلة القادمة.'),
    foot: 'سنستهدف Minecraft Java 1.21 وSkript 2.14+ حسب احتياج المشروع.',
  );
}

class FeaturePage extends StatelessWidget {
  final IconData icon;
  final String title, description, action, foot;
  final VoidCallback onTap;
  const FeaturePage({super.key, required this.icon, required this.title, required this.description, required this.action, required this.onTap, required this.foot});

  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(22),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(24), border: Border.all(color: green.withOpacity(.18))),
        child: Column(
          children: [
            CircleAvatar(radius: 38, backgroundColor: green.withOpacity(.13), child: Icon(icon, color: green, size: 38)),
            const SizedBox(height: 18),
            Text(title, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text(description, textAlign: TextAlign.center, style: const TextStyle(color: muted, height: 1.6)),
            const SizedBox(height: 22),
            SizedBox(width: double.infinity, child: FilledButton.icon(onPressed: onTap, icon: const Icon(Icons.add), label: Text(action), style: FilledButton.styleFrom(backgroundColor: green, foregroundColor: bg, padding: const EdgeInsets.all(14)))),
            const SizedBox(height: 16),
            Text(foot, textAlign: TextAlign.center, style: const TextStyle(color: muted, fontSize: 12, height: 1.5)),
          ],
        ),
      ),
    ),
  );
}

void _notice(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message), behavior: SnackBarBehavior.floating));
}
