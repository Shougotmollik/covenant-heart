import '../../../../core/network/failure.dart';
import '../../data/model/sign_up_request_dto.dart';
import 'package:dartz/dartz.dart';

abstract class AuthRepository{
  Future<Either<Failure, String>>  signUp(SignUpDto signUpDto);

}