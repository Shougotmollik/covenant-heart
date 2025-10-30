import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';
import 'package:christian_dating_app/features/auth/data/model/change_password_dto.dart';
import 'package:christian_dating_app/features/auth/data/model/complete_profile_model.dart';
import 'package:christian_dating_app/features/auth/data/model/login_response.dart';
import 'package:christian_dating_app/features/auth/data/model/site_model.dart';
import 'package:christian_dating_app/features/auth/data/model/user_model.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:dio_refresh/dio_refresh.dart';
import '../../../../core/app/app_prefs.dart';
import '../../../../core/network/api_service.dart';
import '../../../../core/network/error_handle.dart';
import '../../../../core/network/failure.dart';
import '../../domain/repository/auth_repository.dart';
import '../model/block_list_model.dart';
import '../model/sign_up_request_dto.dart';
import '../model/use_model_dto.dart';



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

  @override
  Future<Either<Failure, String>> completeProfile(CompleteProfileModel completeProfileModel) async{

    try {
      final response = await _apiService.submitCompleteProfile(
        endPoint: "user/profile/complete/",
       profile: completeProfileModel,
        requiresToken: false,
      );
      if (response.statusCode == 201) {
        return Right("Successfully uploaded, Please login again");
      }else{
        return Left(Failure(response.statusCode!, response.data["message"]));
      }
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, LoginResponse>> signIn(String email, String password) async{
    try {
      final response = await _apiService.post(
        endPoint: "auth/sign-in/",
        data: {
          "email_address": email,
          "password": password,
        },
        requiresToken: false,

        options: Options(
          validateStatus: (status) {
            return status! < 500;
          },
        ),
      );
      if (response.statusCode == 200) {
        final loginResponse = LoginResponse.fromJson(response.data);

          appPreferences.saveCredentials(
            accessToken: loginResponse.accessToken,
            refreshToken: loginResponse.refreshToken,
          );
        tokenManager.setToken(
          TokenStore(
            accessToken: loginResponse.accessToken,
            refreshToken: loginResponse.refreshToken,
          ),
        );
        return Right(loginResponse);
      } else if (response.statusCode == 401) {
        return Left(Failure(response.statusCode!, response.data["message"]));
      }else{
        return Left(Failure(response.statusCode!, "Something went wrong"));
      }
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }

  }

  @override
  Future<Either<Failure, UserModel>> retrieveProfile()async {
    try{
      final response = await _apiService.get(
        endPoint: "user/retrieve-profile/",
        requiresToken: true,
      );
      if (response.statusCode == 200) {
        final userProfileModel = UserModel.fromJson(response.data);
        return Right(userProfileModel);
      } else {
        return Left(Failure(response.statusCode!, response.data["message"]));
      }
    }catch(error){
      log("retrieve profile${error.toString()}");
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, String>> uploadProfilePicture(Uint8List image) async{



    try {
      final response = await _apiService.uploadSingleImage(
          endPoint: "user/upload-profile-photo/",
          imageByte:image,
          requiresToken: true,
          fieldName: 'image'
      );
      if (response.statusCode == 201) {
        return Right(response.data["image"]);
      } else {
        return Left(Failure(response.statusCode!, response.data["image"]));
      }
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, String>> forgotPassword(String email) async{
    try {
      final response = await _apiService.post(
        endPoint: "auth/forgot-password/",
        requiresToken: false,
        data: {
          "email_address": email,
        },
      );
      if (response.statusCode == 200) {
        return Right(response.data["user_id"].toString());
      } else {
        return Left(Failure(response.statusCode!, response.data["message"]));
      }
    } catch (error) {
      log(error.toString());
      return Left(ErrorHandler.handle(error).failure);
    }

  }

  @override
  Future<Either<Failure, String>> verifyOtp(String userId, String otpCode)async {

    try {
      final response = await _apiService.post(
        endPoint: "auth/verify-reset-code/",
        data: {"user_id": userId, "verification_code": otpCode},
        requiresToken: false,
      );

      if (response.statusCode == 200) {
        return Right(response.data["secret_key"]);
      } else {
        return Left(Failure(response.statusCode!, response.data["message"]));
      }
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, String>> resendOTP(String userId) async {
    try {
      final response = await _apiService.post(
        endPoint: "auth/resend-verification-code/",
        data: {"user_id": userId},
        requiresToken: false,
      );

      if (response.statusCode == 204) {
        return Right("OTP sent successfully");
      } else {
        return Left(Failure(response.statusCode!, response.data["message"]));
      }
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, String>> resetPassword(String userID, String secretKey, String newPassword) async{


    try {
      final response = await _apiService.post(
        endPoint: "auth/reset-password/",
        requiresToken: false,
        data: {
          "user_id": userID,
          "secret_key": secretKey,
          "new_password": newPassword,
        },
      );
      if (response.statusCode == 204) {
        return Right("Password reset successfully");
      } else {
        return Left(Failure(response.statusCode!, response.data["message"]));
      }
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, bool>> settingsToggleUpdate(String settingKey, bool newValue) async{

    try {
      final response = await _apiService.post(
        endPoint: "user/update-settings/",
        requiresToken: true,
        data: {
          settingKey: newValue,
        },
      );
      if (response.statusCode == 201) {
        return Right(true);
      } else {
        return Left(Failure(response.statusCode!, response.data["message"]));
      }
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }

  }

  @override
  Future<Either<Failure, String>> changePassword(ChangePasswordDto changePasswordDto) async{

    try {
      final response = await _apiService.post(
        endPoint: "auth/change-password/",
        requiresToken: true,
        data: changePasswordDto.toJson(),
      );
      if (response.statusCode == 200) {
        return Right(response.data["message"]);
      } else {
        return Left(Failure(response.statusCode!, response.data["message"]));
      }
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }

  }

  @override
  Future<Either<Failure, bool>> logOut() async{
    try {
      await appPreferences.clearCredentials();
      return Right(true);
    } catch (error) {
      log(error.toString());
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, List<BlockListResponse>>> getBlockList() async{
    try{
      final response = await _apiService.get(
        endPoint: "chat/blocklist/",
        requiresToken: true,
      );
      if (response.statusCode == 200) {
        final List<BlockListResponse> blockList = (response.data as List).map((e) => BlockListResponse.fromJson(e)).toList();

        return Right(blockList);
      } else {
        return Left(Failure(response.statusCode!, response.data["message"]));
      }
    }catch(error){
      log(error.toString());
      return Left(ErrorHandler.handle(error).failure);
    }

  }

  @override
  Future<Either<Failure, String>> unblockById(int id) async{

    try{
      final response = await _apiService.delete(
        endPoint: "chat/unblock/$id/",
        requiresToken: true,
      );
      if (response.statusCode == 204) {
        return Right("User unblocked successfully");
      } else {
        return Left(Failure(response.statusCode!, response.data["message"]));
      }
    }catch(error){
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, SiteResponse>> getSiteSettings() async{

    try{
      final response = await _apiService.get(
        endPoint: "site/terms-and-conditions/",
        requiresToken: false,
      );
      if (response.statusCode == 200) {
        final siteResponse = SiteResponse.fromJson(response.data);
        return Right(siteResponse);
      } else {
        return Left(Failure(response.statusCode!, response.data["message"]));
      }
    }catch(error){
      return Left(ErrorHandler.handle(error).failure);
    }

  }

  @override
  Future<Either<Failure, String>> updateUserProfile(UserProfileDto userProfileDto)async {

    try{
      final response = await _apiService.post(
        endPoint: "user/update-profile/",
        requiresToken: true,
        data: userProfileDto.toJson(),

      );
      if (response.statusCode == 200) {
        return Right("Profile updated successfully");
      } else {
        return Left(Failure(response.statusCode!, response.data["message"]));
      }
    }catch(error){
      log(error.toString());
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, String>> submitReport(List<File> images, String reason) async{

    try {
      final response = await _apiService.uploadMultipleImages(
        endPoint: "site/submit-report/",
       fieldName:  "attachments",
        imageFile:  images,
        additionalData: {
          "description": reason,
        },
        requiresToken: true,
      );
      if (response.statusCode == 201) {
        return Right("Report submitted successfully");
      } else {
        return Left(Failure(response.statusCode!, response.data["message"]));
      }
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }


  }























}
