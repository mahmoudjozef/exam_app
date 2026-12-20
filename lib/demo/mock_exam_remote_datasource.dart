import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/features/exams/data/datasources/remote/exam_remote_datasource.dart';
import 'package:exam_app/features/exams/data/models/dto/answer_model.dart';
import 'package:exam_app/features/exams/data/models/dto/check_questions_request.dart';
import 'package:exam_app/features/exams/data/models/dto/exam_model.dart';
import 'package:exam_app/features/exams/data/models/dto/question_model.dart';
import 'package:exam_app/features/exams/data/models/dto/result_question_model.dart';
import 'package:exam_app/features/exams/data/models/dto/subject_model.dart';
import 'package:exam_app/features/exams/data/models/responses/check_questions_response.dart';
import 'package:exam_app/features/exams/data/models/responses/get_all_exams_on_subject_response_model.dart'
    show GetAllExamsOnSubjectResponseModel, Exam;
import 'package:exam_app/features/exams/data/models/responses/questions_response.dart';
import 'package:exam_app/features/exams/data/models/responses/subjects_model.dart'
    show GetAllSubjectsModel, Subject;

// Subject icons are the same URLs the real API returns.
String _iconFor(String subjectId) =>
    _subjects.firstWhere((s) => s.$1 == subjectId).$3;

class MockExamRemoteDatasource implements ExamRemoteDatasource {
  Future<void> _wait() => Future.delayed(const Duration(milliseconds: 400));

  @override
  Future<BaseResponse<GetAllSubjectsModel>> getAllSubjects() async {
    await _wait();
    return SuccessBaseResponse<GetAllSubjectsModel>(
      data: GetAllSubjectsModel(
        message: 'success',
        metadata: null,
        subjects: [
          for (final s in _subjects)
            Subject(
              id: s.$1,
              name: s.$2,
              icon: _iconFor(s.$1),
              createdAt: DateTime(2026, 1, 1),
            ),
        ],
      ),
    );
  }

  @override
  Future<BaseResponse<GetAllExamsOnSubjectResponseModel>> getAllExamsOnSubject(
    String subjectId,
  ) async {
    await _wait();
    return SuccessBaseResponse<GetAllExamsOnSubjectResponseModel>(
      data: GetAllExamsOnSubjectResponseModel(
        message: 'success',
        metadata: null,
        exams: [
          for (final e in _exams.where((e) => e.subjectId == subjectId))
            Exam(
              id: e.id,
              title: e.title,
              duration: e.duration,
              subject: e.subjectId,
              numberOfQuestions: e.questions.length,
              active: true,
              createdAt: DateTime(2026, 1, 1),
            ),
        ],
      ),
    );
  }

  @override
  Future<BaseResponse<QuestionsResponse>> getQuestionsOnExam(
    String examId,
  ) async {
    await _wait();
    final matches = _exams.where((e) => e.id == examId);
    if (matches.isEmpty) {
      return ErrorBaseResponse<QuestionsResponse>.fromErrorMessage(
        'Exam not found',
      );
    }
    final exam = matches.first;
    final subjectName = _subjects.firstWhere((s) => s.$1 == exam.subjectId).$2;

    final examModel = ExamModel(
      id: exam.id,
      title: exam.title,
      duration: exam.duration,
      numberOfQuestions: exam.questions.length,
      active: true,
      createdAt: '2026-01-01T00:00:00.000Z',
    );
    final subjectModel = SubjectModel(
      id: exam.subjectId,
      name: subjectName,
      icon: _iconFor(exam.subjectId),
      createdAt: '2026-01-01T00:00:00.000Z',
    );

    return SuccessBaseResponse<QuestionsResponse>(
      data: QuestionsResponse(
        message: 'success',
        questions: [
          for (final q in exam.questions)
            QuestionModel(
              id: q.id,
              question: q.text,
              answers: [
                for (var i = 0; i < q.answers.length; i++)
                  AnswerModel(answer: q.answers[i], key: 'A${i + 1}'),
              ],
              type: q.correct.contains(',') ? 'multiple_choice' : 'single_choice',
              correct: q.correct,
              subject: subjectModel, // must be non-null (repo filters on it)
              exam: examModel, // exam.duration drives the timer
              createdAt: '2026-01-01T00:00:00.000Z',
            ),
        ],
      ),
    );
  }

