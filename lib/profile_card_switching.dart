import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

/// تطبيق بسيط جداً لعرض بطاقة ملف شخصي
/// يمكن التبديل بين ملفين بالضغط على الزر
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'بطاقة ملف شخصي',
      home: ProfileSwitcherPage(),
    );
  }
}

/// صفحة تعرض بطاقة بسيطة مع زر لتبديل المستخدم المعروض
class ProfileSwitcherPage extends StatefulWidget {
  @override
  State<ProfileSwitcherPage> createState() => _ProfileSwitcherPageState();
}

class _ProfileSwitcherPageState extends State<ProfileSwitcherPage> {
  // قائمة بسيطة من المستخدمين (اسم ولقب)
  final List<Map<String, String>> _profiles = [
    {'name': 'أحمد صالح', 'role': 'مطور Flutter'},
    {'name': 'سارة ناصر', 'role': 'مصممة واجهات'},
  ];

  // مؤشر المستخدم الحالي
  int _current = 0;

  // تبديل إلى المستخدم التالي
  void _nextProfile() {
    setState(() {
      _current = (_current + 1) % _profiles.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final profile = _profiles[_current];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text('عرض البروفايل')),
        body: Center(
          child: Card(
            margin: EdgeInsets.symmetric(horizontal: 24),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(radius: 36, child: Icon(Icons.person, size: 36)),
                  SizedBox(height: 12),
                  Text(profile['name']!, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  SizedBox(height: 6),
                  Text(profile['role']!, style: TextStyle(color: Colors.grey[700])),
                  SizedBox(height: 14),
                  ElevatedButton(
                    onPressed: _nextProfile,
                    child: Text('تغيير البروفايل'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
