import 'package:christian_dating_app/features/message/data/model/chat_user_model.dart';
import 'package:dartz/dartz.dart';

import '../../../core/network/failure.dart';

abstract class MessageRepository {
  Future<Either<Failure, List<InboxModel>>>  retrieveInboxes();


}