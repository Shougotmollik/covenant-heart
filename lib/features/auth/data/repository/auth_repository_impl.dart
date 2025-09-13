
import 'package:dartz/dartz.dart';
import 'package:dio_refresh/dio_refresh.dart';
import '../../../../core/app/app_prefs.dart';
import '../../../../core/network/api_service.dart';
import '../../../../core/network/error_handle.dart';
import '../../../../core/network/failure.dart';
import '../../domain/repository/auth_repository.dart';
import '../model/sign_up_request_dto.dart';



class AuthRepositoryImpl implements AuthRepository {
  final ApiService _apiService;
  final TokenManager tokenManager;
  final AppPreferences appPreferences;

  AuthRepositoryImpl(this._apiService, this.tokenManager ,this.appPreferences);

  @override
  Future<Either<Failure, String>> signUp(SignUpDto signUpDto,) async {
    try {
      final response = await _apiService.post(
        endPoint: "auth/sign-up/",
        data: signUpDto.toJson(),
        requiresToken: false,
      );
      if (response.statusCode == 201) {
        return Right(response.data['user_id'].toString());
      } else if (response.statusCode == 400) {
        return Left(Failure(response.statusCode!, "Account already exists"));
      } else {
        return Left(Failure(response.statusCode!, response.data["message"]));
      }
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }
  }



}
