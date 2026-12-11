import 'dart:convert';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:duemate/core/auth/auth_service.dart';
import 'package:duemate/core/notifications/reminder_service.dart';
import 'package:duemate/core/services/backup_service.dart';
import 'package:duemate/repositories/notification_repository.dart';
import 'package:duemate/repositories/reminder_repository.dart';
import 'package:duemate/repositories/settings_repository.dart';
import 'package:duemate/repositories/task_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/fake_notification_service.dart';
import '../helpers/test_database.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Security Remediation Verification', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    test(
      'AuthService hashes passwords with salt and never stores plaintext',
      () async {
        final auth = AuthService();
        await Future<void>.delayed(const Duration(milliseconds: 50));

        const secretPassword = 'MySuperSecretPassword!99';
        final regResult = await auth.register(
          fullName: 'Security Auditor',
          email: 'sec@duemate.app',
          password: secretPassword,
        );
        expect(regResult.isSuccess, isTrue);

        final prefs = await SharedPreferences.getInstance();
        final rawAccounts = prefs.getString('duemate_registered_accounts')!;
        expect(rawAccounts.contains(secretPassword), isFalse);

        final decoded = jsonDecode(rawAccounts) as Map<String, dynamic>;
        final entry = decoded['sec@duemate.app'] as Map<String, dynamic>;
        expect(entry.containsKey('password'), isFalse);
        expect(entry['passwordHash'], isA<String>());
        expect(entry['salt'], isA<String>());

        // Sign out and verify signIn succeeds with correct password & rejects wrong
        await auth.signOut();
        final badLogin = await auth.signIn(
          email: 'sec@duemate.app',
          password: 'wrong-password',
        );
        expect(badLogin.isSuccess, isFalse);

        final goodLogin = await auth.signIn(
          email: 'sec@duemate.app',
          password: secretPassword,
        );
        expect(goodLogin.isSuccess, isTrue);
      },
    );

    test(
      'AuthService sendPasswordReset does not fake success in offline mode',
      () async {
        final auth = AuthService();
        await Future<void>.delayed(const Duration(milliseconds: 50));

        await auth.register(
          fullName: 'User',
          email: 'user@duemate.app',
          password: 'password123',
        );

        final resetResult = await auth.sendPasswordReset(
          email: 'user@duemate.app',
        );
        expect(resetResult.isSuccess, isFalse);
        expect(resetResult.error, contains('cloud authentication'));
      },
    );

    test(
      'AuthService deleteAccount permanently removes credentials and session',
      () async {
        final auth = AuthService();
        await Future<void>.delayed(const Duration(milliseconds: 50));

        await auth.register(
          fullName: 'Delete Me',
          email: 'delete@duemate.app',
          password: 'password123',
        );
        expect(auth.currentUser, isNotNull);

        final delResult = await auth.deleteAccount();
        expect(delResult.isSuccess, isTrue);
        expect(auth.currentUser, isNull);

        // Attempting to sign back in must fail
        final loginAfterDelete = await auth.signIn(
          email: 'delete@duemate.app',
          password: 'password123',
        );
        expect(loginAfterDelete.isSuccess, isFalse);
      },
    );

    test(
      'BackupService rejects malformed types and non-object arrays',
      () async {
        driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
        final db = openTestDatabase();
        final notifications = FakeNotificationService();
        final backup = BackupService(
          db: db,
          reminderService: ReminderService(
            notifications: notifications,
            reminders: ReminderRepository(db),
            notificationCenter: NotificationRepository(db),
            tasks: TaskRepository(db),
            settings: SettingsRepository(db),
          ),
        );

        final badVersion = backup.validateBackup(
          '{"app":"DueMate","version":"1","tasks":[]}',
        );
        expect(badVersion.isValid, isFalse);

        final badTasksArray = backup.validateBackup(
          '{"app":"DueMate","version":1,"tasks":["invalid-item"]}',
        );
        expect(badTasksArray.isValid, isFalse);

        final badCategoriesArray = backup.validateBackup(
          '{"app":"DueMate","version":1,"tasks":[],"categories":[123]}',
        );
        expect(badCategoriesArray.isValid, isFalse);

        await db.close();
      },
    );
  });
}
