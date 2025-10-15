import 'package:christian_dating_app/features/message/data/model/chat_user_model.dart';
import 'package:christian_dating_app/features/message/data/model/scripture_model.dart';
import 'package:dartz/dartz.dart';

import '../../../core/network/failure.dart';
import '../data/model/message_model.dart';

abstract class MessageRepository {
  Future<Either<Failure, List<InboxModel>>>  retrieveInboxes();
  Future<Either<Failure, MessageModel>>  retrieveMessages(String inboxID);
  Future<Either<Failure, List<ScriptureModel>>>  getScripture(String key);
  Future<Either<Failure, String>>  blockChat(int chatID);
}