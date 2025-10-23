import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';
import 'package:christian_dating_app/features/auth/data/model/change_password_dto.dart';
import 'package:christian_dating_app/features/auth/data/model/login_response.dart';
import 'package:christian_dating_app/features/auth/data/model/user_model.dart';
import 'package:christian_dating_app/features/message/socket_service.dart';
import 'package:christian_dating_app/service_locator.dart';
import 'package:flutter/cupertino.dart';
import '../../data/model/block_list_model.dart';
import '../../data/model/complete_profile_model.dart';
import '../../data/model/sign_up_request_dto.dart';
import '../../data/model/site_model.dart';
import '../../data/model/use_model_dto.dart';
import '../../domain/repository/auth_repository.dart';

class AuthProvider extends ChangeNotifier {
  final AuthRepository authRepository;
  final SocketService socketService;

  AuthProvider({required this.authRepository,required this.socketService});

  bool _signUpLoading = false;

  bool get signUpLoading => _signUpLoading;

  String _signUpErrorMessage = '';

  String get signUpErrorMessage => _signUpErrorMessage;

  String _signUpUserId = '';

  String get signUpUserId => _signUpUserId;

  Future<void> signUp(SignUpDto signUpDto) async {
    _signUpLoading = true;
    notifyListeners();

    final result = await authRepository.signUp(signUpDto);

    result.fold(
      (failure) {
        _signUpLoading = false;
        _signUpErrorMessage = failure.message;
        notifyListeners();
      },
      (userId) {
        _signUpLoading = false;
        _signUpUserId = userId;
        notifyListeners();
      },
    );
  }

  void resetSignUpState() {
    _signUpErrorMessage = '';
    notifyListeners();
  }

  File? _capturedImage;

  File? get capturedImage => _capturedImage;

  void setCapturedImage(File image) {
    _capturedImage = image;
    notifyListeners();
  }

  void clearCapturedImage() {
    _capturedImage = null;
    notifyListeners();
  }

  List<File?> _imageList = [null, null, null, null, null, null];

  List<File?> get imageList => _imageList;

  void setImageAt(int index, File image) {
    _imageList[index] = image;
    notifyListeners();
  }

  void clearImageAt(int index) {
    _imageList[index] = null;
    notifyListeners();
  }

  void clearAllImages() {
    _imageList = [null, null, null, null, null, null];
    notifyListeners();
  }

  ProfileData? _profileData;

  ProfileData? get profileData => _profileData;

  void setProfileData(ProfileData data) {
    _profileData = data;
    notifyListeners();
  }

  List<QuestionAndAnswer>? _questionAndAnswer;

  List<QuestionAndAnswer>? get questionAndAnswer => _questionAndAnswer;

  void setQuestionAndAnswer(List<QuestionAndAnswer> questionAndAnswers) {
    _questionAndAnswer = questionAndAnswers;
    notifyListeners();
  }

  bool _completeProfileLoading = false;

  bool get completeProfileLoading => _completeProfileLoading;

  String _completeProfileError = "";

  String get completeProfileError => _completeProfileError;

  String _completeProfileSuccess = "";

  String get completeProfileSuccess => _completeProfileSuccess;

  Future<void> completeProfileMethod() async {
    _completeProfileLoading = true;
    notifyListeners();
    final completeModel = CompleteProfileModel(
      userId: _signUpUserId,
      profileData: _profileData,
      questionAndAnswer: _questionAndAnswer,
      profilePhotos: _imageList.whereType<File>().toList(),
      verificationPhoto: _capturedImage,
    );


    final result = await authRepository.completeProfile(completeModel);
    result.fold(
      (failure) {
        log(failure.message);
        _completeProfileLoading = false;
        _completeProfileError = failure.message;
        notifyListeners();
      },
      (success) {
        _completeProfileLoading = false;
        _completeProfileSuccess = success;
        _profileData = null;
        _capturedImage = null;
        _imageList = [null, null, null, null, null, null];
        notifyListeners();
      },
    );
  }

  void clearCompleteProfileState() {
    _completeProfileError = "";
    _completeProfileSuccess = "";
    notifyListeners();
  }

  bool _signInLoading = false;

  bool get signInLoading => _signInLoading;

  String _signInErrorMessage = "";

  String get signInErrorMessage => _signInErrorMessage;

  LoginResponse? _signInResponse;

  LoginResponse? get signInResponse => _signInResponse;

