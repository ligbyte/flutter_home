import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:cow/pages/download/download.dart' deferred as dl;
import 'package:cow/widgets/markdown.dart' deferred as md;

class HomeController extends GetxController {
  final swpierImages = [
    'https://raw.githubusercontent.com/mocaraka/assets/main/temp/742.jpg',
    'https://raw.githubusercontent.com/mocaraka/assets/main/temp/954.jpg',
    'https://raw.githubusercontent.com/mocaraka/assets/main/temp/321.jpg',
  ];

  Future<void> clickMobile() async {
    if (!GetPlatform.isMobile) {
      // Get.dialog();
      // return;
    }

    await dl.loadLibrary();
    await Get.to(() => dl.DownloadPage(), routeName: 'app');
  }

  Future<void> clickDesktop() async {
    await launch('https://ggdream.github.io/cerise/');
  }

  /// 跳转到用户协议页
  Future<void> lookUserProtocol() async {
    await _lookDocs('用户协议', '/ssssssss', 'user');
  }

  /// 跳转到隐私协议页
  Future<void> lookPrivacyProtocol() async {
    await _lookDocs('隐私协议', '/ssssssss', 'privacy');
  }

  Future<void> _lookDocs(String title, String url, String name) async {
    await md.loadLibrary();
    await Get.to(
      () => md.MarkdownPage(title: title, url: url),
      routeName: 'protocols/$name',
    );
  }
}
