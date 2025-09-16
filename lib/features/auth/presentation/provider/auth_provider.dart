import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/cupertino.dart';
import '../../data/model/sign_up_request_dto.dart';
import '../../domain/repository/auth_repository.dart';

class AuthProvider extends ChangeNotifier {
  final AuthRepository authRepository;

  AuthProvider({required this.authRepository});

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
















}
