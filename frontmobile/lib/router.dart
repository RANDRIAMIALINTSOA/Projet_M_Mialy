import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// Screens
import 'features/connexion/screens/landing_screen.dart';
import 'features/connexion/screens/auth_screen.dart';
import 'features/userspace/screens/user_main_screen.dart';
import 'features/userspace/screens/user_dashboard_screen.dart' as user_space;
import 'features/userspace/screens/history_screen.dart';
import 'features/userspace/screens/profile_screen.dart';
import 'features/userspace/screens/education/education_content.dart';
import 'features/userspace/screens/education/views/module_detail_view.dart';
import 'features/userspace/screens/education/views/lesson_view.dart';
import 'features/userspace/screens/education/views/quiz_view.dart';
import 'features/userspace/screens/education/views/proof_vault_view.dart';
import 'features/userspace/screens/education/views/ai_analyzer_view.dart';
import 'features/userspacevalide/screens/userspacevalide_main_screen.dart';
import 'features/userspacevalide/screens/user_dashboard_screen.dart' as validated_space;
import 'features/userspacevalide/screens/connected_accounts/connected_accounts_screen.dart';
import 'features/userspacevalide/screens/creation/creation_screen.dart';
import 'features/userspacevalide/screens/coffre/user_vault_screen.dart';
import 'features/userspacevalide/screens/coffre/add_proof_screen.dart';
import 'features/userspacevalide/screens/historique/user_history_screen.dart';
import 'features/userspacevalide/screens/notification/notification_screen.dart';
import 'features/userspacevalide/screens/analyseai/user_analyse_ai_screen.dart';
import 'features/userspacevalide/screens/profil/profile_screen.dart';
import 'features/adminSpace/screens/admin_main_screen.dart';
import 'features/adminSpace/screens/admin_dashboard_screen.dart';
import 'features/adminSpace/screens/admin_users_screen.dart';
import 'features/adminSpace/screens/admin_content_screen.dart';
import 'features/adminSpace/screens/admin_create_module_screen.dart';
import 'features/adminSpace/screens/admin_media_screen.dart';
import 'features/adminSpace/screens/admin_quiz_screen.dart';
import 'features/adminSpace/screens/admin_profile_screen.dart';

