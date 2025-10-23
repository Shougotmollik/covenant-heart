import 'dart:io';
import 'dart:typed_data';
import 'package:christian_dating_app/features/auth/data/model/change_password_dto.dart';
import 'package:christian_dating_app/features/auth/data/model/login_response.dart';
import 'package:christian_dating_app/features/auth/data/model/site_model.dart';
import 'package:christian_dating_app/features/auth/data/model/use_model_dto.dart';
import 'package:christian_dating_app/features/auth/data/model/user_model.dart';
import '../../../../core/network/failure.dart';
import '../../data/model/block_list_model.dart';
import '../../data/model/complete_profile_model.dart';
import '../../data/model/sign_up_request_dto.dart';
import 'package:dartz/dartz.dart';

abstract class AuthRepository{
  Future<Either<Failure, String>>signUp(SignUpDto signUpDto);
  Future<Either<Failure, String>>completeProfile(CompleteProfileModel completeProfileModel);
  Future<Either<Failure, LoginResponse>>signIn(String email,String password);
  Future<Either<Failure, UserModel>>retrieveProfile();
  Future<Either<Failure, String>>uploadProfilePicture(Uint8List image);
  Future<Either<Failure, String>>forgotPassword(String email);
  Future<Either<Failure, String>>verifyOtp(String userId, String otpCode);
  Future<Either<Failure, String>>resendOTP(String userId);
  Future<Either<Failure, String>>resetPassword(String userID,String secretKey, String newPassword);
  Future <Either<Failure,bool>>settingsToggleUpdate(String settingKey, bool newValue);
  Future <Either<Failure,String>>changePassword(ChangePasswordDto changePasswordDto);
  Future <Either<Failure,bool>>logOut();
  Future<Either<Failure , List<BlockListResponse>>>getBlockList();
  Future<Either<Failure , String>>unblockById(int id);
  Future<Either<Failure , SiteResponse>>getSiteSettings();
  Future<Either<Failure , String>>updateUserProfile( UserProfileDto userProfileDto);
  Future<Either<Failure, String>> submitReport(List<File> images , String reason);

 }