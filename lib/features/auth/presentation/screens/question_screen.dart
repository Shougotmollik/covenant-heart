import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart'; // Added import for Provider
import '../../../../core/constants/app_colors.dart';
import '../../../../routes.dart';
import '../../../../utils.dart' as utils;
import '../../../../widgets/primary_button.dart';
import '../../data/model/pre_date_question_model.dart';
import '../../data/model/complete_profile_model.dart'; // Added import for QuestionAndAnswer
import '../provider/auth_provider.dart';

class QuestionScreen extends StatefulWidget {
  const QuestionScreen({super.key});

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  final _formKey = GlobalKey<FormState>();

  late List<QuestionModel> questions;
  Map<int, TextEditingController> _answerControllers = {};

  @override
  void initState() {
    questions = QuestionModel.questions;
    for (var question in questions) {
      _answerControllers[question.id] = TextEditingController();
    }
    super.initState();
  }

  @override
  void dispose() {
    _answerControllers.forEach((key, controller) => controller.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: 10,
                children: [
                  SvgPicture.asset('assets/icons/logo.svg', width: 0.30.sw),
                  Text(
                    'Pre-Date Questions',
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    'Reflect and prepare for intentional conversations',
                    style: TextStyle(color: Colors.grey, fontSize: 14.sp),
                    textAlign: TextAlign.center,
                  ),
                  ...questions.map((question) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          question.question,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.start,
                        ),
                        TextFormField(
                          controller:
                              _answerControllers[question
                                  .id], // Use dynamic controller
                          decoration: InputDecoration(
                            isDense: true,
                            enabledBorder: OutlineInputBorder(
                              borderSide: const BorderSide(color: Colors.grey),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: const BorderSide(color: Colors.grey),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderSide: const BorderSide(color: Colors.grey),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            border: OutlineInputBorder(
                              borderSide: const BorderSide(color: Colors.grey),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderSide: const BorderSide(color: Colors.red),
                              borderRadius: BorderRadius.circular(10),
                            ),

                            hint: Text("Write here"),
                            hintStyle: TextStyle(color: Colors.grey),
                          ),
                          maxLines: 2,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter answer';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 10.h),
                      ],
                    );
                  }).toList(),
                  PrimaryButton(
                    text: 'Done',
                    onTap: () {
                      if (_formKey.currentState!.validate()) {
                        List<QuestionAndAnswer> questionAnswers = [];
                        for (var question in questions) {
                          final answer = _answerControllers[question.id]?.text;
                          if (answer != null && answer.isNotEmpty) {
                            questionAnswers.add(
                              QuestionAndAnswer(
                                question: question.id.toString(),
                                answer: answer,
                              ),
                            );
                          }
                        }
                        context.read<AuthProvider>().setQuestionAndAnswer(
                          questionAnswers,
                        );
                        context
                            .read<AuthProvider>()
                            .completeProfileMethod()
                            .then((value) {
                              final authProvider = context.read<AuthProvider>();

                              if (authProvider
                                  .completeProfileError
                                  .isNotEmpty) {
                                utils.showCustomToast(
                                  text: authProvider.completeProfileError,
                                  toastType: utils.ToastTypesInfo(
                                    utils.ToastTypes.error,
                                  ),
                                );
                                authProvider.clearCompleteProfileState();
                              } else {
                                utils.showCustomToast(
                                  text: authProvider.completeProfileSuccess,
                                  toastType: utils.ToastTypesInfo(
                                    utils.ToastTypes.success,
                                  ),
                                );
                                context.go(CustomRouts.signIn);
                              }
                            });
                      }
                    },
                    loading: context
                        .watch<AuthProvider>()
                        .completeProfileLoading,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
