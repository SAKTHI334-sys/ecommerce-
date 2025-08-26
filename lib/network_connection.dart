import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:connectivity_plus/connectivity_plus.dart';

class ApiService {
  Future<bool> hasInternet() async {
    var connectivityResult = await Connectivity().checkConnectivity();
    return connectivityResult != ConnectivityResult.none;
  }

  Future<dynamic> fetchDataWithRetry(String url) async {
    if (!await hasInternet()) {
      throw Exception("No Internet Connection");
    }

    int retryCount = 0;
    const int maxRetry = 3;

    while (retryCount < maxRetry) {
      try {
        final response = await http.get(Uri.parse(url));

        if (response.statusCode == 200) {
          return json.decode(response.body);
        } else {
          throw Exception("Server Error: ${response.statusCode}");
        }
      } catch (e) {
        retryCount++;
        if (retryCount >= maxRetry) {
          throw Exception("Failed after $maxRetry retries: $e");
        }
        await Future.delayed(const Duration(seconds: 2));
      }
    }
  }
}