  @override
  Future<BaseResponse<CheckQuestionsResponse>> checkQuestionsExam(
    CheckQuestionsRequest request,
  ) async {
    await _wait();
    final bank = {
      for (final e in _exams)
        for (final q in e.questions) q.id: q,
    };

    var correct = 0;
    var wrong = 0;
    final correctList = <ResultQuestionModel>[];
    final wrongList = <ResultQuestionModel>[];

    for (final a in request.answers) {
      final q = bank[a.questionId];
      if (q == null) continue;

      final picked = a.correct.split(',').where((k) => k.isNotEmpty).toSet();
      final expected = q.correct.split(',').toSet();
      final isRight =
          picked.length == expected.length && picked.containsAll(expected);

      final item = ResultQuestionModel(
        id: q.id,
        question: q.text,
        correctAnswer: q.correct,
        inCorrectAnswer: isRight ? null : a.correct,
      );
      if (isRight) {
        correct++;
        correctList.add(item);
      } else {
        wrong++;
        wrongList.add(item);
      }
    }

    final total = correct + wrong;
    final percent = total == 0 ? 0 : (correct * 100 / total).round();

    return SuccessBaseResponse<CheckQuestionsResponse>(
      data: CheckQuestionsResponse(
        message: 'success',
        correct: correct,
        wrong: wrong,
        total: '$percent%',
        wrongQuestions: wrongList,
        correctQuestions: correctList,
      ),
    );
  }
}

// ───────────────────────── Demo data ─────────────────────────

class _DemoQuestion {
  final String id;
  final String text;
  final List<String> answers; // keys are A1, A2, ... by position
  final String correct; // 'A2' or 'A1,A3' (comma => multiple choice)
  const _DemoQuestion({
    required this.id,
    required this.text,
    required this.answers,
    required this.correct,
  });
}

class _DemoExam {
  final String id;
  final String subjectId;
  final String title;
  final int duration; // minutes
  final List<_DemoQuestion> questions;
  const _DemoExam({
    required this.id,
    required this.subjectId,
    required this.title,
    required this.duration,
    required this.questions,
  });
}

_DemoExam _exam(
  String id,
  String subjectId,
  String title,
  int duration,
  List<(String, List<String>, String)> qs,
) {
  return _DemoExam(
    id: id,
    subjectId: subjectId,
    title: title,
    duration: duration,
    questions: [
      for (var i = 0; i < qs.length; i++)
        _DemoQuestion(
          id: '$id-q${i + 1}',
          text: qs[i].$1,
          answers: qs[i].$2,
          correct: qs[i].$3,
        ),
    ],
  );
}

// Same subjects (ids, names, icons) as the real API.
const String _iconBase = 'https://exam.elevateegy.com/uploads/categories';
const List<(String, String, String)> _subjects = [
  ('69d980107c82914570305dbd', 'JavaScript', '$_iconBase/seeder-javascript.png'),
  ('69d980107c82914570305dc0', 'Python', '$_iconBase/seeder-python.png'),
  ('69d980107c82914570305dc3', 'HTML & CSS', '$_iconBase/seeder-html.png'),
  ('69d980117c82914570305dc6', 'Data Struct', '$_iconBase/seeder-dsa.png'),
  ('69d980117c82914570305dc9', 'React.js', '$_iconBase/seeder-react.png'),
  ('69d980117c82914570305dcc', 'Node.js', '$_iconBase/seeder-nodejs.png'),
  ('69d980117c82914570305dcf', 'Databases', '$_iconBase/seeder-database.png'),
  ('69d980117c82914570305dd2', 'Git & DevOp', '$_iconBase/seeder-git.png'),
  (
    '6a568d32d2ea07268fb2d62a',
    'Arabic',
    '$_iconBase/6a568d32d2ea07268fb2d628-Microscope.png',
  ),
];

const _jsId = '69d980107c82914570305dbd';
const _pyId = '69d980107c82914570305dc0';
const _htmlId = '69d980107c82914570305dc3';
const _dsaId = '69d980117c82914570305dc6';
const _reactId = '69d980117c82914570305dc9';
const _nodeId = '69d980117c82914570305dcc';
const _dbId = '69d980117c82914570305dcf';
const _gitId = '69d980117c82914570305dd2';
const _arabicId = '6a568d32d2ea07268fb2d62a';

