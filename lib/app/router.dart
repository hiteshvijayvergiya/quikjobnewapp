import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../features/account/account_screen.dart';
import '../features/account/contact_screen.dart';
import '../features/account/delete_account_screen.dart';
import '../features/account/password_screen.dart';
import '../features/account/two_step_screen.dart';
import '../features/account/preferences_screen.dart';
import '../features/account/profile_screen.dart';
import '../features/account/rewards_screen.dart';
import '../features/account/sessions_screen.dart';
import '../features/account/sign_in_methods_screen.dart';
import '../features/ads/ad_detail_screen.dart';
import '../features/ads/ads_list_screen.dart';
import '../features/ads/my_ads_screen.dart';
import '../features/ads/post_ad_screen.dart';
import '../features/auth/forgot_password_screen.dart';
import '../features/blog/blog_list_screen.dart';
import '../features/blog/blog_mine_screens.dart';
import '../features/chats/conversation_screen.dart';
import '../features/chats/inbox_screen.dart';
import '../features/blog/blog_post_screen.dart';
import '../features/auth/login_code_screen.dart';
import '../features/auth/login_screen.dart';
import '../features/auth/otp_screen.dart';
import '../features/auth/session.dart';
import '../features/auth/sign_in_link_screens.dart';
import '../features/auth/signup_screen.dart';
import '../features/bootstrap/splash_screen.dart';
import '../features/career/career_screen.dart';
import '../features/career/dashboard_screen.dart';
import '../features/matching/matching_screens.dart';
import '../features/companies/companies_screen.dart';
import '../features/companies/company_screen.dart';
import '../features/home/home_screen.dart';
import '../features/home/shell.dart';
import '../features/jobs/apply_screen.dart';
import '../features/jobs/job_detail_screen.dart';
import '../features/jobs/jobs_list_screen.dart';
import '../features/jobs/my_applications_screen.dart';
import '../features/limits/limits_screen.dart';
import '../features/local_jobs/local_job_detail_screen.dart';
import '../features/local_jobs/local_job_form_screen.dart';
import '../features/local_jobs/local_jobs_list_screen.dart';
import '../features/local_jobs/my_local_jobs_screen.dart';
import '../features/local_jobs/work_day.dart';
import '../features/notifications/notifications_screen.dart';
import '../features/onboarding/home_city.dart';
import '../features/onboarding/onboarding_screen.dart';
import '../features/games/game_screen.dart';
import '../features/games/games_screen.dart';
import '../features/saved/alerts_repository.dart';
import '../features/saved/alerts_screen.dart';
import '../features/saved/saved_screen.dart';
import '../features/tools/site_page.dart';
import '../features/tools/tool_screen.dart';
import '../features/tools/tools_screen.dart';
import '../features/trust/feedback_screen.dart';
import '../features/trust/my_reviews_screen.dart';
import '../features/trust/verification_screen.dart';
import 'providers.dart';

/// Paths that need a signed-in account. The same paths as the web, so a shared link works in both.
bool needsAccount(String path) =>
    RegExp(r'^/jobs/[^/]+/apply$').hasMatch(path) ||
    path == '/auth/verify-otp' ||
    path.startsWith('/account/') ||
    path.startsWith('/chats/') ||
    path.startsWith('/employee/') ||
    path.startsWith('/my-ads') ||
    path == '/post' ||
    path == '/local-jobs/post' ||
    path.startsWith('/local-jobs/my') ||
    path == '/local-jobs/interested' ||
    path.startsWith('/saved') ||
    path == '/notifications';

/// Where to send a navigation, or null to let it through. Pure, so it is tested on its own.
String? redirectFor({required Uri uri, required bool ready, required bool signedIn, required bool onboarded}) {
  final path = uri.path;
  // a link that starts the app comes with the site's address (https://quikjob.in/jobs)
  final here = Uri(path: path.isEmpty ? '/' : path, query: uri.hasQuery ? uri.query : null).toString();
  if (!ready) return path == '/splash' ? null : Uri(path: '/splash', queryParameters: {'from': here}).toString();
  if (path == '/splash') {
    final from = uri.queryParameters['from'];
    final target = from != null && from.startsWith('/') && !from.startsWith('//') && !from.startsWith('/splash') ? from : '/';
    return target == '/' && !onboarded ? '/onboarding' : target;
  }
  if (!signedIn && needsAccount(path)) return Uri(path: '/auth/login', queryParameters: {'from': here}).toString();
  return null;
}

