import 'dart:convert';
import 'package:adunikbooklist/core/util/networks.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import '../../../core/error/exceptions.dart';
import '../../domains/model/pageination/PageModel.dart';
import '../../domains/model/pageination/Results.dart';


abstract class RemoteDataSource {
 const RemoteDataSource();
  Future<PageModel> fetchAllData(String? nextUrl);
}

class RemoteDataSourceImpl implements RemoteDataSource {
  RemoteDataSourceImpl(this._client);

  final http.Client _client;


  /// Pagination-ready fetch
  Future<PageModel> fetchAllData(String? nextUrl) async {
    try {
      final String url =
          nextUrl ?? '${NetworkConstants.baseUrl}${NetworkConstants.getProduct_Pagination}';

      final uri = Uri.parse(url);
      final response =
      await _client.get(uri).timeout(const Duration(seconds: 60));

      if (response.statusCode != 200) {
        throw ServerException(
          message: "Server Error",
          statusCode: response.statusCode,
        );
      }

      final payload = jsonDecode(response.body) as Map<String, dynamic>;

      // Convert to model and return
      return PageModel.fromJson(payload);

    } catch (e) {
      throw ServerException(message: e.toString(), statusCode: 500);
    }
  }

}
