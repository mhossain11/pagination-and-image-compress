

import 'package:adunikbooklist/home/data/datasource/remote_data_src.dart';
import 'package:adunikbooklist/home/domains/model/DataModel.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../core/util/enums/typedefs.dart';
import '../../domains/model/pageination/PageModel.dart';
import '../../domains/repo/home_repo.dart';



class HomeRepoImpl implements HomeRepo{
  HomeRepoImpl(this._RemoteDataSrc);

  //final HomeRemoteDataSrc _homeRemoteDataSrc;
  final RemoteDataSource _RemoteDataSrc;


  @override
  ResultFuture<PageModel> getData(String? nextUrl) async{

    try{
      final result = await _RemoteDataSrc.fetchAllData(nextUrl);
      return Right(result);
    }on ServerException catch(e){
      return Left(ServerFailure.fromException(e));

    }

  }



}