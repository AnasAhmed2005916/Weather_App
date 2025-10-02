import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutUs extends StatelessWidget {
  const AboutUs({super.key});
  Future<void> _launchLinkedIn() async {
    final Uri url = Uri.parse("https://www.linkedin.com/in/anas-ahmed-mazhar/");
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Erro');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("عن التطبيق"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "✦ عن التطبيق",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "تطبيق Weather App هو أداة بسيطة وسهلة الاستخدام لعرض حالة الطقس "
              "في أي مدينة أو محافظة. نهدف إلى توفير معلومات دقيقة وسريعة "
              "حول الطقس لمساعدتك في التخطيط ليومك.",
              style: TextStyle(fontSize: 18, height: 1.5),
            ),
            const SizedBox(height: 20),
            const Text(
              "✦ مميزات التطبيق",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            // مميزات التطبيق كـ نقاط
            const Text("• البحث عن حالة الطقس لأي مدينة بسهولة.",
                style: TextStyle(fontSize: 18, height: 1.5)),
            const Text("• مشاركة معلومات الطقس مع الأصدقاء.",
                style: TextStyle(fontSize: 18, height: 1.5)),
            const Text("• وضع ليلي (Dark Mode) لراحة العين.",
                style: TextStyle(fontSize: 18, height: 1.5)),
            const Text("• واجهة بسيطة وسهلة للمبتدئين.",
                style: TextStyle(fontSize: 18, height: 1.5)),
            const SizedBox(height: 10),
            Text(
              'عن المطور 👨‍💻 ',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Anas Ahmed Mazhar',
              style: TextStyle(
                  fontSize: 18, height: 1.5, fontWeight: FontWeight.bold),
            ),
            Text('Flutter Developer',
                style: TextStyle(fontSize: 18, height: 1.5, color: Colors.red)),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: _launchLinkedIn,
              icon: Icon(Icons.link),
              label: Text('Visit me in LinkedIn'),
            )
          ],
        ),
      ),
    );
  }
}
