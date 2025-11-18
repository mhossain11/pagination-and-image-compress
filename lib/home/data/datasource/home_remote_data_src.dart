
import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;

import '../../../core/error/error_reponse.dart';
import '../../../core/error/exceptions.dart';
import '../../../core/util/enums/typedefs.dart';
import '../../../core/util/networks.dart';
import '../../domains/model/DataModel.dart';

abstract class HomeRemoteDataSrc{
 const HomeRemoteDataSrc();
  Future<List<DataModel>> getAllData();
}


class HomeRemoteDataSrcImpl implements HomeRemoteDataSrc{
    HomeRemoteDataSrcImpl(this._client);

  final http.Client _client;


   List<DataModel>? _dataCache;

  @override
  Future<List<DataModel>> getAllData() async{
    try{
      if (_dataCache != null) {
        print("📦 Data Cached Loaded");
        return _dataCache!;
      }

      final uri = Uri.parse('${NetworkConstants.baseUrl}${NetworkConstants.getProduct_Pagination}');
      final response =await _client.get(
        uri,
        headers: NetworkConstants.headers,
      ).timeout(Duration(seconds: 20));

      final payload = jsonDecode(response.body);
      if(response.statusCode != 200){
        payload as Map<String,dynamic>;
        final errorResponse = ErrorResponse.fromMap(payload);
        throw ServerException(message: errorResponse.errorMessage,
            statusCode: response.statusCode);
      }
      payload as List<dynamic>;
      _dataCache = payload.cast<DataMap>().map((category)=>
          DataModel.fromJson(category)).toList();
      return _dataCache!;
    }on ServerException {
      rethrow;

    }catch (e,s){
      debugPrint(e.toString());
      debugPrintStack(stackTrace: s);
      throw ServerException(message: e.toString(), statusCode: 500);
    }
  }

}