// // path: lib/providers/filter_provider.dart
//
// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
//
// import '../api_manager/dio_client.dart';
//
// class FilterProvider with ChangeNotifier {
//   final DioClient _dioClient = DioClient();
//
//
//   Future<List<dynamic>> filterEvents(Map<String, String> queryParams) async {
//     try {
//       String queryString = Uri(queryParameters: queryParams).query;
//       final response = await _dioClient.get('https://buildd-majlis-nearby-backend.vercel.appa/api/events/filter?$queryString');
//
//       if (response.statusCode == 200) {
//         return response.data as List<dynamic>;
//       } else {
//         throw Exception('Failed to load events');
//       }
//     } catch (e) {
//       throw Exception('Error occurred: $e');
//     }
//   }
// }
//
