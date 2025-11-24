import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';

import 'package:cow/net/net.dart';

class MarkdownPage extends StatelessWidget {
  const MarkdownPage({
    Key? key,
    required this.title,
    required this.url,
    this.query,
  }) : super(key: key);

  final String title;
  final String url;
  final Map<String, dynamic>? query;

  Future<String> _http() async {
    final res = await Net.to.get(url, query: query);
    return res.bodyString ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar(context),
      body: bodyView(),
    );
  }

  FutureBuilder<String> bodyView() {
    return FutureBuilder<String>(
      builder: (BuildContext context, AsyncSnapshot snapshot) {
        switch (snapshot.connectionState) {
          case ConnectionState.none:
            return Center(child: Text('加载中'));
          case ConnectionState.waiting:
            return Center(child: Text('加载中'));
          case ConnectionState.done:
            if (snapshot.hasError) {
            return Center(child: Text('出错了'));
            }
            return Markdown(data: snapshot.data);
          default:
            return Text('加载中');
        }
      },
      future: _http(),
    );
  }

  AppBar appBar(BuildContext context) {
    return AppBar(
      leading: IconButton(
        onPressed: () => Navigator.of(context).pop(),
        icon: Icon(Icons.arrow_back_ios_new_rounded),
      ),
      title: Text(title),
      centerTitle: true,
    );
  }
}
