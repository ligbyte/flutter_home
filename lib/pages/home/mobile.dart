import 'package:card_swiper/card_swiper.dart';
import 'package:cow/widgets/player.dart';
import 'package:device_frame/device_frame.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:cow/assets/assets.dart';
import 'package:url_launcher/url_launcher.dart';

import 'controller.dart';

class HomeMobilePage extends StatelessWidget {
  HomeMobilePage({Key? key}) : super(key: key);

  final _controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      body: bodyView(),
    );
  }

  Widget bodyView() {
    return SingleChildScrollView(
      child: Column(
        children: [
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Image.network(
              'https://raw.githubusercontent.com/mocaraka/assets/main/temp/352.jpg',
              fit: BoxFit.cover,
            ),
          ),
          metaView(),
          SizedBox(height: 16),
          swiperView(),
          SizedBox(height: 60),
          introduceView(),
          SizedBox(height: 60),
          footerView(),
          SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget footerView() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: () => launch('https://beian.miit.gov.cn'),
          child: Text(
            '蜀ICP备2022001316号-1 | Copyright © 2022 测试服',
            style: TextStyle(color: Colors.white, fontSize: 12),
          ),
        ),
      ],
    );
  }

  Widget introduceView() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '应用描述:',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  '布灵布灵是集恋爱、交友、约会、聊天、陪玩等一体的社交类app，意在为全球华人打造高质量、高效率的交友环境。特色功能为一对一视频聊天，为线下约会提供高真实性的保障，app内认证女用户无假照片。全球华人约会交友神器，高颜值互动社区，视频一对一聊天，保护隐私，匿名更贴心。',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 16),
          if (GetPlatform.isWeb)
            SizedBox(
              width: 60,
              child: DeviceFrame(
                device: Devices.ios.iPhone13,
                screen: SizedBox.expand(
                  child: FittedBox(
                    fit: BoxFit.cover,
                    child: PlayerView(url: '/test.mp4'),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget swiperView() {
    return SizedBox(
      height: 120,
      child: Swiper(
        autoplay: true,
        itemCount: _controller.swpierImages.length,
        viewportFraction: .7,
        scale: .8,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Image.network(
                _controller.swpierImages[index],
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget metaView() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 28,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '樱桃部落',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 8),
              Image.asset(Assets.icon, width: 36),
            ],
          ),
          SizedBox(height: 4),
          SizedBox(
            width: 120,
            child: Divider(
              height: 0,
              thickness: .4,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {},
            child: Text('点击下载'),
          ),
        ],
      ),
    );
  }
}
