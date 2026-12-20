import 'package:exam_app/features/profile/data/models/dto/profile_user_model.dart';

/// In-memory "database" for the demo user (resets on page refresh).
class DemoUserStore {
  DemoUserStore._();

  static ProfileUserModel user = const ProfileUserModel(
    id: 'demo-user-1',
    username: 'mahmoud_yousef',
    firstName: 'Mahmoud',
    lastName: 'Yousef',
    email: 'demo@exam.app',
    phone: '01000000000',
    role: 'user',
    isVerified: true,
    createdAt: '2026-01-01T00:00:00.000Z',
  );
}