  Future<void> signIn(String email, String password) async {
    _signInLoading = true;
    notifyListeners();
    final result = await authRepository.signIn(email, password);
    result.fold(
      (failure) {
        _signInLoading = false;
        _signInErrorMessage = failure.message;
        notifyListeners();
      },
      (loginResponse) {
        _signInLoading = false;
        _signInResponse = loginResponse;
        _signUpUserId = _signInResponse!.userId.toString();

        final token =  _signInResponse?.accessToken;
        if (token != null) {
          socketService.connect(token);

        }
        notifyListeners();
      },
    );
  }

  void resetSignInState() {
    _signInErrorMessage = '';
    _signInResponse = null;
    notifyListeners();
  }

  bool _retrieveUserModelLoading = false;

  bool get retrieveUserModelLoading => _retrieveUserModelLoading;

  String _retrieveUserModelError = '';

  String get  retrieveUserModelError => _retrieveUserModelError;

  UserModel? _userModel;

  UserModel? get userModel => _userModel;

  Future<void> retrieveUserProfile() async {
    _retrieveUserModelLoading = true;
    notifyListeners();
    final result = await authRepository.retrieveProfile();
    result.fold(
      (failure) {
        _retrieveUserModelError = failure.message;
        _retrieveUserModelLoading = false;

        notifyListeners();
      },
      (profile) {
        _userModel = profile;
        _retrieveUserModelLoading = false;
        notifyListeners();
      },
    );
  }

  bool _uploadImageLoading = false;

  bool get uploadImageLoading => _uploadImageLoading;

  String _uploadImageErrorMessage = "";

  String get uploadImageErrorMessage => _uploadImageErrorMessage;

  String _uploadImageSuccess = "";

  String get uploadImageSuccess => _uploadImageSuccess;

  Future<void> uploadImage(Uint8List images) async {
    _uploadImageLoading = true;
    notifyListeners();
    final result = await authRepository.uploadProfilePicture(images);

    result.fold(
      (failure) {
        _uploadImageLoading = false;
        _uploadImageErrorMessage = failure.message;
        notifyListeners();
      },
      (message) {
        _uploadImageLoading = false;
        _uploadImageSuccess = message;
        _userModel!.photo = message;
        notifyListeners();
      },
    );
  }

  void resetUploadImageState() {
    _uploadImageErrorMessage = '';
    _uploadImageSuccess = '';
    notifyListeners();
  }

  bool _forgotPasswordLoading = false;

  bool get forgotPasswordLoading => _forgotPasswordLoading;

  String _forgotPasswordErrorMessage = "";

  String get forgotPasswordErrorMessage => _forgotPasswordErrorMessage;

  String _forgotPasswordUserID = "";

  String get forgotPasswordUserID => _forgotPasswordUserID;

  Future<void> forgotPassword(String email) async {
    _forgotPasswordLoading = true;
    notifyListeners();
    final result = await authRepository.forgotPassword(email);
    result.fold(
      (failure) {
        _forgotPasswordLoading = false;
        _forgotPasswordErrorMessage = failure.message;
        notifyListeners();
      },
      (message) {
        _forgotPasswordLoading = false;
        _forgotPasswordUserID = message;
        notifyListeners();
      },
    );
  }

  void resetForgotPasswordState() {
    _forgotPasswordErrorMessage = '';
    _forgotPasswordUserID = '';
    notifyListeners();
  }

  bool _verifyOTPLoading = false;

  bool get verifyOTPLoading => _verifyOTPLoading;

  String _verifyOtpErrorMessage = "";

  String get verifyOtpErrorMessage => _verifyOtpErrorMessage;

  String _verifyOtpSecretKey = "";

  String get verifyOtpSecretKey => _verifyOtpSecretKey;

  Future<void> verifyOtpForgotPassword(String userId, String otpCode) async {
    _verifyOTPLoading = true;
    notifyListeners();

    final result = await authRepository.verifyOtp(userId, otpCode);

    result.fold(
      (failure) {
        _verifyOTPLoading = false;
        _verifyOtpErrorMessage = failure.message;
        notifyListeners();
      },
      (secretKey) {
        _verifyOTPLoading = false;
        _verifyOtpSecretKey = secretKey;
        notifyListeners();
      },
    );
  }

  void resetVerifyOTPState() {
    _verifyOtpErrorMessage = '';
    _verifyOtpSecretKey = '';
    notifyListeners();
  }

  bool _resendOTPLoading = false;

  bool get resendOTPLoading => _resendOTPLoading;

  String _resendOtpErrorMessage = "";

  String get resendOtpErrorMessage => _resendOtpErrorMessage;

  String _resendOtpSuccessMessage = "";

  String get resendOtpSuccessMessage => _resendOtpSuccessMessage;

