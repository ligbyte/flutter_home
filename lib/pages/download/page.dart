import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class DownloadPage extends StatelessWidget {
  const DownloadPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: bodyView(),
    );
  }

  Widget bodyView() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xffa3c1c6),
            Color(0xffe9d2c7),
          ],
        ),
      ),
      alignment: Alignment.center,
      child: mainView(),
    );
  }

  Widget mainView() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset('assets/icons/logo.png'),
        SizedBox(height: 32),
        ElevatedButton(
          onPressed: _downloadApp,
          child: Text('开始下载'),
          style: ElevatedButton.styleFrom(
            primary: Colors.black,
          ),
        ),
      ],
    );
  }

  Future<void> _downloadApp() async {
    await launch('https://sharefs.ali.kugou.com/202201021430/d7a942d073b9c9b257455b26e4e2572a/KGTX/CLTX001/a9527f71f7149f13e1f78b23c25dd30b.mp3');
  }
}