final List<_DemoExam> _exams = [
  _exam('exam-js-1', _jsId, 'JavaScript Fundamentals', 10, [
    (
      'Which keyword declares a block-scoped variable that can be reassigned?',
      ['var', 'let', 'const', 'static'],
      'A2',
    ),
    (
      'What does typeof null return?',
      ['"null"', '"object"', '"undefined"', '"number"'],
      'A2',
    ),
    (
      'Select ALL falsy values in JavaScript.',
      ['0', '"hello"', 'null', '[]'],
      'A1,A3',
    ),
    (
      'Which method adds an element to the end of an array?',
      ['push()', 'pop()', 'shift()', 'unshift()'],
      'A1',
    ),
    ("What is the result of '5' + 3 ?", ['8', '53', 'NaN', 'Error'], 'A2'),
  ]),
  _exam('exam-js-2', _jsId, 'ES6 Essentials', 10, [
    (
      'Which one is the syntax of an arrow function?',
      ['function => () {}', '() => {}', '=> function() {}', '() -> {}'],
      'A2',
    ),
    (
      'How do you declare an async function?',
      [
        'async function f() {}',
        'function async f() {}',
        'await function f() {}',
        'promise function f() {}',
      ],
      'A1',
    ),
    (
      'Select ALL keywords that declare variables in JavaScript.',
      ['let', 'const', 'var', 'int'],
      'A1,A2,A3',
    ),
    ('What does the spread operator look like?', ['...', '***', '&&', '=>'], 'A1'),
    (
      'What does Array.map() return?',
      ['A new array', 'The original array', 'A single value', 'undefined'],
      'A1',
    ),
  ]),
  _exam('exam-py-1', _pyId, 'Python Basics', 10, [
    (
      'Which function prints output in Python?',
      ['echo()', 'print()', 'console.log()', 'printf()'],
      'A2',
    ),
    ('What is the output of len([1, 2, 3])?', ['2', '3', '4', 'Error'], 'A2'),
    (
      'Select ALL immutable types.',
      ['tuple', 'list', 'str', 'dict'],
      'A1,A3',
    ),
    ('Which keyword defines a function?', ['func', 'define', 'def', 'fn'], 'A3'),
    ('What does 3 ** 2 evaluate to?', ['6', '9', '5', '1'], 'A2'),
  ]),
  _exam('exam-html-1', _htmlId, 'HTML & CSS Basics', 10, [
    (
      'Which tag creates a hyperlink?',
      ['<link>', '<a>', '<href>', '<url>'],
      'A2',
    ),
    (
      'Which CSS property changes the text color?',
      ['font-color', 'text-color', 'color', 'foreground'],
      'A3',
    ),
    (
      'Select ALL block-level elements by default.',
      ['<div>', '<span>', '<p>', '<a>'],
      'A1,A3',
    ),
    (
      'Which CSS layout module is mainly one-dimensional?',
      ['Flexbox', 'Grid', 'Float', 'Table'],
      'A1',
    ),
    (
      'Which tag is the largest heading?',
      ['<h6>', '<h1>', '<head>', '<title>'],
      'A2',
    ),
  ]),
  _exam('exam-dsa-1', _dsaId, 'Data Structures Basics', 10, [
    (
      'Which data structure works as LIFO?',
      ['Queue', 'Stack', 'Array', 'Graph'],
      'A2',
    ),
    (
      'What is the time complexity of binary search?',
      ['O(n)', 'O(log n)', 'O(n²)', 'O(1)'],
      'A2',
    ),
    (
      'Select ALL linear data structures.',
      ['Array', 'Linked list', 'Tree', 'Graph'],
      'A1,A2',
    ),
    (
      'Which data structure works as FIFO?',
      ['Stack', 'Queue', 'Tree', 'Heap'],
      'A2',
    ),
    (
      'What is the time complexity of reading an array element by index?',
      ['O(1)', 'O(n)', 'O(log n)', 'O(n²)'],
      'A1',
    ),
  ]),
  _exam('exam-react-1', _reactId, 'React Fundamentals', 10, [
    (
      'Which hook manages state in a function component?',
      ['useEffect', 'useState', 'useRef', 'useMemo'],
      'A2',
    ),
    (
      'What is JSX?',
      [
        'A CSS preprocessor',
        'A syntax extension for JavaScript',
        'A database query language',
        'A build tool',
      ],
      'A2',
    ),
    (
      'Select ALL valid React hooks.',
      ['useState', 'useEffect', 'useClass', 'useContext'],
      'A1,A2,A4',
    ),
    (
      'How do you pass data from a parent to a child component?',
      ['State', 'Props', 'Refs', 'Reducers'],
      'A2',
    ),
    (
      'Which attribute helps React identify list items?',
      ['id', 'key', 'index', 'name'],
      'A2',
    ),
  ]),
  _exam('exam-node-1', _nodeId, 'Node.js Basics', 10, [
    (
      'Which function loads a CommonJS module?',
      ['import()', 'require()', 'load()', 'include()'],
      'A2',
    ),
    (
      'Which command installs a package with npm?',
      ['npm get', 'npm install', 'npm add-package', 'npm download'],
      'A2',
    ),
    (
      'Select ALL core Node.js modules.',
      ['fs', 'http', 'express', 'path'],
      'A1,A2,A4',
    ),
    (
      'What does npm init do?',
      [
        'Creates a package.json',
        'Starts the server',
        'Deletes node_modules',
        'Updates Node.js',
      ],
      'A1',
    ),
    (
      'Which JavaScript engine does Node.js run on?',
      ['SpiderMonkey', 'V8', 'Chakra', 'JavaScriptCore'],
      'A2',
    ),
  ]),
  _exam('exam-db-1', _dbId, 'Databases Basics', 10, [
    (
      'Which SQL statement retrieves data?',
      ['GET', 'SELECT', 'FETCH', 'OPEN'],
      'A2',
    ),
    (
      'What does a primary key do?',
      [
        'Uniquely identifies each row',
        'Encrypts a column',
        'Sorts the table',
        'Links to a file',
      ],
      'A1',
    ),
    (
      'Select ALL NoSQL databases.',
      ['MongoDB', 'MySQL', 'Redis', 'PostgreSQL'],
      'A1,A3',
    ),
    (
      'Which SQL clause filters rows?',
      ['WHERE', 'GROUP', 'ORDER', 'JOIN'],
      'A1',
    ),
    (
      'Which JOIN returns only matching rows from both tables?',
      ['LEFT JOIN', 'INNER JOIN', 'FULL JOIN', 'CROSS JOIN'],
      'A2',
    ),
  ]),
  _exam('exam-git-1', _gitId, 'Git & DevOps Basics', 10, [
    (
      'Which command creates a new branch and switches to it?',
      ['git branch -d new', 'git checkout -b new', 'git merge new', 'git clone new'],
      'A2',
    ),
    (
      'Which command uploads local commits to a remote?',
      ['git pull', 'git push', 'git fetch', 'git add'],
      'A2',
    ),
    (
      'Select ALL commands that stage or record changes.',
      ['git add', 'git commit', 'git clone', 'git status'],
      'A1,A2',
    ),
    (
      'What does git status show?',
      [
        'The state of the working directory and staging area',
        'The commit history',
        'The remote URLs',
        'The branch merges',
      ],
      'A1',
    ),
    (
      'What does CI stand for?',
      [
        'Continuous Integration',
        'Code Inspection',
        'Central Infrastructure',
        'Container Image',
      ],
      'A1',
    ),
  ]),
  _exam('exam-ar-1', _arabicId, 'Arabic Basics', 8, [
    ('ما جمع كلمة «كتاب»؟', ['كُتُب', 'كتابات', 'كاتبون', 'مكاتب'], 'A1'),
    (
      'ما نوع الكلمة «يكتب»؟',
      ['اسم', 'فعل ماضٍ', 'فعل مضارع', 'حرف'],
      'A3',
    ),
    ('ما ضد كلمة «كبير»؟', ['صغير', 'طويل', 'قوي', 'سريع'], 'A1'),
    ('اختر جميع الأسماء:', ['مدرسة', 'يذهب', 'قلم', 'في'], 'A1,A3'),
    ('ما مفرد كلمة «طلاب»؟', ['طالب', 'طلب', 'مطلوب', 'طالبة'], 'A1'),
  ]),
];