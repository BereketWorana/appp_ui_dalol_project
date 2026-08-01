import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../screens/business/business_kyc_upload_screen.dart';
import '../screens/business/business_profile_setup_screen.dart';
import '../screens/discovery/discover_home_screen.dart';
import '../screens/discovery/search_autocomplete_screen.dart';
import '../screens/discovery/search_results_screen.dart';
import '../screens/onboarding/otp_verification_screen.dart';
import '../screens/onboarding/personal_profile_setup_screen.dart';
import '../screens/onboarding/phone_entry_screen.dart';
import '../screens/onboarding/role_selection_screen.dart';
import '../screens/onboarding/splash_screen.dart';
import '../screens/hotels/hotel_detail_screen.dart';

/// Centralized route paths.
abstract final class AppRoutes {
  static const splash = '/';
  static const phoneEntry = '/phone-entry';
  static const otpVerification = '/otp';
  static const roleSelection = '/role-selection';
  static const personalProfileSetup = '/personal-profile-setup';
  static const businessKycUpload = '/business-kyc-upload';
  static const businessProfileSetup = '/business-profile-setup';
  static const discoverHome = '/discover';
  static const search = '/search';
  static const searchResults = '/search/results';
  static const hotelDetail = '/hotel/:id';
}

Page<void> _fadeSlideTransition(BuildContext context, GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.04, 0),
            end: Offset.zero,
          ).animate(
            CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
          ),
          child: child,
        ),
      );
    },
  );
}

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.splash,
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      name: 'splash',
      pageBuilder: (context, state) => CustomTransitionPage<void>(
        key: state.pageKey,
        child: const SplashScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    ),
    GoRoute(
      path: AppRoutes.phoneEntry,
      name: 'phone-entry',
      pageBuilder: (context, state) => _fadeSlideTransition(context, state, const PhoneEntryScreen()),
    ),
    GoRoute(
      path: AppRoutes.otpVerification,
      name: 'otp',
      pageBuilder: (context, state) => _fadeSlideTransition(context, state, const OtpVerificationScreen()),
    ),
    GoRoute(
      path: AppRoutes.roleSelection,
      name: 'role-selection',
      pageBuilder: (context, state) => _fadeSlideTransition(context, state, const RoleSelectionScreen()),
    ),
    GoRoute(
      path: AppRoutes.personalProfileSetup,
      name: 'personal-profile-setup',
      pageBuilder: (context, state) => _fadeSlideTransition(context, state, const PersonalProfileSetupScreen()),
    ),
    GoRoute(
      path: AppRoutes.businessKycUpload,
      name: 'business-kyc-upload',
      pageBuilder: (context, state) => _fadeSlideTransition(context, state, const BusinessKycUploadScreen()),
    ),
    GoRoute(
      path: AppRoutes.businessProfileSetup,
      name: 'business-profile-setup',
      pageBuilder: (context, state) => _fadeSlideTransition(context, state, const BusinessProfileSetupScreen()),
    ),
    // Discover / Home
    GoRoute(
      path: AppRoutes.discoverHome,
      name: 'discover',
      pageBuilder: (context, state) {
        // If a query param is present, show the SearchResultsScreen with the query
        final q = state.queryParams['query'];
        if (q != null && q.isNotEmpty) {
          return _fadeSlideTransition(context, state, SearchResultsScreen(query: q));
        }
        return _fadeSlideTransition(context, state, const DiscoverHomeScreen());
      },
    ),
    // Search screens
    GoRoute(
      path: AppRoutes.search,
      name: 'search',
      pageBuilder: (context, state) => _fadeSlideTransition(context, state, const SearchAutocompleteScreen()),
    ),
    GoRoute(
      path: AppRoutes.searchResults,
      name: 'search-results',
      pageBuilder: (context, state) {
        final q = state.queryParams['query'] ?? '';
        return _fadeSlideTransition(context, state, SearchResultsScreen(query: q));
      },
    ),
    // Hotel detail route expects :id param
    GoRoute(
      path: '/hotel/:id',
      name: 'hotel-detail',
      pageBuilder: (context, state) {
        final id = state.params['id'] ?? '';
        return _fadeSlideTransition(context, state, HotelDetailScreen(hotelId: id));
      },
    ),
  ],
);
