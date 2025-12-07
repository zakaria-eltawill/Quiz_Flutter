import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

/// تطبيق بسيط يعرض قائمة مقالات بتصميم جديد وواجهة باللغة العربية
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'تطبيق المقالات',
      // نستخدم ThemeData بسيط مع لون مميز
      theme: ThemeData(
        primarySwatch: Colors.teal,
      ),
      home: NewsArticlePage(),
    );
  }
}

/// صفحة تعرض قائمة مقالات داخل `ListView` مع تصميم بطاقات
/// جميع التعليقات والتوثيق مكتوب باللغة العربية لتسهيل القراءة
class NewsArticlePage extends StatelessWidget {
  // قائمة المقالات: عنوان، مؤلف، تاريخ، صورة قصيرة وملخص
  final List<Map<String, String>> _articles = [
    {
      'title': 'إطلاق تحديث Flutter 3.0',
      'author': 'أحمد العلي',
      'date': '5 ديسمبر 2025',
      'image': 'https://picsum.photos/seed/flutter/800/400',
      'summary': 'أصدرت منظومة Flutter نسخة 3.0 مع تحسينات في الأداء ودعم أفضل للمنصات.',
      'content': 'تضمن التحديث تحسينات كبيرة على محرّك العرض وأدوات التطوير، مما يسهل بناء تطبيقات أسرع وأكثر استجابة.'
    },
    {
      'title': 'تقدّم جديد في مجال الذكاء الاصطناعي',
      'author': 'ليلى يوسف',
      'date': '4 ديسمبر 2025',
      'image': 'https://picsum.photos/seed/ai/800/400',
      'summary': 'قامت فرق بحثية بإطلاق نموذج قادر على تفسير الصور بدقة أعلى.',
      'content': 'النموذج الجديد يظهر أداءً متقدماً في مهام الرؤية الحاسوبية مع متطلبات حسابية أقل.'
    },
    {
      'title': 'تحديث أحوال الطقس',
      'author': 'مركز الأرصاد',
      'date': '3 ديسمبر 2025',
      'image': 'https://picsum.photos/seed/weather/800/400',
      'summary': 'من المتوقع هطول أمطار خفيفة على السواحل مع انخفاض طفيف في درجات الحرارة.',
      'content': 'ينصح بتوخي الحذر أثناء القيادة واتباع تعليمات السلامة عند المناطق المنخفضة.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    // نجعل اتجاه النص من اليمين إلى اليسار ليتناسب مع العربية
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text('مقالات الأخبار'),
          centerTitle: true,
        ),
        // نستخدم SafeArea ليكون التصميم مناسباً على جميع الشاشات
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
            child: ListView.builder(
              itemCount: _articles.length,
              itemBuilder: (context, index) {
                final article = _articles[index];
                return ArticleCard(
                  title: article['title']!,
                  author: article['author']!,
                  date: article['date']!,
                  imageUrl: article['image']!,
                  summary: article['summary']!,
                  content: article['content']!,
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

/// ويدجت يعرض بطاقة مقالة مع صورة وعنوان وملخص
/// عند الضغط ينتقل إلى صفحة التفاصيل لعرض المحتوى الكامل
class ArticleCard extends StatelessWidget {
  final String title;
  final String author;
  final String date;
  final String imageUrl;
  final String summary;
  final String content;

  ArticleCard({
    required this.title,
    required this.author,
    required this.date,
    required this.imageUrl,
    required this.summary,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8.0),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          // عرض ملخص قصير كملاحظة بدلاً من الانتقال إلى صفحة تفاصيل
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(summary, textDirection: TextDirection.rtl),
              duration: Duration(seconds: 3),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // صورة الرأسية للمقال
            ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
              child: Image.network(
                imageUrl,
                height: 160,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stack) => Container(
                  height: 160,
                  color: Colors.grey.shade300,
                  child: Icon(Icons.broken_image, size: 48, color: Colors.grey),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    summary,
                    style: TextStyle(fontSize: 14, color: Colors.grey[800]),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(author, style: TextStyle(fontSize: 13, color: Colors.grey[700])),
                      Text(date, style: TextStyle(fontSize: 12, color: Colors.grey)),
                    ],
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

// تمت إزالة صفحة التفاصيل؛ السلوك الآن يعرض ملخص عبر SnackBar عند الضغط على البطاقة