  Future<void> resendOTP(String userId) async {
    _resendOTPLoading = true;
    notifyListeners();

    final result = await authRepository.resendOTP(userId);

    result.fold(
      (failure) {
        _resendOTPLoading = false;
        _resendOtpErrorMessage = failure.message;
        notifyListeners();
      },
      (message) {
        _resendOTPLoading = false;
        _resendOtpSuccessMessage = message;
        notifyListeners();
      },
    );
  }

  void resetResendOTPState() {
    _resendOtpErrorMessage = '';
    _resendOtpSuccessMessage = '';
    notifyListeners();
  }

  bool _resetPasswordLoading = false;

  bool get resetPasswordLoading => _resetPasswordLoading;
  String _resetPasswordErrorMessage = "";

  String get resetPasswordErrorMessage => _resetPasswordErrorMessage;
  String _resetPasswordSuccessMessage = "";

  String get resetPasswordSuccessMessage => _resetPasswordSuccessMessage;

  Future<void> resetPassword(String newPassword) async {
    _resetPasswordLoading = true;
    notifyListeners();
    final result = await authRepository.resetPassword(
      _forgotPasswordUserID,
      _verifyOtpSecretKey,
      newPassword,
    );
    result.fold(
      (failure) {
        _resetPasswordLoading = false;
        _resetPasswordErrorMessage = failure.message;
        notifyListeners();
      },
      (message) {
        _resetPasswordLoading = false;
        _resetPasswordSuccessMessage = message;
        notifyListeners();
      },
    );
  }

  void resetResetPasswordState() {
    _resetPasswordErrorMessage = '';
    _resetPasswordSuccessMessage = '';
    notifyListeners();
  }

  void resetResetPasswordSuccessState() {
    _resetPasswordErrorMessage = '';
    _resetPasswordSuccessMessage = '';
    _verifyOtpSecretKey = "";
    _forgotPasswordUserID = "";
    notifyListeners();
  }

  bool _settingsToggleLoading = false;
  bool get settingsToggleLoading => _settingsToggleLoading;

  String _settingsToggleErrorMessage = "";
  String get settingsToggleErrorMessage => _settingsToggleErrorMessage;


  Future<bool> settingsToggleUpdate(String settingKey, bool newValue) async {
    _settingsToggleLoading = true;
    notifyListeners();
    final result = await authRepository.settingsToggleUpdate(settingKey, newValue,);
    return result.fold(
      (failure) {
        _settingsToggleLoading = false;
        _settingsToggleErrorMessage = failure.message;
        notifyListeners();
        return !newValue;
      },
      (success) {
        _settingsToggleLoading = false;

        if (settingKey == "notification_on_new_match") {
          _userModel!.notificationOnNewMatch = newValue;
        } else if (settingKey == "notification_on_new_message") {
          _userModel!.notificationOnNewMessage = newValue;
        } else if (settingKey == "notification_on_new_prayer") {
          _userModel!.notificationOnNewPrayer = newValue;
        } else if (settingKey == "show_age") {
          _userModel!.showAge = newValue;
        } else if (settingKey == "show_location") {
          _userModel!.showLocation = newValue;
        } else if (settingKey == "show_online_status") {
          _userModel!.showOnlineStatus = newValue;
        }else if (settingKey == "date_ready_mode") {
          _userModel!.dateReadyMode = newValue;
        }

        notifyListeners();
        return newValue;
      },
    );
  }

  void resetSettingsToggleState() {
    _settingsToggleErrorMessage = '';
    notifyListeners();
  }

  bool _changePasswordLoading = false;
  bool get changePasswordLoading => _changePasswordLoading;
  String _changePasswordErrorMessage = "";
  String get changePasswordErrorMessage => _changePasswordErrorMessage;
  String _changePasswordSuccessMessage = "";
  String get changePasswordSuccessMessage => _changePasswordSuccessMessage;

  Future<void> changePassword(ChangePasswordDto changePasswordDto) async {
    _changePasswordLoading = true;
    notifyListeners();
    final result = await authRepository.changePassword(changePasswordDto);
    result.fold(
      (failure) {
        _changePasswordLoading = false;
        _changePasswordErrorMessage = failure.message;
        notifyListeners();
      },
      (message) {
        _changePasswordLoading = false;
        _changePasswordSuccessMessage = message;
        notifyListeners();
      },
    );
  }

  void resetChangePasswordState() {
    _changePasswordErrorMessage = '';
    _changePasswordSuccessMessage = '';
    notifyListeners();
  }



  bool _logOutLoading = false;
  bool get logOutLoading => _logOutLoading;
  String _logOutErrorMessage = "";
  String get logOutErrorMessage => _logOutErrorMessage;

