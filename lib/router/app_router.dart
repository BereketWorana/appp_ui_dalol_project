import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../screens/business/business_kyc_upload_screen.dart';
import '../screens/business/business_profile_setup_screen.dart';
import '../screens/discovery/discover_home_screen.dart';
import '../screens/discovery/search_autocomplete_screen.dart';
import '../screens/discovery/search_results_screen.dart';
import '../screens/discovery/video_feed_screen.dart';
import '../screens/hotels/add_edit_hotel_listing_screen.dart';
import '../screens/hotels/hotel_detail_screen.dart';
import '../screens/hotels/hotel_list_screen.dart';
import '../screens/hotels/manage_room_inventory_screen.dart';
import '../screens/onboarding/creator_profile_setup_screen.dart';
import '../screens/onboarding/otp_verification_screen.dart';
import '../screens/onboarding/personal_profile_setup_screen.dart';
import '../screens/onboarding/phone_entry_screen.dart';
import '../screens/onboarding/role_selection_screen.dart';
import '../screens/onboarding/splash_screen.dart';
import '../screens/resturants/cart_review_screen.dart';
import '../screens/resturants/menu_editor_screen.dart';
import '../screens/resturants/order_management_screen.dart';
import '../screens/resturants/restaurant_detail_screen.dart';
import '../screens/hotels/booking_checkout_screen.dart';
import '../screens/hotels/payment_confirmation_screen.dart';
import '../screens/events/event_detail_screen.dart';
import '../screens/discovery/video_upload_screen.dart';
import '../screens/discovery/bookings_list_screen.dart';
import '../screens/discovery/profile_view_screen.dart';
import '../screens/reviews/reviews_screen.dart';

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
  static const hotelList = '/hotels';
  static const addEditHotelListing = '/add-edit-hotel-listing';
  static const manageRoomInventory = '/manage-room-inventory';
  static const restaurantDetail = '/restaurant/:id';
  static const cartReview = '/cart-review';
  static const menuEditor = '/menu-editor';
  static const orderManagement = '/order-management';
  static const videoFeed = '/video-feed';
  static const creatorProfileSetup = '/creator-profile-setup';
  // Booking flow
  static const bookingCheckout = '/booking/:hotelId';
  static const paymentConfirmation = '/booking-confirmed';
  // Event detail
  static const eventDetail = '/event/:id';
  // Video upload
  // Video upload
  static const videoUpload = '/video-upload';
  // Profile
  static const profileView = '/profile';
  static const bookingsList = '/bookings';
  // Reviews
  static const reviews = '/reviews/:entityType/:entityId';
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
        final q = state.uri.queryParameters['query'];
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
        final q = state.uri.queryParameters['query'] ?? '';
        return _fadeSlideTransition(context, state, SearchResultsScreen(query: q));
      },
    ),
    // Hotel detail route expects :id param
    GoRoute(
      path: '/hotel/:id',
      name: 'hotel-detail',
      pageBuilder: (context, state) {
        final id = state.pathParameters['id'] ?? '';
        return _fadeSlideTransition(context, state, HotelDetailScreen(hotelId: id));
      },
    ),

    // Hotel list / search results
    GoRoute(
      path: AppRoutes.hotelList,
      name: 'hotel-list',
      pageBuilder: (context, state) =>
          _fadeSlideTransition(context, state, const HotelListScreen()),
    ),

    // Business: add / edit hotel listing
    GoRoute(
      path: AppRoutes.addEditHotelListing,
      name: 'add-edit-hotel-listing',
      pageBuilder: (context, state) =>
          _fadeSlideTransition(context, state, const AddEditHotelListingScreen()),
    ),

    // Business: manage room inventory
    GoRoute(
      path: AppRoutes.manageRoomInventory,
      name: 'manage-room-inventory',
      pageBuilder: (context, state) =>
          _fadeSlideTransition(context, state, const ManageRoomInventoryScreen()),
    ),

    // Restaurant detail — expects :id param
    GoRoute(
      path: AppRoutes.restaurantDetail,
      name: 'restaurant-detail',
      pageBuilder: (context, state) {
        final id = state.pathParameters['id'] ?? '';
        return _fadeSlideTransition(context, state, RestaurantDetailScreen(restaurantId: id));
      },
    ),

    // Cart / order review
    GoRoute(
      path: AppRoutes.cartReview,
      name: 'cart-review',
      pageBuilder: (context, state) =>
          _fadeSlideTransition(context, state, const CartReviewScreen()),
    ),

    // Business: menu editor
    GoRoute(
      path: AppRoutes.menuEditor,
      name: 'menu-editor',
      pageBuilder: (context, state) =>
          _fadeSlideTransition(context, state, const MenuEditorScreen()),
    ),

    // Business: order management
    GoRoute(
      path: AppRoutes.orderManagement,
      name: 'order-management',
      pageBuilder: (context, state) =>
          _fadeSlideTransition(context, state, const OrderManagementScreen()),
    ),

    // Video feed (TikTok-style full-bleed)
    GoRoute(
      path: AppRoutes.videoFeed,
      name: 'video-feed',
      pageBuilder: (context, state) =>
          _fadeSlideTransition(context, state, const VideoFeedScreen()),
    ),

    // Creator profile / payout setup
    GoRoute(
      path: AppRoutes.creatorProfileSetup,
      name: 'creator-profile-setup',
      pageBuilder: (context, state) =>
          _fadeSlideTransition(context, state, const CreatorProfileSetupScreen()),
    ),

    // Booking checkout — expects :hotelId param
    GoRoute(
      path: AppRoutes.bookingCheckout,
      name: 'booking-checkout',
      pageBuilder: (context, state) {
        final hotelId = state.pathParameters['hotelId'] ?? '';
        return _fadeSlideTransition(context, state, BookingCheckoutScreen(hotelId: hotelId));
      },
    ),

    // Payment confirmation
    GoRoute(
      path: AppRoutes.paymentConfirmation,
      name: 'payment-confirmation',
      pageBuilder: (context, state) =>
          _fadeSlideTransition(context, state, const PaymentConfirmationScreen()),
    ),

    // Event detail — expects :id param
    GoRoute(
      path: AppRoutes.eventDetail,
      name: 'event-detail',
      pageBuilder: (context, state) {
        final id = state.pathParameters['id'] ?? '';
        return _fadeSlideTransition(context, state, EventDetailScreen(eventId: id));
      },
    ),

    // Video upload flow
    GoRoute(
      path: AppRoutes.videoUpload,
      name: 'video-upload',
      pageBuilder: (context, state) =>
          _fadeSlideTransition(context, state, const VideoUploadScreen()),
    ),

    // Profile & Bookings
    GoRoute(
      path: AppRoutes.profileView,
      name: 'profile',
      pageBuilder: (context, state) =>
          _fadeSlideTransition(context, state, const ProfileViewScreen()),
    ),
    GoRoute(
      path: AppRoutes.bookingsList,
      name: 'bookings',
      pageBuilder: (context, state) =>
          _fadeSlideTransition(context, state, const BookingsListScreen()),
    ),

    // Reviews & ratings — entityType = 'hotel' | 'restaurant' | 'event'
    GoRoute(
      path: AppRoutes.reviews,
      name: 'reviews',
      pageBuilder: (context, state) {
        final entityType = state.pathParameters['entityType'] ?? 'hotel';
        final entityId = state.pathParameters['entityId'] ?? '';
        return _fadeSlideTransition(
            context, state, ReviewsScreen(entityType: entityType, entityId: entityId));
      },
    ),
  ],
);