// Data source (adjust import if located elsewhere)
import 'features/userspace/screens/education/edu_data.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const LandingScreen(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const AuthScreen(initialIsLogin: true),
    ),
    GoRoute(
      path: '/register',
      builder: (context, state) => const AuthScreen(initialIsLogin: false),
    ),
    GoRoute(
      path: '/userspace',
      builder: (context, state) => UserMainScreen(
        initialIsValidated: false,
        child: const user_space.UserDashboardScreen(),
        currentPath: '/userspace',
      ),
    ),
    GoRoute(
      path: '/userspace/education',
      builder: (context, state) => UserMainScreen(
        initialIsValidated: false,
        child: const EducationContent(),
        currentPath: '/userspace/education',
      ),
    ),
    GoRoute(
      path: '/userspace/history',
      builder: (context, state) => UserMainScreen(
        initialIsValidated: false,
        child: const HistoryScreen(),
        currentPath: '/userspace/history',
      ),
    ),
    GoRoute(
      path: '/userspace/profile',
      builder: (context, state) => UserMainScreen(
        initialIsValidated: false,
        child: const ProfileScreen(),
        currentPath: '/userspace/profile',
      ),
    ),
    GoRoute(
      path: '/userspace/education/module/:moduleId',
      builder: (context, state) {
        final moduleId = state.pathParameters['moduleId'] ?? '';
        final module = EduData.getById(moduleId);
        return UserMainScreen(
          initialIsValidated: false,
          child: ModuleDetailView(module: module!),
          currentPath: state.uri.toString(),
        );
      },
    ),
    GoRoute(
      path: '/userspace/education/module/:moduleId/lesson/:lessonIdx',
      builder: (context, state) {
        final moduleId = state.pathParameters['moduleId'] ?? '';
        final lessonIdx = int.tryParse(state.pathParameters['lessonIdx'] ?? '0') ?? 0;
        final module = EduData.getById(moduleId);
        return UserMainScreen(
          initialIsValidated: false,
          child: LessonView(module: module!, lessonIndex: lessonIdx),
          currentPath: state.uri.toString(),
        );
      },
    ),
    GoRoute(
      path: '/userspace/quiz/module/:moduleId',
      builder: (context, state) {
        final moduleId = state.pathParameters['moduleId'] ?? '';
        final module = EduData.getById(moduleId);
        return UserMainScreen(
          initialIsValidated: false,
          child: QuizView(module: module!),
          currentPath: state.uri.toString(),
        );
      },
    ),
    GoRoute(
      path: '/userspace/education/module/:moduleId/test',
      builder: (context, state) {
        final moduleId = state.pathParameters['moduleId'] ?? '';
        final module = EduData.getById(moduleId);
        final test = module?.functionalTest;
        Widget child;
        if (test?.type == FunctionalTestType.proofVault) {
          child = ProofVaultView(module: module!);
        } else if (test?.type == FunctionalTestType.aiAnalyzer) {
          child = AiAnalyzerView(module: module!);
        } else {
          child = QuizView(module: module!);
        }
        return UserMainScreen(
          initialIsValidated: false,
          child: child,
          currentPath: state.uri.toString(),
        );
      },
    ),
    // Userspacevalide routes
    GoRoute(
      path: '/userspacevalide',
      builder: (context, state) => const UserspacevalideMainScreen(
        child: validated_space.UserDashboardScreen(),
        currentPath: '/userspacevalide',
      ),
    ),
    GoRoute(
      path: '/userspacevalide/analyse-ia',
      builder: (context, state) => const UserspacevalideMainScreen(
        child: UserAnalyseAiScreen(),
        currentPath: '/userspacevalide/analyse-ia',
      ),
    ),
    GoRoute(
      path: '/userspacevalide/creation',
      builder: (context, state) => const UserspacevalideMainScreen(
        child: CreationScreen(),
        currentPath: '/userspacevalide/creation',
      ),
    ),
    GoRoute(
      path: '/userspacevalide/coffre',
      builder: (context, state) => const UserspacevalideMainScreen(
        child: UserVaultScreen(),
        currentPath: '/userspacevalide/coffre',
      ),
    ),
    GoRoute(
      path: '/userspacevalide/coffre/addvault',
      builder: (context, state) => const UserspacevalideMainScreen(
        child: AddProofScreen(),
        currentPath: '/userspacevalide/coffre',
      ),
    ),
    GoRoute(
      path: '/userspacevalide/historique',
      builder: (context, state) => const UserspacevalideMainScreen(
        child: UserHistoryScreen(),
        currentPath: '/userspacevalide/historique',
      ),
    ),
    GoRoute(
      path: '/userspacevalide/notification',
      builder: (context, state) => const UserspacevalideMainScreen(
        child: ValidNotificationScreen(),
        currentPath: '/userspacevalide/notification',
      ),
    ),
    GoRoute(
      path: '/userspacevalide/connected-accounts',
      builder: (context, state) => const UserspacevalideMainScreen(
        child: ConnectedAccountsScreen(),
        currentPath: '/userspacevalide/connected-accounts',
      ),
    ),
    GoRoute(
      path: '/userspacevalide/profil',
      builder: (context, state) => const UserspacevalideMainScreen(
        child: ValidatedProfileScreen(),
        currentPath: '/userspacevalide/profil',
      ),
    ),
    // Adminspace routes
    GoRoute(
      path: '/adminspace',
      builder: (context, state) => const AdminMainScreen(
        child: AdminDashboardScreen(),
        currentPath: '/adminspace',
      ),
    ),
    GoRoute(
      path: '/adminspace/users',
      builder: (context, state) => const AdminMainScreen(
        child: AdminUsersScreen(),
        currentPath: '/adminspace/users',
      ),
    ),
    GoRoute(
      path: '/adminspace/content',
      builder: (context, state) => const AdminMainScreen(
        child: AdminContentScreen(),
        currentPath: '/adminspace/content',
      ),
    ),
    GoRoute(
      path: '/adminspace/content/create-module',
      builder: (context, state) => const AdminMainScreen(
        child: AdminCreateModuleScreen(),
        currentPath: '/adminspace/content',
      ),
    ),
    GoRoute(
      path: '/adminspace/content/media',
      builder: (context, state) => const AdminMainScreen(
        child: AdminMediaScreen(),
        currentPath: '/adminspace/content',
      ),
    ),
    GoRoute(
      path: '/adminspace/content/quiz',
      builder: (context, state) => const AdminMainScreen(
        child: AdminQuizScreen(),
        currentPath: '/adminspace/content',
      ),
    ),
    GoRoute(
      path: '/adminspace/profile',
      builder: (context, state) => const AdminMainScreen(
        child: AdminProfileScreen(),
        currentPath: '/adminspace/profile',
      ),
    ),
  ],
  errorBuilder: (context, state) => Scaffold(
    body: Center(child: Text(state.error.toString())),
  ),
);
