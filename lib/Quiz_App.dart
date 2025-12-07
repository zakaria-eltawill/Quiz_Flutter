import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

/// تطبيق اختبار بسيط ومبسط باللغة العربية
/// يحتوي على أسئلة قصيرة وخيارات، ويعرض النتيجة النهائية عند الانتهاء
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'اختبار بسيط',
      home: SimpleQuizPage(),
    );
  }
}

/// صفحة الاختبار البسيط
class SimpleQuizPage extends StatefulWidget {
  @override
  State<SimpleQuizPage> createState() => _SimpleQuizPageState();
}

class _SimpleQuizPageState extends State<SimpleQuizPage> {
  // حالة بسيطة: مؤشر السؤال، الإجابة المختارة، والنتيجة
  int _index = 0;
  int? _selected;
  int _score = 0;

  // قائمة أسئلة بسيطة باللغة العربية
  final List<Map<String, Object>> _questions = [
    {
      'q': 'ما نتيجة 2 + 2؟',
      'o': ['3', '4', '5'],
      'a': 1,
    },
    {
      'q': 'ما لون السماء عادة؟',
      'o': ['أخضر', 'أزرق', 'أحمر'],
      'a': 1,
    },
    {
      'q': 'كم عدد أيام الأسبوع؟',
      'o': ['5', '6', '7'],
      'a': 2,
    },
  ];

  // إرسال الإجابة والتحقق
  void _submit() {
    if (_selected == null) return;
    final correct = _questions[_index]['a'] as int;
    if (_selected == correct) _score++;
    setState(() {});
  }

  // الذهاب للسؤال التالي أو إظهار النتيجة النهائية
  void _next() {
    if (_index < _questions.length - 1) {
      setState(() {
        _index++;
        _selected = null;
      });
    } else {
      // عرض نتيجة بسيطة
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text('النتيجة'),
          content: Text('درجتك: $_score / ${_questions.length}'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                setState(() {
                  _index = 0;
                  _selected = null;
                  _score = 0;
                });
              },
              child: Text('إعادة'),
            )
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final q = _questions[_index];
    final options = q['o'] as List<String>;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text('اختبار بسيط')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('السؤال ${_index + 1} من ${_questions.length}', style: TextStyle(fontSize: 16)),
              SizedBox(height: 12),
              Text(q['q'] as String, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              SizedBox(height: 16),
              // عرض الخيارات كبساطيق بسيطة
              ...List.generate(options.length, (i) {
                final selected = _selected == i;
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6.0),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: selected ? Colors.blue : Colors.grey[200],
                      foregroundColor: selected ? Colors.white : Colors.black,
                      padding: EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: () {
                      setState(() => _selected = i);
                    },
                    child: Text(options[i]),
                  ),
                );
              }),
              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _submit,
                      child: Text('إرسال'),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _next,
                      child: Text('التالي'),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
