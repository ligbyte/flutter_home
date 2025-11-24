import 'dart:convert';

import 'package:get/get.dart';
import 'package:get/get_connect/http/src/request/request.dart';

class Net extends GetConnect {
  static Net get to => Get.find();

  @override
  void onInit() {
    super.onInit();

    httpClient.baseUrl = '';
    httpClient.timeout = Duration(seconds: 5);

    httpClient.addRequestModifier(_requestModifier);
  }

  Future<Map<String, dynamic>?> httpPost(String url,
      {Map<String, dynamic>? data}) async {
    final response = await post(url, data ?? {});

    final res = response.bodyString;
    if (res == null) return null;

    try {
      return json.decode(res);
    } catch (e) {
      return null;
    }
  }

  Future<Request> _requestModifier(Request request) async {
    return request;
  }
}
