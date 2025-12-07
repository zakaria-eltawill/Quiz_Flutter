import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

///  يعرض صورة واحدة من الشبكة
 
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'صورة من الشبكة',
      home: SimpleNetworkImagePage(),
    );
  }
}

/// صفحة بسيطة تعرض الصورة من رابط الشبكة في منتصف الشاشة
class SimpleNetworkImagePage extends StatelessWidget {
  // رابط الصورة التي ستعرض
  final String imageUrl = 'https://picsum.photos/600/400';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('صورة من الشبكة')),
      body: Center(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final double maxWidth = constraints.maxWidth * 0.95;
            return Image.network(
              imageUrl,
              // نجعل الصورة تتناسب داخل عرض الحاوية دون قص
              fit: BoxFit.contain,
              width: maxWidth,
              // أثناء التحميل نعرض مؤشر دائري بسيط
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Center(child: CircularProgressIndicator());
              },
              // عند فشل التحميل نعرض أيقونة تحذير بسيطة
              errorBuilder: (context, error, stackTrace) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.broken_image, size: 56, color: Colors.grey),
                    SizedBox(height: 8),
                    Text('تعذر تحميل الصورة', style: TextStyle(color: Colors.grey[700])),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}