final _rootKey = GlobalKey<NavigatorState>();

/// A context under the router, for opening a page from outside the screens (a tapped notification).
BuildContext? get rootContext => _rootKey.currentContext;

final routerProvider = Provider<GoRouter>((ref) {
  // re-run the redirect when start-up data or the session changes
  final refresh = ValueNotifier(0);
  ref.listen(appDataProvider, (_, _) => refresh.value++);
  ref.listen(sessionProvider, (_, _) => refresh.value++);
  ref.onDispose(refresh.dispose);

  final router = GoRouter(
    navigatorKey: _rootKey,
    initialLocation: '/',
    refreshListenable: refresh,
    redirect: (context, state) {
      final session = ref.read(sessionProvider);
      return redirectFor(
        uri: state.uri,
        ready: ref.read(appDataProvider).hasValue && !(session.isLoading && !session.hasValue),
        signedIn: session.value != null,
        onboarded: ref.read(onboardingDoneProvider),
      );
    },
    // The app owns every quikjob.in link, so a page only the website has (a reset link from a mail) goes on to the browser.
    errorBuilder: (_, s) => WebPageScreen(s.uri.pathSegments.join('/'), query: s.uri.hasQuery ? s.uri.queryParameters : null),
    routes: [
      GoRoute(path: '/splash', builder: (_, _) => const SplashScreen()),
      GoRoute(path: '/onboarding', builder: (_, _) => const OnboardingScreen()),
      GoRoute(
        path: '/auth/login',
        builder: (_, s) => LoginScreen(from: s.uri.queryParameters['from']),
      ),
      GoRoute(
        path: '/auth/login/otp',
        builder: (_, s) => LoginCodeScreen(from: s.uri.queryParameters['from']),
      ),
      GoRoute(
        path: '/auth/register',
        builder: (_, s) => SignupScreen(from: s.uri.queryParameters['from'], accountType: s.uri.queryParameters['as']),
      ),
      GoRoute(
        path: '/auth/verify-otp',
        builder: (_, s) => OtpScreen(purpose: s.uri.queryParameters['purpose'] ?? 'verify_email', next: s.uri.queryParameters['next']),
      ),
      GoRoute(path: '/auth/forgot-password', builder: (_, _) => const ForgotPasswordScreen()),
      // Google / LinkedIn back from the browser (quikjob://app/auth/oauth-return), or its web callback opened by App Links
      GoRoute(
        path: '/auth/oauth-return',
        builder: (_, s) => ProviderReturnScreen(code: s.uri.queryParameters['code'] ?? ''),
      ),
      GoRoute(
        path: '/auth/oauth/:provider/callback',
        builder: (_, s) => ProviderCallbackScreen(uri: s.uri),
      ),
      GoRoute(
        path: '/auth/magic',
        builder: (_, s) => MagicLinkScreen(token: s.uri.queryParameters['token'] ?? ''),
      ),
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => AppShell(shell: shell),
        branches: [
          StatefulShellBranch(
            routes: [GoRoute(path: '/', builder: (_, _) => const HomeScreen())],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/jobs',
                builder: (_, s) => JobsListScreen(initialQuery: s.uri.queryParameters['q']),
                routes: [
                  GoRoute(
                    path: ':slug',
                    parentNavigatorKey: _rootKey,
                    builder: (_, s) => JobDetailScreen(slug: s.pathParameters['slug']!),
                    routes: [
                      GoRoute(
                        path: 'apply',
                        parentNavigatorKey: _rootKey,
                        builder: (_, s) => ApplyScreen(slug: s.pathParameters['slug']!),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/post',
                builder: (_, s) => PostAdScreen(initialVertical: s.uri.queryParameters['vertical']),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/chats',
                builder: (_, _) => const ChatsInboxScreen(),
                routes: [
                  GoRoute(
                    path: ':id',
                    parentNavigatorKey: _rootKey,
                    // a mistyped id shows the screen's "not available" state
                    builder: (_, s) => ConversationScreen(id: int.tryParse(s.pathParameters['id']!) ?? 0),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/account',
                builder: (_, _) => const AccountScreen(),
                routes: [
                  for (final (path, screen) in <(String, Widget Function(GoRouterState s))>[
                    ('profile', (_) => const ProfileScreen()),
                    ('contact', (s) => ContactScreen(next: s.uri.queryParameters['next'])),
                    ('password', (_) => const PasswordScreen()),
                    ('two-step', (_) => const TwoStepScreen()),
                    ('sessions', (_) => const SessionsScreen()),
                    ('sign-in', (_) => const SignInMethodsScreen()),
                    ('verification', (_) => const VerificationScreen()),
                    ('reviews', (_) => const MyReviewsScreen()),
                    ('feedback', (_) => const FeedbackScreen()),
                    ('limits', (_) => const LimitsScreen()),
                    ('notifications', (_) => const NotificationSettingsScreen()),
                    ('blog-posts', (_) => const MyBlogPostsScreen()),
                    ('saved-posts', (_) => const SavedBlogPostsScreen()),
                    ('privacy', (_) => const PrivacySettingsScreen()),
                    ('delete', (_) => const DeleteAccountScreen()),
                    (
                      'rewards',
                      (s) => RewardsScreen(tab: s.uri.queryParameters['tab'], boostAd: int.tryParse(s.uri.queryParameters['boost'] ?? '')),
                    ),
                  ])
                    GoRoute(path: path, parentNavigatorKey: _rootKey, builder: (_, s) => screen(s)),
                ],
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/ads',
        builder: (_, s) => AdsListScreen(initialQuery: s.uri.queryParameters['q']),
      ),
      GoRoute(
        path: '/ads/:vertical',
        builder: (_, s) => AdsListScreen(
          vertical: s.pathParameters['vertical'],
          initialQuery: s.uri.queryParameters['q'],
          category: s.uri.queryParameters['category'],
          city: s.uri.queryParameters['city'],
        ),
      ),
      GoRoute(
        path: '/ad/:slug',
        builder: (_, s) => AdDetailScreen(slug: s.pathParameters['slug']!),
      ),
      // the web's local job lists: /local-jobs, /local-jobs/list?city=&q=&post_type= and /local-jobs/category/<slug>
      for (final path in ['/local-jobs', '/local-jobs/list'])
        GoRoute(
          path: path,
          builder: (_, s) => LocalJobsListScreen(
            initialQuery: s.uri.queryParameters['q'],
            city: s.uri.queryParameters['city'],
            postType: s.uri.queryParameters['post_type'],
          ),
        ),
      GoRoute(
        path: '/local-jobs/category/:slug',
        builder: (_, s) => LocalJobsListScreen(category: s.pathParameters['slug'], city: s.uri.queryParameters['city']),
      ),
      // the poster's side, on the web's paths: /local-jobs/post (the form) and /local-jobs/my
      GoRoute(path: '/local-jobs/post', builder: (_, _) => const LocalJobFormScreen()),
      GoRoute(path: '/local-jobs/interested', builder: (_, _) => const InterestedJobsScreen()),
      GoRoute(
        path: '/local-jobs/my',
        builder: (_, s) => MyLocalJobsScreen(status: s.uri.queryParameters['status']),
      ),
      // a mistyped id shows the screen's "not found" state from the API
      GoRoute(
        path: '/local-jobs/my/:id/edit',
        builder: (_, s) => LocalJobFormScreen(editId: int.tryParse(s.pathParameters['id']!) ?? 0),
      ),
      GoRoute(
        path: '/local-jobs/my/:id/interests',
        builder: (_, s) => LocalJobInterestsScreen(id: int.tryParse(s.pathParameters['id']!) ?? 0),
      ),
      GoRoute(
        path: '/local-jobs/post/:slug',
        builder: (_, s) => LocalJobDetailScreen(slug: s.pathParameters['slug']!),
      ),
      // the seller's side, on the web's paths: /my-ads and /my-ads/<id>/edit (posting is the Post tab, /post)
      GoRoute(
        path: '/my-ads',
        builder: (_, s) => MyAdsScreen(status: s.uri.queryParameters['status']),
      ),
      GoRoute(
        path: '/my-ads/:id/edit',
        builder: (_, s) => PostAdScreen(editId: int.tryParse(s.pathParameters['id']!) ?? 0),
      ),
      // /saved opens the ads tab, as the web's /saved redirects to /saved/ads
      for (final path in ['/saved', '/saved/ads']) GoRoute(path: path, builder: (_, _) => const SavedScreen()),
      GoRoute(
        path: '/employee/saved-jobs',
        builder: (_, _) => const SavedScreen(tab: SavedTab.jobs),
      ),
      // job alerts and saved ad searches, on the web's paths (the alert notifications link here)
      for (final kind in AlertKind.values) ...[
        GoRoute(
          path: kind.path,
          builder: (_, _) => AlertsScreen(kind: kind),
        ),
        GoRoute(
          path: '${kind.path}/:id',
          builder: (_, s) => AlertMatchesScreen(kind: kind, id: int.tryParse(s.pathParameters['id']!) ?? 0, name: s.extra as String?),
        ),
      ],
      GoRoute(
        path: '/blog',
        builder: (_, s) => BlogListScreen(initialQuery: s.uri.queryParameters['q'], tag: s.uri.queryParameters['tag']),
      ),
      GoRoute(
        path: '/blog/category/:slug',
        builder: (_, s) => BlogListScreen(category: s.pathParameters['slug']),
      ),
      GoRoute(
        path: '/blog/:slug',
        builder: (_, s) => BlogPostScreen(slug: s.pathParameters['slug']!),
      ),
      // tools and games on the web's paths; the tool widgets and game engines open the web page in an in-app tab
      GoRoute(
        path: '/tools',
        builder: (_, s) => ToolsScreen(initialQuery: s.uri.queryParameters['q']),
      ),
      GoRoute(
        path: '/tools/c/:category',
        builder: (_, s) => ToolsScreen(category: s.pathParameters['category']),
      ),
      GoRoute(path: '/games', builder: (_, _) => const GamesScreen()),
      GoRoute(
        path: '/games/c/:category',
        builder: (_, s) => GamesScreen(category: s.pathParameters['category']),
      ),
      GoRoute(
        path: '/games/:slug',
        builder: (_, s) => GameScreen(slug: s.pathParameters['slug']!),
      ),
      GoRoute(
        path: '/companies',
        builder: (_, s) => CompaniesScreen(initialQuery: s.uri.queryParameters['q']),
      ),
      GoRoute(
        path: '/companies/:slug',
        builder: (_, s) => CompanyScreen(slug: s.pathParameters['slug']!),
      ),
      GoRoute(
        path: '/employee/applications',
        builder: (_, s) => MyApplicationsScreen(stage: s.uri.queryParameters['stage']),
      ),
      // the job seeker's dashboard and career profile, on the web's paths
      GoRoute(path: '/employee/dashboard', builder: (_, _) => const SeekerDashboardScreen()),
      // jobs picked for the seeker and employers' invitations, on the web's paths (the match notifications link here)
      GoRoute(path: '/employee/jobs-for-you', builder: (_, _) => const JobsForYouScreen()),
      GoRoute(path: '/employee/invites', builder: (_, _) => const InvitesScreen()),
      GoRoute(path: '/employee/profile', builder: (_, _) => const CareerScreen()),
      GoRoute(path: '/notifications', builder: (_, _) => const NotificationsScreen()),
      // a shared link to the web's search opens the ads search, as the search box on Home does
      GoRoute(
        path: '/search',
        redirect: (_, s) => Uri(path: '/ads', queryParameters: s.uri.hasQuery ? s.uri.queryParameters : null).toString(),
      ),
      // website-only pages, reached here by an App Link
      for (final page in webPages)
        GoRoute(
          path: '/$page',
          builder: (_, s) => WebPageScreen(page, query: s.uri.hasQuery ? s.uri.queryParameters : null),
        ),
      GoRoute(
        path: '/area/:city/:locality',
        builder: (_, s) => WebPageScreen('area/${s.pathParameters['city']}/${s.pathParameters['locality']}'),
      ),
      // Last, so every fixed path above wins: one-segment tool pages like /emi-calculator. It only matches a single
      // segment, and the screen asks the API for the slug; any other root path (/jobs-in-pune) opens on the website.
      GoRoute(
        path: '/:toolSlug',
        builder: (_, s) => ToolScreen(slug: s.pathParameters['toolSlug']!, query: s.uri.hasQuery ? s.uri.queryParameters : null),
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});
