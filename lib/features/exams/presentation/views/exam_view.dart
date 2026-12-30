import 'exam_details_args.dart';

import 'dart:developer';

import 'package:exam_app/config/di/di.dart';
import 'package:exam_app/core/constants/app_constants.dart';
import 'package:exam_app/features/exams/presentation/cubit/questions/exam_events.dart';
import 'package:exam_app/features/exams/presentation/cubit/questions/exam_state.dart';
import 'package:exam_app/features/exams/presentation/cubit/questions/exam_viewmodel.dart';
import 'package:exam_app/features/exams/presentation/widgets/back_and_next_button.dart';
import 'package:exam_app/features/exams/presentation/widgets/exam_question_content.dart';
import 'package:exam_app/features/exams/presentation/widgets/exam_question_progress.dart';
import 'package:exam_app/features/exams/presentation/widgets/exam_timer.dart';
import 'package:exam_app/features/exams/presentation/widgets/time_out_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ExamView extends StatefulWidget {
  const ExamView({super.key, required this.examId, this.details});
  final String examId;
  final ExamDetailsArgs? details;

  @override
  State<ExamView> createState() => _ExamViewState();
}

class _ExamViewState extends State<ExamView> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _showOnDialogTimeFinished(BuildContext context) {
    final viewmodel = context.read<ExamViewmodel>();

    if (viewmodel.state.isSubmitted) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return TimeOutDialog(
          onViewScore: () {
            Navigator.pop(dialogContext);
            viewmodel.onEvent(GoToScoreEvent());
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ExamViewmodel>(
      create: (context) => getIt<ExamViewmodel>()
        //'69d980117c82914570305dd5' test id
        ..onEvent(GetQuestionsEvent(widget.examId)),
      child: BlocListener<ExamViewmodel, ExamState>(
        listener: (context, state) {
          if (state.scoreRequest != null) {
            context.go(
              AppConstants.scorePath,
              extra: (
                request: state.scoreRequest!,
                examId: widget.examId,
                details: widget.details,
                elapsedSeconds:
                    (state.scoreRequest!.time * 60 - state.remainingSeconds)
                        .clamp(0, state.scoreRequest!.time * 60)
                        .toInt(),
              ),
            );
            return;
          }
          if (state.errorMessage != null) {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.errorMessage!)));
            return;
          }

          _showOnDialogTimeFinished(context);
        },
        listenWhen: (previous, current) =>
            current.errorMessage != null ||
            (current.scoreRequest != null &&
                previous.scoreRequest != current.scoreRequest) ||
            (previous.remainingSeconds > 0 &&
                current.remainingSeconds == 0 &&
                current.scoreRequest == null),

        child: Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => context.pop(),
            ),
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(AppConstants.examTitle),
                SizedBox(width: 12.w),
                BlocBuilder<ExamViewmodel, ExamState>(
                  buildWhen: (previous, current) =>
                      previous.questionState != current.questionState ||
                      previous.remainingSeconds != current.remainingSeconds,
                  builder: (context, state) {
                    final questions = state.questionState.data ?? [];
                    final hasQuestions =
                        (state.questionState.data ?? []).isNotEmpty;
                    if (!hasQuestions) return const SizedBox.shrink();
                    return ExamTimer(
                      totalSeconds: questions.first.examDuration * 60,
                      remainingSeconds: state.remainingSeconds,
                    );
                  },
                ),
              ],
            ),
          ),
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              spacing: 16.h,
              children: [
                BlocBuilder<ExamViewmodel, ExamState>(
                  buildWhen: (previous, current) =>
                      previous.currentQuestionIndex !=
                          current.currentQuestionIndex ||
                      previous.questionState != current.questionState,
                  builder: (context, state) {
                    return ExamQuestionProgress(
                      currentIndex: state.currentQuestionIndex,
                      totalQuestions: state.questionState.data?.length ?? 0,
                    );
                  },
                ),
                // exams
                Expanded(
                  child: BlocConsumer<ExamViewmodel, ExamState>(
                    buildWhen: (previous, current) =>
                        previous.currentQuestionIndex !=
                            current.currentQuestionIndex ||
                        previous.questionState != current.questionState ||
                        previous.selectedAnswers != current.selectedAnswers,
                    listener: (context, state) {
                      if (_pageController.hasClients &&
                          _pageController.page?.round() !=
                              state.currentQuestionIndex) {
                        _pageController.animateToPage(
                          state.currentQuestionIndex,
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      }
                    },
                    builder: (context, state) {
                      if (state.questionState.isLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (state.questionState.errorMessage != null) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(state.questionState.errorMessage!),
                              const SizedBox(height: 16),
                              ElevatedButton(
                                onPressed: () {
                                  context.read<ExamViewmodel>().onEvent(
                                    GetQuestionsEvent(widget.examId),
                                  );
                                },
                                child: const Text('Retry'),
                              ),
                            ],
                          ),
                        );
                      }

                      final questions = state.questionState.data ?? [];
                      log(
                        'UI received: ${questions.length} questions | '
                        'current index: ${state.currentQuestionIndex}',
                      );

                      if (questions.isEmpty) {
                        return const Center(
                          child: Text(AppConstants.noQuestions),
                        );
                      }

                      return ExamQuestionContent(
                        questions: questions,
                        selectedAnswers: state.selectedAnswers,
                        itemCount: questions.length,
                        controller: _pageController,
                        onAnswerTap: (questionIndex, answerIndex) {
                          context.read<ExamViewmodel>().onEvent(
                            SelectAnswerEvent(
                              question: questions[questionIndex],
                              answer:
                                  questions[questionIndex].answers[answerIndex],
                            ),
                          );
                        },
                        onPageChanged: (value) {
                          context.read<ExamViewmodel>().onEvent(
                            ChangeQuestionEvent(value),
                          );
                        },
                      );
                    },
                  ),
                ),

                BlocBuilder<ExamViewmodel, ExamState>(
                  buildWhen: (previous, current) =>
                      previous.currentQuestionIndex !=
                          current.currentQuestionIndex ||
                      previous.questionState != current.questionState,
                  builder: (context, state) {
                    final total = state.questionState.data?.length ?? 0;

                    final isLast =
                        total > 0 && state.currentQuestionIndex == total - 1;
                    return Padding(
                      padding: EdgeInsets.only(bottom: 40.h),
                      child: BackAndNextButton(
                        isLastQuestion: isLast,
                        onBackPressed: () {
                          context.read<ExamViewmodel>().onEvent(
                            BackQuestionEvent(),
                          );
                        },
                        onNextPressed: () {
                          if (isLast) {
                            context.read<ExamViewmodel>().onEvent(
                              GoToScoreEvent(),
                            );
                          } else {
                            context.read<ExamViewmodel>().onEvent(
                              NextQuestionEvent(),
                            );
                          }
                        },
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
