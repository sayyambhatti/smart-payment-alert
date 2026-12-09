import 'package:flutter/material.dart';
import 'package:notification_listener_service/notification_listener_service.dart';

void main() => runApp(const SmartPaymentAlertApp());

class SmartPaymentAlertApp extends StatefulWidget {
  const SmartPaymentAlertApp({super.key});
  @override
  State<SmartPaymentAlertApp> createState() => _SmartPaymentAlertAppState();
}

class _SmartPaymentAlertAppState extends State<SmartPaymentAlertApp> {
  bool isUrdu = false;
  bool isBusiness = false;

  String t(String en, String ur) => isUrdu ? ur : en;

  @override
void initState() {
  super.initState();

  NotificationListenerService.isPermissionGranted().then((granted) {
    if (!granted) {
      NotificationListenerService.requestPermission();
    }
  });
}
  
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Payment Alert',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF087F5B)),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
      ),
      home: HomePage(
        isUrdu: isUrdu,
        isBusiness: isBusiness,
        onLanguage: (v) => setState(() => isUrdu = v),
        onMode: (v) => setState(() => isBusiness = v),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final bool isUrdu;
  final bool isBusiness;
  final ValueChanged<bool> onLanguage;
  final ValueChanged<bool> onMode;

  const HomePage({
    super.key,
    required this.isUrdu,
    required this.isBusiness,
    required this.onLanguage,
    required this.onMode,
  });

  String tr(String en, String ur) => isUrdu ? ur : en;

  @override
  Widget build(BuildContext context) {
    final title = 'Smart Payment Alert';
    return Directionality(
      textDirection: isUrdu ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          actions: [
            PopupMenuButton<bool>(
              tooltip: tr('Language', 'زبان'),
              icon: const Icon(Icons.language),
              onSelected: onLanguage,
              itemBuilder: (_) => const [
                PopupMenuItem(value: false, child: Text('English')),
                PopupMenuItem(value: true, child: Text('اردو')),
              ],
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF073B32), Color(0xFF0B8060)],
                ),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tr('Your payment overview', 'آپ کی ادائیگیوں کا خلاصہ'),
                    style: const TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    tr(isBusiness ? 'Business Dashboard' : 'Personal Dashboard',
                        isBusiness ? 'کاروباری ڈیش بورڈ' : 'ذاتی ڈیش بورڈ'),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(child: _totalCard(tr('Received today', 'آج موصول'), 'Rs. 0')),
                      const SizedBox(width: 10),
                      Expanded(child: _totalCard(tr('Sent today', 'آج بھیجے'), 'Rs. 0')),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    tr('Demo figures — no live account is connected',
                        'نمائشی اعداد — کوئی حقیقی اکاؤنٹ منسلک نہیں'),
                    style: const TextStyle(color: Colors.white70, fontSize: 11),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Text(tr('Account type', 'اکاؤنٹ کی قسم'),
                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: [
                ButtonSegment(value: false, label: Text(tr('Personal', 'ذاتی')),
                    icon: const Icon(Icons.person_outline)),
                ButtonSegment(value: true, label: Text(tr('Business', 'کاروباری')),
                    icon: const Icon(Icons.storefront_outlined)),
              ],
              selected: {isBusiness},
              onSelectionChanged: (s) => onMode(s.first),
            ),
            const SizedBox(height: 20),
            Text(tr('Payment accounts', 'ادائیگی کے اکاؤنٹس'),
                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            _accountTile(context, 'Easypaisa', tr('Wallet', 'والٹ'), Icons.account_balance_wallet),
            _accountTile(context, 'JazzCash', tr('Wallet', 'والٹ'), Icons.wallet),
            _accountTile(context, tr('Supported banks', 'تعاون یافتہ بینک'), tr('Bank accounts', 'بینک اکاؤنٹس'), Icons.account_balance),
            const SizedBox(height: 20),
            Text(tr('Recent activity', 'حالیہ سرگرمیاں'),
                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Card(
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFE5F5EE),
                  child: Icon(Icons.notifications_active_outlined, color: Color(0xFF087F5B)),
                ),
                title: Text(tr('No transactions yet', 'ابھی کوئی ٹرانزیکشن نہیں')),
                subtitle: Text(tr('Verified activity will appear here after an approved connection.',
                    'منظور شدہ کنکشن کے بعد تصدیق شدہ سرگرمیاں یہاں نظر آئیں گی۔')),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              color: const Color(0xFFFFF4DB),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.info_outline, color: Color(0xFF8A5A00)),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        tr(
                          'Account linking is not active in this starter app. Never enter your wallet PIN, password or OTP here. Live alerts require official provider/bank authorization or approved notification access.',
                          'اس ابتدائی ایپ میں اکاؤنٹ کنکشن فعال نہیں۔ اپنا والٹ PIN، پاس ورڈ یا OTP یہاں کبھی درج نہ کریں۔ حقیقی الرٹس کے لیے بینک/والٹ کی سرکاری اجازت یا منظور شدہ نوٹیفکیشن رسائی ضروری ہے۔',
                        ),
                        style: const TextStyle(color: Color(0xFF684800), fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: 0,
          destinations: [
            NavigationDestination(icon: const Icon(Icons.home_outlined), label: tr('Home', 'ہوم')),
            NavigationDestination(icon: const Icon(Icons.receipt_long), label: tr('Transactions', 'ٹرانزیکشنز')),
            NavigationDestination(icon: const Icon(Icons.notifications_none), label: tr('Alerts', 'الرٹس')),
            NavigationDestination(icon: const Icon(Icons.settings_outlined), label: tr('Settings', 'ترتیبات')),
          ],
        ),
      ),
    );
  }

  Widget _totalCard(String label, String amount) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.white.withValues(alpha: 0.13),
      borderRadius: BorderRadius.circular(14),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        const SizedBox(height: 5),
        Text(amount, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
      ],
    ),
  );

  Widget _accountTile(BuildContext context, String name, String subtitle, IconData icon) =>
      Card(
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: const Color(0xFFE8F4EF),
            child: Icon(icon, color: const Color(0xFF087F5B)),
          ),
          title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
          subtitle: Text(subtitle),
          trailing: OutlinedButton(
            onPressed: () => showDialog<void>(
              context: context,
              builder: (context) => AlertDialog(
                title: Text(name),
                content: Text(tr(
                  'This connection will be enabled only after an official integration is approved. Do not share your PIN, password or OTP.',
                  'یہ کنکشن صرف سرکاری انٹیگریشن کی منظوری کے بعد فعال ہوگا۔ اپنا PIN، پاس ورڈ یا OTP شیئر نہ کریں۔',
                )),
                actions: [
                  TextButton(onPressed: () => Navigator.pop(context),
                      child: Text(tr('OK', 'ٹھیک ہے'))),
                ],
              ),
            ),
            child: Text(tr('Connect', 'منسلک کریں')),
          ),
        ),
      );
}