  Future<bool> logOut() async {
    _logOutLoading = true;
    notifyListeners();
    final result = await authRepository.logOut();
    return result.fold(
      (failure) {
        _logOutLoading = false;
        _logOutErrorMessage = failure.message;
        notifyListeners();
        return false;
      },
      (success) {
        _logOutLoading = false;
        socketService.disconnect();
        notifyListeners();
        return true;
      },
    );
  }


  void resetLogOutState() {
    _logOutErrorMessage = '';
    notifyListeners();
  }


  bool _blockListLoading = false;
  bool get blockListLoading => _blockListLoading;
  String _blockListErrorMessage = "";
  String get blockListErrorMessage => _blockListErrorMessage;
  List<BlockListResponse> _blockList = [];
  List<BlockListResponse> get blockList => _blockList;



  Future<void> getBlockList() async {
    _blockListLoading = true;
    _blockListErrorMessage="";
    _blockList=[];
    notifyListeners();
    final result = await authRepository.getBlockList();
    result.fold(
      (failure) {
        _blockListLoading = false;
        _blockListErrorMessage = failure.message;
        notifyListeners();
      },
      (blockListResponse) {
        _blockListLoading = false;
        _blockList = blockListResponse;
        notifyListeners();
      },
    );
  }


  bool _unblockLoading = false;
  bool get unblockLoading => _unblockLoading;
  String _unblockErrorMessage = "";
  String get unblockErrorMessage => _unblockErrorMessage;
  String _unblockSuccessMessage = "";
  String get unblockSuccessMessage => _unblockSuccessMessage;




  Future<void> unblockUser(int blockedUserId) async {
    _unblockLoading = true;
    _unblockErrorMessage = "";
    _unblockSuccessMessage = "";
    notifyListeners();
    final result = await authRepository.unblockById(blockedUserId);
    result.fold(
      (failure) {
        _unblockLoading = false;
        _unblockErrorMessage = failure.message;
        notifyListeners();
      },
      (message) {
        _unblockLoading = false;
        _unblockSuccessMessage = message;
       _blockList.removeWhere((element) => element.id == blockedUserId);
        notifyListeners();
      },
    );
  }



  bool _siteSettingsLoading = false;
  bool get siteSettingsLoading => _siteSettingsLoading;
  String _siteSettingsErrorMessage = "";
  String get siteSettingsErrorMessage => _siteSettingsErrorMessage;
  SiteResponse? _siteResponse;
  SiteResponse? get siteResponse => _siteResponse;

  Future<void> getSiteSettings() async {
    _siteSettingsLoading = true;
    _siteSettingsErrorMessage="";
    _siteResponse=null;
    notifyListeners();
    final result = await authRepository.getSiteSettings();
    result.fold(
          (failure) {
        _siteSettingsLoading = false;
        _siteSettingsErrorMessage = failure.message;
        notifyListeners();
      },
          (siteResponse) {
        _siteSettingsLoading = false;
        _siteResponse = siteResponse;
        notifyListeners();
      },
    );
  }


  bool _updateProfileLoading = false;
  bool get updateProfileLoading => _updateProfileLoading;
  String _updateProfileErrorMessage = "";
  String get updateProfileErrorMessage => _updateProfileErrorMessage;
  String _updateProfileSuccessMessage = "";
  String get updateProfileSuccessMessage => _updateProfileSuccessMessage;
  Future<void> updateUserProfile( UserProfileDto userProfileDto) async {
    _updateProfileLoading = true;
    _updateProfileErrorMessage = "";
    _updateProfileSuccessMessage = "";
    notifyListeners();
    final result = await authRepository.updateUserProfile(userProfileDto);
    result.fold(
          (failure) {
        _updateProfileLoading = false;
        _updateProfileErrorMessage = failure.message;
        notifyListeners();
      },
          (message) {
        _updateProfileLoading = false;
        _updateProfileSuccessMessage = message;
        retrieveUserProfile();
        notifyListeners();
      },
    );
  }



  bool _submitReportLoading = false;
  bool get SubmitReportLoading => _submitReportLoading;
  String _submitReportErrorMessage = "";
  String get SubmitReportErrorMessage => _submitReportErrorMessage;
  String _submitReportSuccessMessage = "";
  String get SubmitReportSuccessMessage => _submitReportSuccessMessage;



  Future<void> submitReport(List<File> images , String reason) async {
    _submitReportLoading = true;
    _submitReportErrorMessage = "";
    _submitReportSuccessMessage = "";
    notifyListeners();
    final result = await authRepository.submitReport(images,reason);
    result.fold(
          (failure) {
        _submitReportLoading = false;
        _submitReportErrorMessage = failure.message;
        notifyListeners();
      },
          (message) {
        _submitReportLoading = false;
        _submitReportSuccessMessage = message;
        notifyListeners();
      },
    );
  }






}
