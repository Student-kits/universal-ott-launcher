import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(OTTLauncherApp());
}

class OTTLauncherApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Universal OTT Launcher',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(useMaterial3: true).copyWith(
        colorScheme: ColorScheme.dark(
          primary: Colors.blueAccent,
          secondary: Colors.tealAccent,
        ),
      ),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final List<Map<String, String>> ottPlatforms = [
    {"name": "Disney+ Hotstar", "url": "https://www.hotstar.com/in", "logo": "https://upload.wikimedia.org/wikipedia/en/1/1f/Disney%2B_Hotstar_logo.svg"},
    {"name": "Netflix", "url": "https://www.netflix.com/in", "logo": "https://upload.wikimedia.org/wikipedia/commons/0/08/Netflix_2015_logo.svg"},
    {"name": "Prime Video", "url": "https://www.primevideo.com", "logo": "https://upload.wikimedia.org/wikipedia/commons/f/f1/Prime_Video.png"},
    {"name": "Zee5", "url": "https://www.zee5.com", "logo": "https://upload.wikimedia.org/wikipedia/commons/3/38/Zee5-official-logo.jpeg"},
    {"name": "SonyLIV", "url": "https://www.sonyliv.com", "logo": "https://upload.wikimedia.org/wikipedia/en/1/1d/SonyLIV_Logo_2020.svg"},
    {"name": "JioCinema", "url": "https://www.jiocinema.com", "logo": "https://upload.wikimedia.org/wikipedia/en/7/7d/JioCinema_Logo.png"},
  ];

  Future<void> _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('🎬 Universal OTT Launcher'),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1,
        ),
        itemCount: ottPlatforms.length,
        itemBuilder: (context, index) {
          final platform = ottPlatforms[index];
          return GestureDetector(
            onTap: () => _launchURL(platform['url']!),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 3)),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.network(platform['logo']!, height: 60),
                  const SizedBox(height: 12),
                  Text(
                    platform['name']!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}