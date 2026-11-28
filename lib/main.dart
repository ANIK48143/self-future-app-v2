import 'package:flutter/material.dart';

void main() {
  runApp(const SelfFutureApp());
}

class SelfFutureApp extends StatelessWidget {
  const SelfFutureApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SELF FUTURE ONLINE WORK',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF143D66),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF143D66)),
        useMaterial3: true,
      ),
      home: const MainHomeScreen(),
    );
  }
}

class TxnItem {
  final String title;
  final double amount;
  final String dateText;

  TxnItem({required this.title, required this.amount, required this.dateText});
}

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({super.key});

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  int _selectedIndex = 0;
  double _balance = 0.00;
  final List<TxnItem> _transactions = [];

  void _addBalance(String taskTitle, double reward) {
    setState(() {
      _balance += reward;
      _transactions.insert(
        0,
        TxnItem(
          title: '$taskTitle - কাজ সম্পন্ন',
          amount: reward,
          dateText: 'সম্পন্ন হয়েছে',
        ),
      );
    });
  }

  Future<void> _openTaskPage(String title, String subtitle, double reward) async {
    final bool? completed = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => TaskDetailScreen(
          title: title,
          subtitle: subtitle,
          reward: reward,
        ),
      ),
    );

    if (completed == true && mounted) {
      _addBalance(title, reward);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('অভিনন্দন! ৳${reward.toStringAsFixed(2)} ব্যালেন্সে যুক্ত হয়েছে।'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildHomeTab(),
      _buildTasksTab(),
      _buildPackagesTab(),
      _buildWalletTab(),
      _buildProfileTab(),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF143D66),
        foregroundColor: Colors.white,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'SELF FUTURE',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Text(
              'ONLINE WORK',
              style: TextStyle(fontSize: 11, letterSpacing: 1.2),
            ),
          ],
        ),
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (idx) => setState(() => _selectedIndex = idx),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'হোম'),
          NavigationDestination(icon: Icon(Icons.task_alt_outlined), selectedIcon: Icon(Icons.task_alt), label: 'কাজ'),
          NavigationDestination(icon: Icon(Icons.card_giftcard_outlined), selectedIcon: Icon(Icons.card_giftcard), label: 'প্যাকেজ'),
          NavigationDestination(icon: Icon(Icons.account_balance_wallet_outlined), selectedIcon: Icon(Icons.account_balance_wallet), label: 'ওয়ালেট'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'প্রোফাইল'),
        ],
      ),
    );
  }

  Widget _buildHomeTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'স্বাগতম 👋',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: const LinearGradient(
              colors: [Color(0xFF1A4E85), Color(0xFF0E2947)],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('উত্তোলনযোগ্য ব্যালেন্স', style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 8),
              Text(
                '৳ ${_balance.toStringAsFixed(2)}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'কাজ সম্পন্ন করলে ব্যালেন্স আপডেট হবে',
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const Text('দ্রুত সেবা', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.45,
          children: [
            _quickTile(Icons.check_circle_outline, 'ফ্রি কাজ', 'কাজ খুঁজুন', () {
              setState(() => _selectedIndex = 1);
            }),
            _quickTile(Icons.school_outlined, 'প্রশিক্ষণ', 'দক্ষতা শিখুন', () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('প্রশিক্ষণ মডিউল শীঘ্রই যুক্ত হচ্ছে।')),
              );
            }),
            _quickTile(Icons.card_giftcard, 'প্যাকেজ', 'ডিজিটাল সেবা', () {
              setState(() => _selectedIndex = 2);
            }),
            _quickTile(Icons.account_balance_wallet, 'ওয়ালেট', 'লেনদেন দেখুন', () {
              setState(() => _selectedIndex = 3);
            }),
          ],
        ),
      ],
    );
  }

  Widget _quickTile(IconData icon, String title, String subtitle, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: const Color(0xFF143D66), size: 28),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildTasksTab() {
    final tasks = [
      ('বাংলা টাইপিং', 'নির্দেশনা অনুযায়ী লেখা টাইপ করুন • ফ্রি কাজ', 15.0),
      ('ডাটা এন্ট্রি', 'প্রদত্ত তথ্য নির্ভুলভাবে সাজান • ফ্রি কাজ', 20.0),
      ('ডিজিটাল কনটেন্ট', 'কনটেন্ট তৈরি ও জমা দিন • প্রজেক্ট', 35.0),
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('কাজের তালিকা', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        ...tasks.map(
          (t) => Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const Icon(Icons.description_outlined, color: Color(0xFF143D66)),
              title: Text(t.$1, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${t.$2}\nপারিশ্রমিক: ৳${t.$3.toStringAsFixed(0)}'),
              isThreeLine: true,
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _openTaskPage(t.$1, t.$2, t.$3),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPackagesTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        Text('প্যাকেজসমূহ', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        SizedBox(height: 12),
        Card(
          child: ListTile(
            title: Text('বেসিক ফ্রি প্ল্যান'),
            subtitle: Text('দৈনিক নির্ধারিত ফ্রি কাজ করার সুবিধা'),
            trailing: Text('ফ্রি', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ),
      ],
    );
  }

  Widget _buildWalletTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFF143D66),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('মোট ব্যালেন্স', style: TextStyle(color: Colors.white70)),
                const SizedBox(height: 6),
                Text(
                  '৳ ${_balance.toStringAsFixed(2)}',
                  style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text('লেনদেনের তালিকা', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        if (_transactions.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 24),
            child: Center(child: Text('এখনো কোনো লেনদেন হয়নি। কাজ সম্পন্ন করুন।')),
          )
        else
          ..._transactions.map(
            (tx) => Card(
              child: ListTile(
                title: Text(tx.title),
                subtitle: Text(tx.dateText),
                trailing: Text(
                  '+৳${tx.amount.toStringAsFixed(2)}',
                  style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildProfileTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const ListTile(
          leading: CircleAvatar(child: Icon(Icons.person)),
          title: Text('ইউজার প্রোফাইল', style: TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text('স্ট্যাটাস: সক্রিয়'),
        ),
        const Divider(),
        ListTile(
          leading: const Icon(Icons.check_circle_outline),
          title: const Text('সম্পন্ন কাজ'),
          trailing: Text('${_transactions.length} টি'),
        ),
      ],
    );
  }
}

class TaskDetailScreen extends StatefulWidget {
  final String title;
  final String subtitle;
  final double reward;

  const TaskDetailScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.reward,
  });

  @override
  State<TaskDetailScreen> createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends State<TaskDetailScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submitTask() {
    if (_controller.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('অনুগ্রহ করে কাজের তথ্য বা লেখা পূরণ করুন।')),
      );
      return;
    }
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.subtitle, style: const TextStyle(color: Colors.black87)),
            const SizedBox(height: 8),
            Text(
              'নির্ধারিত পারিশ্রমিক: ৳${widget.reward.toStringAsFixed(2)}',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _controller,
              maxLines: 5,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'এখানে আপনার কাজ বা তথ্য লিখুন...',
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submitTask,
                child: const Text('কাজ জমা দিন'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
