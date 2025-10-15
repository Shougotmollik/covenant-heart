import 'package:christian_dating_app/core/network/failure.dart';
import 'package:christian_dating_app/features/message/data/model/chat_user_model.dart';
import 'package:christian_dating_app/features/message/data/model/message_model.dart';
import 'package:christian_dating_app/features/message/data/model/scripture_model.dart';
import 'package:christian_dating_app/features/message/domain/message_repository.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/network/api_service.dart';
import '../../../../core/network/error_handle.dart';

class MessageRepoImpl implements MessageRepository{
  final ApiService apiService;
  MessageRepoImpl( this.apiService);

  @override
  Future<Either<Failure, List<InboxModel>>> retrieveInboxes()async {
    try{
      final response = await apiService.get(
        endPoint: "chat/inbox/",
        requiresToken: true,
      );
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        final inboxes = data.map((e) => InboxModel.fromJson(e)).toList();
        return Right(inboxes);

      } else {
        return Left(Failure(response.statusCode!, response.data["message"]));
      }
    }catch(error){
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, MessageModel>> retrieveMessages( String inboxID)async {
    try{
      final response = await apiService.get(
        endPoint: "chat/messages/$inboxID/",
        requiresToken: true,
      );
      if (response.statusCode == 200) {
        final messages =  MessageModel.fromJson(response.data);
        return Right(messages);

      } else {
        return Left(Failure(response.statusCode!, response.data["message"]));
      }
    }catch(error){
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, List<ScriptureModel>>> getScripture(String key) async{
    try{
      final response = await apiService.get(
        endPoint: "scripture/get-verses/?key=$key",
        requiresToken: false,
      );
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        final scriptures = data.map((e) => ScriptureModel.fromJson(e)).toList();
        return Right(scriptures);
      } else {
        return Left(Failure(response.statusCode!, response.data));
      }
    }catch(error){
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, String>> blockChat(int chatID) async{

    try{
      final response = await apiService.put(
        endPoint: "chat/block/$chatID/",
        requiresToken: true,
      );
      if (response.statusCode == 200) {
        return Right("Blocked Successfully");

      } else {
        return Left(Failure(response.statusCode!, response.data["message"]));
      }
    }catch(error){
      return Left(ErrorHandler.handle(error).failure);
    }


  }





}