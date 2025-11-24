import 'dart:ui';

import 'package:device_frame/device_frame.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:cow/widgets/player.dart';

import 'controller.dart';

class HomeDesktopPage extends StatelessWidget {
  HomeDesktopPage({Key? key}) : super(key: key);

  final _controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: bodyView(),
    );
  }

  Widget bodyView() {
    return Stack(
      children: [
        backgroundView(),
        Column(
          children: [
            SizedBox(height: Get.width > 600 ? 48 : 16),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: headerView(),
            ),
            SizedBox(height: 8.h),
            mainView(),
            SizedBox(height: 8.h),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: footerView(),
            ),
            SizedBox(height: 16),
          ],
        ),
      ],
    );
  }

  Widget mainView() {
    return Expanded(
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (Get.width > 600)
              DeviceFrame(
                device: Devices.ios.iPhone13,
                screen: SizedBox.expand(
                  child: FittedBox(
                    fit: BoxFit.cover,
                    child: PlayerView(url: '/test.mp4'),
                  ),
                ),
              ),
            if (Get.width > 600) SizedBox(width: 8.w),
            Column(
              crossAxisAlignment: Get.width > 600
                  ? CrossAxisAlignment.start
                  : CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '想变美',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: Get.width > 600 ? 12.sp : 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  '就来樱桃部落吧',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: Get.width > 600 ? 8.sp : 24,
                  ),
                ),
                SizedBox(height: 40),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconBtn(
                      asset: 'assets/icons/mobile.png',
                      label: '移动端',
                      onClick: _controller.clickMobile,
                    ),
                    if (Get.width > 600) SizedBox(width: 16),
                    if (Get.width > 600)
                      IconBtn(
                        asset: 'assets/icons/desktop.png',
                        label: '桌面端',
                        onClick: _controller.clickDesktop,
                      ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget headerView() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '樱桃部落',
          style: TextStyle(
            color: Colors.white,
            fontSize: Get.width > 600 ? 32 : 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        Spacer(),
        ButtonBar(
          children: [
            TextButton(
              onPressed: _controller.lookUserProtocol,
              child: Text('用户协议'),
            ),
            TextButton(
              onPressed: _controller.lookPrivacyProtocol,
              child: Text('隐私协议'),
            ),
          ],
        ),
      ],
    );
  }

  Widget footerView() {
    final textStyle = TextStyle(color: Colors.grey, fontSize: Get.width > 600 ? 14 : 12);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: () => launch('https://beian.miit.gov.cn'),
          child: Text(
            '蜀ICP备2022001316号-1 | Copyright © 2022 测试服',
            // '蜀ICP备 00000000号 Copyright © 2021-2022 XXXXXX有限公司 | 地址：XXXXXXXX | 电话：028-00000000',
            style: textStyle,
          ),
        ),
        // Text(
        //   '违法不良信息举报电话: (027) 8700 3878',
        //   style: textStyle,
        // ),
      ],
    );
  }

  Widget backgroundView() {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 32, sigmaY: 32),
      child: Opacity(
        opacity: .2,
        child: SizedBox.expand(
          child: FittedBox(
            fit: BoxFit.cover,
            child: PlayerView(url: '/back.mp4'),
          ),
        ),
      ),
    );
  }
}

class IconBtn extends StatelessWidget {
  const IconBtn({
    Key? key,
    required this.asset,
    required this.label,
    required this.onClick,
  }) : super(key: key);

  final String asset;
  final String label;
  final VoidCallback onClick;

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 16,
        ),
        primary: Colors.black,
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(32),
        ),
      ),
      onPressed: onClick,
      icon: Image.asset(
        asset,
        width: 20,
      ),
      label: Text(
        label,
        style: TextStyle(fontSize: 12),
      ),
    );
  }
}
